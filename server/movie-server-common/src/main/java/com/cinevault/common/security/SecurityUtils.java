package com.cinevault.common.security;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.Collections;
import java.util.Optional;
import java.util.stream.Collectors;

/**
 * Convenience methods for accessing the current user's security context.
 */
public final class SecurityUtils {

    private SecurityUtils() {
        // utility class
    }

    /** Get current authentication, or null */
    public static Authentication getAuthentication() {
        return SecurityContextHolder.getContext().getAuthentication();
    }

    /** Get current user's id (from token or domain user). */
    public static Long getCurrentUserId() {
        return Optional.ofNullable(getAuthentication())
                .map(Authentication::getPrincipal)
                .map(principal -> {
                    // The principal is the JWT token string after JwtAuthFilter
                    if (principal instanceof String token) {
                        return null; // user id is embedded in token, not directly accessible here
                    }
                    if (principal instanceof UserDetails ud) {
                        try {
                            return Long.parseLong(ud.getUsername());
                        } catch (NumberFormatException ignored) {
                            return null;
                        }
                    }
                    return null;
                })
                .orElse(null);
    }

    /** Get current username from authentication */
    public static String getCurrentUsername() {
        return Optional.ofNullable(getAuthentication())
                .map(auth -> {
                    if (auth.getPrincipal() instanceof UserDetails ud) {
                        return ud.getUsername();
                    }
                    return auth.getName();
                })
                .orElse(null);
    }

    /** Get current user's permissions (authorities with ROLE_ prefix stripped) */
    public static Collection<String> getCurrentUserPermissions() {
        return Optional.ofNullable(getAuthentication())
                .map(Authentication::getAuthorities)
                .map(authorities -> authorities.stream()
                        .map(GrantedAuthority::getAuthority)
                        .map(a -> a.startsWith("ROLE_") ? a.substring(5) : a)
                        .collect(Collectors.toSet()))
                .orElse(Collections.emptySet());
    }

    /** Check if the current user holds a specific permission */
    public static boolean hasPermission(String permission) {
        return getCurrentUserPermissions().contains(permission.toUpperCase());
    }

    /** Check if user is authenticated (not anonymous) */
    public static boolean isAuthenticated() {
        Authentication auth = getAuthentication();
        return auth != null && auth.isAuthenticated()
                && !"anonymousUser".equals(auth.getPrincipal());
    }

    /** Get the JWT token from the current authentication (set by JwtAuthFilter) */
    public static String getCurrentToken() {
        return Optional.ofNullable(getAuthentication())
                .map(auth -> (String) auth.getCredentials())
                .orElse(null);
    }
}
