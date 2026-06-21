package com.cinevault.modules.vip;

import com.cinevault.common.response.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class VipController {

    private final JdbcTemplate jdbc;

    @GetMapping("/public/vip-tiers")
    public ApiResponse<List<Map<String, Object>>> getPublicVipTiers() {
        List<Map<String, Object>> tiers = jdbc.queryForList(
            "SELECT id, tier_name, tier_level, discount_percent, max_discount_per_order, " +
            "monthly_free_coupons, points_multiplier, upgrade_min_points, perks, status " +
            "FROM mv_vip_tiers WHERE status = 1 ORDER BY tier_level");
        return ApiResponse.ok(tiers);
    }
}
