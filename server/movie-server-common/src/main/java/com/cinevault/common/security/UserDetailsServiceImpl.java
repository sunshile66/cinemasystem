package com.cinevault.common.security;

import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;

/**
 * Stub implementation of UserDetailsService.
 * Extend in movie-server-service to load from database.
 */
@Slf4j
@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    /**
     * Override this method in the service module to load from a real user store.
     */
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        // Default stub: always throws — override in service module
        throw new UsernameNotFoundException("UserDetailsService not implemented. "
                + "Override loadUserByUsername in your service module.");
    }

    /**
     * Helper to build a Spring Security User from your domain user.
     */
    protected UserDetails buildUserDetails(Long userId, String username, String password,
                                           boolean enabled, java.util.Collection<String> permissions) {
        var authorities = (permissions != null ? permissions : Collections.<String>emptySet())
                .stream()
                .map(p -> new org.springframework.security.core.authority.SimpleGrantedAuthority(
                        "ROLE_" + p.toUpperCase()))
                .toList();

        return User.builder()
                .username(username)
                .password(password)
                .disabled(!enabled)
                .accountExpired(false)
                .accountLocked(false)
                .credentialsExpired(false)
                .authorities(authorities)
                .build();
    }
}
