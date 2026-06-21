package com.cinevault.modules.interaction.controller;

import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.security.SecurityUtils;
import com.cinevault.modules.interaction.dto.ActionSaveDTO;
import com.cinevault.modules.interaction.dto.MovieStatsVO;
import com.cinevault.modules.interaction.entity.UserAction;
import com.cinevault.modules.interaction.service.InteractionService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class InteractionController {

    private final InteractionService interactionService;

    @PostMapping("/user/actions")
    public ApiResponse<UserAction> addAction(@RequestBody ActionSaveDTO dto) {
        Long userId = SecurityUtils.getCurrentUserId();
        UserAction action = interactionService.addAction(userId, dto);
        return ApiResponse.ok("Action added successfully", action);
    }

    @DeleteMapping("/user/actions/{id}")
    public ApiResponse<Void> removeAction(@PathVariable Long id) {
        Long userId = SecurityUtils.getCurrentUserId();
        interactionService.removeAction(userId, id);
        return ApiResponse.ok("Action removed successfully");
    }

    @GetMapping("/public/movies/{id}/stats")
    public ApiResponse<MovieStatsVO> getMovieStats(@PathVariable Long id) {
        MovieStatsVO stats = interactionService.getMovieStats(id);
        return ApiResponse.ok(stats);
    }
}
