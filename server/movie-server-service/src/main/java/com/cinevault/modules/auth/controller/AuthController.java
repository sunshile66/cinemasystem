package com.cinevault.modules.auth.controller;

import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.security.SecurityUtils;
import com.cinevault.modules.auth.dto.LoginDTO;
import com.cinevault.modules.auth.dto.RegisterDTO;
import com.cinevault.modules.auth.dto.TokenRefreshDTO;
import com.cinevault.modules.auth.service.AuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @PostMapping("/login")
    public ApiResponse<Map<String, String>> login(@Valid @RequestBody LoginDTO dto) {
        Map<String, String> tokens = authService.login(dto);
        return ApiResponse.ok("Login successful", tokens);
    }

    @PostMapping("/register")
    public ApiResponse<Void> register(@Valid @RequestBody RegisterDTO dto) {
        authService.register(dto);
        return ApiResponse.ok("Registration successful");
    }

    @PostMapping("/refresh")
    public ApiResponse<Map<String, String>> refresh(@Valid @RequestBody TokenRefreshDTO dto) {
        Map<String, String> tokens = authService.refreshToken(dto.getRefreshToken());
        return ApiResponse.ok("Token refreshed", tokens);
    }

    @PostMapping("/logout")
    public ApiResponse<Void> logout() {
        String token = SecurityUtils.getCurrentToken();
        authService.logout(token);
        return ApiResponse.ok("Logout successful");
    }
}
