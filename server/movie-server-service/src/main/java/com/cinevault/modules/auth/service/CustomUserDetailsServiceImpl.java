package com.cinevault.modules.auth.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cinevault.modules.auth.entity.User;
import com.cinevault.modules.auth.mapper.UserMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Primary;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Real implementation that loads users from the mv_users table.
 * Uses email as the login identifier (passed as "username" parameter).
 * {@code @Primary} ensures Spring prefers this over the stub in the common module.
 */
@Slf4j
@Service
@Primary
@RequiredArgsConstructor
public class CustomUserDetailsServiceImpl implements UserDetailsService {

    private final UserMapper userMapper;
    private final JdbcTemplate jdbcTemplate;

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        User user = userMapper.selectOne(
                new LambdaQueryWrapper<User>()
                        .eq(User::getEmail, email)
        );

        if (user == null) {
            throw new UsernameNotFoundException("User not found: " + email);
        }

        if (!user.isEnabled()) {
            throw new UsernameNotFoundException("User is disabled: " + email);
        }

        List<String> permissions;
        try {
            permissions = jdbcTemplate.queryForList(
                "SELECT DISTINCT p.code FROM mv_permissions p " +
                "JOIN mv_role_permissions rp ON p.id = rp.permission_id " +
                "JOIN mv_users u ON u.role_id = rp.role_id " +
                "WHERE u.id = ?", String.class, user.getId());
        } catch (Exception e) {
            permissions = Collections.emptyList();
        }

        return org.springframework.security.core.userdetails.User.builder()
                .username(user.getEmail())
                .password(user.getPasswordHash())
                .disabled(false)
                .accountExpired(false)
                .accountLocked(false)
                .credentialsExpired(false)
                .authorities(permissions.stream()
                        .map(p -> new SimpleGrantedAuthority("ROLE_" + p.toUpperCase()))
                        .toList())
                .build();
    }
}
