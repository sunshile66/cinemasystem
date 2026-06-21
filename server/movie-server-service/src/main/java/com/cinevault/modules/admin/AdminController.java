package com.cinevault.modules.admin;

import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/v1/admin")
@RequiredArgsConstructor
public class AdminController {

    private final JdbcTemplate jdbc;

    @GetMapping("/users")
    public ApiResponse<PageResponse<Map<String, Object>>> getUsers(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword) {
        String countSql = "SELECT COUNT(*) FROM mv_users WHERE deleted_at IS NULL";
        List<Map<String, Object>> users = jdbc.queryForList(
            "SELECT id, nickname, email, phone, avatar_url, role_id, account_status, gender, created_at " +
            "FROM mv_users WHERE deleted_at IS NULL ORDER BY created_at DESC LIMIT ? OFFSET ?", size, (page - 1) * size);
        Long total = jdbc.queryForObject(countSql, Long.class);
        return ApiResponse.ok(PageResponse.of(page, size, total != null ? total : 0, users));
    }

    @GetMapping("/orders")
    public ApiResponse<PageResponse<Map<String, Object>>> getOrders(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        List<Map<String, Object>> orders = jdbc.queryForList(
            "SELECT o.*, m.title as movie_title, c.display_name as cinema_name " +
            "FROM mv_orders o LEFT JOIN mv_movies m ON o.movie_id = m.id " +
            "LEFT JOIN mv_cinemas c ON (SELECT cinema_id FROM mv_halls h JOIN mv_screenings s ON h.id = s.hall_id WHERE s.id = o.screening_id) = c.id " +
            "WHERE o.deleted_at IS NULL ORDER BY o.created_at DESC LIMIT ? OFFSET ?", size, (page - 1) * size);
        Long total = jdbc.queryForObject("SELECT COUNT(*) FROM mv_orders WHERE deleted_at IS NULL", Long.class);
        return ApiResponse.ok(PageResponse.of(page, size, total != null ? total : 0, orders));
    }

    @GetMapping("/cinemas")
    public ApiResponse<PageResponse<Map<String, Object>>> getCinemas(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        List<Map<String, Object>> cinemas = jdbc.queryForList(
            "SELECT id, display_name, address_line, contact_phone, audit_status, operation_status, area_code, created_at " +
            "FROM mv_cinemas WHERE deleted_at IS NULL ORDER BY created_at DESC LIMIT ? OFFSET ?", size, (page - 1) * size);
        Long total = jdbc.queryForObject("SELECT COUNT(*) FROM mv_cinemas WHERE deleted_at IS NULL", Long.class);
        return ApiResponse.ok(PageResponse.of(page, size, total != null ? total : 0, cinemas));
    }

    @PutMapping("/cinemas/{id}/audit")
    public ApiResponse<String> auditCinema(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        int status = body.containsKey("auditStatus") ? ((Number) body.get("auditStatus")).intValue() : 1;
        String reason = (String) body.getOrDefault("auditNote", "");
        jdbc.update("UPDATE mv_cinemas SET audit_status = ?, audit_note = ?, audit_count = audit_count + 1 WHERE id = ?", status, reason, id);
        return ApiResponse.ok("Audit updated");
    }

    @PutMapping("/movies/{id}/audit")
    public ApiResponse<String> auditMovie(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        int status = body.containsKey("auditStatus") ? ((Number) body.get("auditStatus")).intValue() : 2;
        jdbc.update("UPDATE mv_movies SET audit_status = ? WHERE id = ?", status, id);
        return ApiResponse.ok("Audit updated");
    }

    @PutMapping("/users/{id}/status")
    public ApiResponse<String> updateUserStatus(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        int status = ((Number) body.get("accountStatus")).intValue();
        jdbc.update("UPDATE mv_users SET account_status = ? WHERE id = ?", status, id);
        return ApiResponse.ok("Status updated");
    }

    @PutMapping("/orders/{id}/refund")
    public ApiResponse<String> refundOrder(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        jdbc.update("UPDATE mv_orders SET order_status = CASE WHEN ? = 'approve' THEN 6 ELSE 4 END WHERE id = ?",
            body.getOrDefault("action", "approve"), id);
        return ApiResponse.ok("Refund processed");
    }
}
