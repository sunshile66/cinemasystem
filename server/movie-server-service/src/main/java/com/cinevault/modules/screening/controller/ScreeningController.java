package com.cinevault.modules.screening.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import com.cinevault.modules.screening.dto.*;
import com.cinevault.modules.screening.entity.Hall;
import com.cinevault.modules.screening.entity.Screening;
import com.cinevault.modules.screening.service.ScreeningService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class ScreeningController {

    private final ScreeningService screeningService;

    // ==================== Public Endpoints ====================

    @GetMapping("/public/screenings")
    public ApiResponse<PageResponse<Screening>> listScreenings(ScreeningQueryDTO dto) {
        IPage<Screening> page = screeningService.queryScreenings(dto);
        PageResponse<Screening> result = PageResponse.of(
                page.getCurrent(), page.getSize(), page.getTotal(), page.getRecords());
        return ApiResponse.ok(result);
    }

    @GetMapping("/public/screenings/{id}/seats")
    public ApiResponse<Map<String, Object>> getScreeningSeats(@PathVariable Long id) {
        List<SeatStatusVO> seats = screeningService.getScreeningSeats(id);
        Map<String, Object> data = Map.of("seats", seats);
        return ApiResponse.ok(data);
    }

    // ==================== Cinema Admin Endpoints ====================

    @PostMapping("/cinema-admin/screenings")
    public ApiResponse<Screening> createScreening(@Valid @RequestBody ScreeningSaveDTO dto) {
        Screening screening = screeningService.createScreening(dto);
        return ApiResponse.ok("Screening created successfully", screening);
    }

    @PostMapping("/cinema-admin/screenings/batch")
    public ApiResponse<List<Screening>> batchCreateScreenings(@Valid @RequestBody ScreeningBatchDTO dto) {
        List<Screening> screenings = screeningService.batchCreateScreenings(dto);
        return ApiResponse.ok("Batch screenings created successfully", screenings);
    }

    @GetMapping("/cinema-admin/halls")
    public ApiResponse<PageResponse<Hall>> listHalls(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer size,
            @RequestParam(required = false) Long cinemaId) {
        IPage<Hall> result = screeningService.queryHalls(page, size, cinemaId);
        PageResponse<Hall> pageResponse = PageResponse.of(
                result.getCurrent(), result.getSize(), result.getTotal(), result.getRecords());
        return ApiResponse.ok(pageResponse);
    }

    @GetMapping("/cinema-admin/halls/{id}")
    public ApiResponse<Hall> getHallDetail(@PathVariable Long id) {
        Hall hall = screeningService.getHallDetail(id);
        return ApiResponse.ok(hall);
    }

    @PostMapping("/cinema-admin/halls")
    public ApiResponse<Hall> createHall(@RequestBody Map<String, Object> body) {
        Long cinemaId = body.get("cinemaId") != null
                ? Long.valueOf(body.get("cinemaId").toString()) : null;
        String name = (String) body.get("name");
        Integer hallType = body.get("hallType") != null
                ? Integer.valueOf(body.get("hallType").toString()) : null;
        Integer rowCount = body.get("rowCount") != null
                ? Integer.valueOf(body.get("rowCount").toString()) : null;
        Integer colCount = body.get("colCount") != null
                ? Integer.valueOf(body.get("colCount").toString()) : null;
        Integer supports3d = body.get("supports3d") != null
                ? Integer.valueOf(body.get("supports3d").toString()) : null;

        Hall hall = screeningService.createHall(cinemaId, name, hallType, rowCount, colCount, supports3d);
        return ApiResponse.ok("Hall created successfully", hall);
    }

    @DeleteMapping("/cinema-admin/halls/{id}")
    public ApiResponse<Void> deleteHall(@PathVariable Long id) {
        screeningService.deleteHall(id);
        return ApiResponse.ok("Hall deleted successfully");
    }
}
