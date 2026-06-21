package com.cinevault.modules.auth.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.common.security.JwtTokenProvider;
import com.cinevault.modules.auth.dto.LoginDTO;
import com.cinevault.modules.auth.dto.RegisterDTO;
import com.cinevault.modules.auth.entity.User;
import com.cinevault.modules.auth.mapper.UserMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserMapper userMapper;
    private final PasswordEncoder passwordEncoder;
    private final JwtTokenProvider jwtTokenProvider;
    private final RedisTemplate<String, Object> redisTemplate;
    private final JdbcTemplate jdbcTemplate;

    @Value("${jwt.refresh-expiration:604800000}")
    private long refreshTokenExpiration;

    private List<String> loadPermissions(Long userId) {
        try {
            // First verify JdbcTemplate works
            Long userCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM mv_users WHERE id = ?", Long.class, userId);
            log.info("loadPermissions: userId={}, userExists={}", userId, userCount);

            List<String> perms = jdbcTemplate.queryForList(
                "SELECT DISTINCT p.code FROM mv_permissions p " +
                "JOIN mv_role_permissions rp ON p.id = rp.permission_id " +
                "WHERE rp.role_id = (SELECT role_id FROM mv_users WHERE id = ?)",
                String.class, userId);
            log.info("Loaded {} permissions for user {}", perms.size(), userId);
            return perms;
        } catch (Exception e) {
            log.error("Failed to load permissions: {}", e.getMessage(), e);
            return Collections.emptyList();
        }
    }

    @Transactional
    public Map<String, String> login(LoginDTO dto) {
        User user = userMapper.selectOne(
                new LambdaQueryWrapper<User>()
                        .eq(User::getEmail, dto.getEmail())
        );

        if (user == null) {
            throw BusinessException.unauthorized("Invalid email or password");
        }

        if (!user.isEnabled()) {
            throw BusinessException.unauthorized("Account is disabled");
        }

        if (!passwordEncoder.matches(dto.getPassword(), user.getPasswordHash())) {
            throw BusinessException.unauthorized("Invalid email or password");
        }

        var permissions = loadPermissions(user.getId());
        user.setPermissionList(permissions);

        Map<String, String> tokens = jwtTokenProvider.generateTokenPair(
                user.getId(), user.getEmail(), permissions);

        String refreshKey = "refresh_token:" + user.getId();
        redisTemplate.opsForValue().set(
                refreshKey,
                tokens.get("refreshToken"),
                refreshTokenExpiration,
                TimeUnit.MILLISECONDS);

        log.info("User logged in: {}", user.getEmail());
        return tokens;
    }

    @Transactional
    public void register(RegisterDTO dto) {
        Long count = userMapper.selectCount(
                new LambdaQueryWrapper<User>()
                        .eq(User::getEmail, dto.getEmail())
        );
        if (count > 0) {
            throw BusinessException.badRequest("Email already registered");
        }

        User user = new User();
        user.setEmail(dto.getEmail());
        user.setPasswordHash(passwordEncoder.encode(dto.getPassword()));
        user.setNickname(dto.getNickname() != null && !dto.getNickname().isBlank()
                ? dto.getNickname() : dto.getEmail());
        user.setAccountStatus(0);
        user.setRoleId(2L); // Default: customer role

        userMapper.insert(user);
        log.info("User registered: {}", dto.getEmail());
    }

    public Map<String, String> refreshToken(String refreshToken) {
        if (!jwtTokenProvider.validateToken(refreshToken)) {
            throw BusinessException.unauthorized("Invalid or expired refresh token");
        }

        String tokenType = jwtTokenProvider.getTokenType(refreshToken);
        if (!"refresh".equals(tokenType)) {
            throw BusinessException.unauthorized("Token is not a refresh token");
        }

        Long userId = jwtTokenProvider.getUserId(refreshToken);

        String refreshKey = "refresh_token:" + userId;
        String storedToken = (String) redisTemplate.opsForValue().get(refreshKey);
        if (storedToken == null || !storedToken.equals(refreshToken)) {
            throw BusinessException.unauthorized("Refresh token has been revoked");
        }

        User user = userMapper.selectById(userId);
        if (user == null || !user.isEnabled()) {
            throw BusinessException.unauthorized("User not found or disabled");
        }

        var permissions = loadPermissions(user.getId());
        user.setPermissionList(permissions);

        Map<String, String> tokens = jwtTokenProvider.generateTokenPair(
                user.getId(), user.getEmail(), permissions);

        redisTemplate.opsForValue().set(
                refreshKey,
                tokens.get("refreshToken"),
                refreshTokenExpiration,
                TimeUnit.MILLISECONDS);

        // Blacklist old refresh token
        String oldBlacklistKey = "jwt:blacklist:" + refreshToken;
        long ttl = jwtTokenProvider.getExpiration(refreshToken).getTime() - System.currentTimeMillis();
        if (ttl > 0) {
            redisTemplate.opsForValue().set(oldBlacklistKey, "1", ttl, TimeUnit.MILLISECONDS);
        }

        log.info("Token refreshed for user: {}", user.getEmail());
        return tokens;
    }

    public void logout(String accessToken) {
        if (accessToken != null && jwtTokenProvider.validateToken(accessToken)) {
            Long userId = jwtTokenProvider.getUserId(accessToken);

            String refreshKey = "refresh_token:" + userId;
            redisTemplate.delete(refreshKey);

            long ttl = jwtTokenProvider.getExpiration(accessToken).getTime() - System.currentTimeMillis();
            if (ttl > 0) {
                String blacklistKey = "jwt:blacklist:" + accessToken;
                redisTemplate.opsForValue().set(blacklistKey, "1", ttl, TimeUnit.MILLISECONDS);
            }

            log.info("User logged out: userId={}", userId);
        }
    }
}
