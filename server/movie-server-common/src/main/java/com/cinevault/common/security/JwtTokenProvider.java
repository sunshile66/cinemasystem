package com.cinevault.common.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.*;

@Slf4j
@Component
public class JwtTokenProvider {

    private final SecretKey secretKey;
    private final long accessTokenExpiration;   // ms
    private final long refreshTokenExpiration;  // ms

    public JwtTokenProvider(
            @Value("${jwt.secret:YWJjZGVmZ2hpamtsbW5vcHFyc3R1dnd4eXoxMjM0NTY3ODkwMTIzNDU2}") String secret,
            @Value("${jwt.access-expiration:900000}") long accessExpiration,          // 15 min
            @Value("${jwt.refresh-expiration:604800000}") long refreshExpiration) {   // 7 days
        this.secretKey = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
        this.accessTokenExpiration = accessExpiration;
        this.refreshTokenExpiration = refreshExpiration;
    }

    // ==================== Generate ====================

    public String generateAccessToken(Long userId, String username, Collection<String> permissions) {
        return buildToken(userId, username, permissions, "access", accessTokenExpiration);
    }

    public String generateRefreshToken(Long userId, String username) {
        return buildToken(userId, username, Collections.emptyList(), "refresh", refreshTokenExpiration);
    }

    public Map<String, String> generateTokenPair(Long userId, String username, Collection<String> permissions) {
        Map<String, String> tokens = new LinkedHashMap<>();
        tokens.put("accessToken", generateAccessToken(userId, username, permissions));
        tokens.put("refreshToken", generateRefreshToken(userId, username));
        tokens.put("tokenType", "Bearer");
        tokens.put("expiresIn", String.valueOf(accessTokenExpiration / 1000));
        return tokens;
    }

    private String buildToken(Long userId, String username, Collection<String> permissions,
                              String type, long expirationMs) {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + expirationMs);

        JwtBuilder builder = Jwts.builder()
                .subject(String.valueOf(userId))
                .claim("username", username)
                .claim("type", type)
                .claim("permissions", permissions)
                .issuedAt(now)
                .expiration(expiry)
                .signWith(secretKey);

        return builder.compact();
    }

    // ==================== Parse ====================

    public Claims parseToken(String token) {
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

    public boolean validateToken(String token) {
        try {
            parseToken(token);
            return true;
        } catch (ExpiredJwtException e) {
            log.debug("JWT expired: {}", e.getMessage());
            return false;
        } catch (JwtException | IllegalArgumentException e) {
            log.warn("JWT invalid: {}", e.getMessage());
            return false;
        }
    }

    // ==================== Extract ====================

    public Long getUserId(String token) {
        String sub = parseToken(token).getSubject();
        return Long.parseLong(sub);
    }

    public String getUsername(String token) {
        return parseToken(token).get("username", String.class);
    }

    @SuppressWarnings("unchecked")
    public List<String> getPermissions(String token) {
        return parseToken(token).get("permissions", List.class);
    }

    public String getTokenType(String token) {
        return parseToken(token).get("type", String.class);
    }

    public Date getExpiration(String token) {
        return parseToken(token).getExpiration();
    }

    public boolean isAccessToken(String token) {
        return "access".equals(getTokenType(token));
    }

}
