package com.cinevault.modules.cinema.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.cinevault.common.annotation.RequirePermission;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import com.cinevault.common.security.SecurityUtils;
import com.cinevault.modules.cinema.dto.CinemaAuditDTO;
import com.cinevault.modules.cinema.dto.CinemaQueryDTO;
import com.cinevault.modules.cinema.dto.CinemaSaveDTO;
import com.cinevault.modules.cinema.entity.Cinema;
import com.cinevault.modules.cinema.service.CinemaService;
import com.cinevault.modules.screening.entity.Hall;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class CinemaController {

    private final CinemaService cinemaService;

    // ==================== Public Endpoints ====================

    @GetMapping("/public/cinemas")
    public ApiResponse<PageResponse<Cinema>> listCinemas(CinemaQueryDTO dto) {
        IPage<Cinema> page = cinemaService.queryCinemas(dto);
        PageResponse<Cinema> result = PageResponse.of(
                page.getCurrent(), page.getSize(), page.getTotal(), page.getRecords());
        return ApiResponse.ok(result);
    }

    @GetMapping("/public/cinemas/{id}")
    public ApiResponse<Map<String, Object>> getCinemaDetail(@PathVariable Long id) {
        Cinema cinema = cinemaService.getCinemaDetail(id);
        List<Hall> halls = cinemaService.getCinemaHalls(id);
        Map<String, Object> data = Map.of(
                "cinema", cinema,
                "halls", halls
        );
        return ApiResponse.ok(data);
    }

    // ==================== Admin Endpoints ====================

    @GetMapping("/admin/cinemas")
    @RequirePermission("cinemas.read")
    public ApiResponse<PageResponse<Cinema>> adminListCinemas(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Integer auditStatus) {
        IPage<Cinema> result = cinemaService.adminQueryCinemas(page, size, keyword, auditStatus);
        PageResponse<Cinema> pageResponse = PageResponse.of(
                result.getCurrent(), result.getSize(), result.getTotal(), result.getRecords());
        return ApiResponse.ok(pageResponse);
    }

    @PutMapping("/admin/cinemas/{id}/audit")
    @RequirePermission("cinemas.audit")
    public ApiResponse<Cinema> auditCinema(@PathVariable Long id, @Valid @RequestBody CinemaAuditDTO dto) {
        Cinema cinema = cinemaService.auditCinema(id, dto);
        return ApiResponse.ok("Cinema audited successfully", cinema);
    }

    // ==================== Cinema Admin Endpoints ====================

    @PutMapping("/cinema-admin/profile")
    public ApiResponse<Cinema> updateProfile(@Valid @RequestBody CinemaSaveDTO dto) {
        Long userId = SecurityUtils.getCurrentUserId();
        Cinema cinema = cinemaService.updateCinemaProfile(userId, dto);
        return ApiResponse.ok("Profile updated successfully", cinema);
    }
}
