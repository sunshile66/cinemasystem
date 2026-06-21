package com.cinevault.modules.ai.controller;

import com.cinevault.common.annotation.RequirePermission;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.security.SecurityUtils;
import com.cinevault.modules.ai.dto.ChatRequest;
import com.cinevault.modules.ai.dto.ChatResponse;
import com.cinevault.modules.ai.dto.RecommendResult;
import com.cinevault.modules.ai.service.AiService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class AiController {

    private final AiService aiService;

    /**
     * Get personalized movie recommendations based on collaborative filtering.
     * Requires authentication.
     */
    @PostMapping("/ai/recommend")
    @RequirePermission("movies.read")
    public ApiResponse<List<RecommendResult>> recommend() {
        Long userId = SecurityUtils.getCurrentUserId();
        log.info("AI recommend requested for userId={}", userId);
        List<RecommendResult> results = aiService.recommendMovies(userId);
        return ApiResponse.ok("Recommendations generated successfully", results);
    }

    /**
     * Chat with DeepSeek AI about movies. Falls back to local recommendations
     * if the API key is not configured.
     * Requires authentication.
     */
    @PostMapping("/ai/chat")
    @RequirePermission("movies.read")
    public ApiResponse<ChatResponse> chat(@Valid @RequestBody ChatRequest request) {
        Long userId = SecurityUtils.getCurrentUserId();
        log.info("AI chat requested for userId={}, message={}", userId, request.getMessage());
        ChatResponse response = aiService.chatWithAI(request.getMessage(), userId);
        return ApiResponse.ok("Chat completed", response);
    }

    /**
     * Get popular recommendations. Public endpoint, no authentication required.
     */
    @GetMapping("/public/ai/popular")
    public ApiResponse<List<RecommendResult>> popular() {
        log.info("Public popular recommendations requested");
        List<RecommendResult> results = aiService.getPopularRecommendations();
        return ApiResponse.ok("Popular recommendations", results);
    }
}
