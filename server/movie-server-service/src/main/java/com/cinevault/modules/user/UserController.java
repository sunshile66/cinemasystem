package com.cinevault.modules.user;

import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import com.cinevault.common.security.SecurityUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/v1/user")
@RequiredArgsConstructor
public class UserController {

    private final JdbcTemplate jdbc;

    @GetMapping("/vip")
    public ApiResponse<?> getVipInfo() {
        Long userId = SecurityUtils.getCurrentUserId();
        try {
            Map<String, Object> vip = jdbc.queryForMap(
                "SELECT vm.*, vl.tier_name, vl.discount_percent, vl.monthly_free_coupons, vl.points_multiplier " +
                "FROM mv_user_vip vm JOIN mv_vip_tiers vl ON vm.tier_id = vl.id WHERE vm.user_id = ?", userId);
            return ApiResponse.ok(vip);
        } catch (Exception e) {
            return ApiResponse.ok(Map.of("hasVip", false, "message", "Not a VIP member yet"));
        }
    }

    @GetMapping("/coupons")
    public ApiResponse<PageResponse<Map<String, Object>>> getCoupons(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        Long userId = SecurityUtils.getCurrentUserId();
        List<Map<String, Object>> coupons = jdbc.queryForList(
            "SELECT * FROM mv_user_coupons WHERE user_id = ? ORDER BY created_at DESC LIMIT ? OFFSET ?",
            userId, size, (page - 1) * size);
        Long total = jdbc.queryForObject("SELECT COUNT(*) FROM mv_user_coupons WHERE user_id = ?", Long.class, userId);
        return ApiResponse.ok(PageResponse.of(page, size, total != null ? total : 0, coupons));
    }

    @GetMapping("/messages")
    public ApiResponse<PageResponse<Map<String, Object>>> getMessages(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        Long userId = SecurityUtils.getCurrentUserId();
        List<Map<String, Object>> msgs = jdbc.queryForList(
            "SELECT * FROM mv_notifications WHERE user_id = ? AND deleted_at IS NULL ORDER BY created_at DESC LIMIT ? OFFSET ?",
            userId, size, (page - 1) * size);
        Long total = jdbc.queryForObject("SELECT COUNT(*) FROM mv_notifications WHERE user_id = ? AND deleted_at IS NULL", Long.class, userId);
        return ApiResponse.ok(PageResponse.of(page, size, total != null ? total : 0, msgs));
    }

    @PutMapping("/messages/{id}/read")
    public ApiResponse<String> markRead(@PathVariable Long id) {
        jdbc.update("UPDATE mv_notifications SET is_read = 1 WHERE id = ?", id);
        return ApiResponse.ok("Marked as read");
    }

    @GetMapping("/profile")
    public ApiResponse<?> getProfile() {
        Long userId = SecurityUtils.getCurrentUserId();
        if (userId == null) return ApiResponse.unauthorized("Not logged in");
        try {
            Map<String, Object> user = jdbc.queryForMap(
                "SELECT id, nickname, email, phone, avatar_url, gender, account_status, created_at FROM mv_users WHERE id = ?", userId);
            return ApiResponse.ok(user);
        } catch (Exception e) {
            return ApiResponse.fail(500, "Failed to load profile");
        }
    }

    @PutMapping("/profile")
    public ApiResponse<String> updateProfile(@RequestBody Map<String, Object> body) {
        Long userId = SecurityUtils.getCurrentUserId();
        if (userId == null) return ApiResponse.unauthorized("Not logged in");
        jdbc.update("UPDATE mv_users SET nickname = ?, phone = ? WHERE id = ?",
            body.getOrDefault("nickname", ""), body.getOrDefault("phone", ""), userId);
        return ApiResponse.ok("Profile updated");
    }

    @GetMapping("/vip-tiers")
    public ApiResponse<List<Map<String, Object>>> getVipTiers() {
        List<Map<String, Object>> tiers = jdbc.queryForList("SELECT * FROM mv_vip_tiers WHERE status = 1 ORDER BY tier_level");
        return ApiResponse.ok(tiers);
    }
}
