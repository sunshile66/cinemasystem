package com.cinevault.modules.dashboard.controller;

import com.cinevault.common.response.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.*;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class DashboardController {

    private final JdbcTemplate jdbc;

    @GetMapping("/admin/dashboard")
    public ApiResponse<Map<String, Object>> getDashboard() {
        Map<String, Object> data = new LinkedHashMap<>();

        // Total users
        Long totalUsers = jdbc.queryForObject("SELECT COUNT(*) FROM mv_users WHERE deleted_at IS NULL", Long.class);
        data.put("totalUsers", totalUsers != null ? totalUsers : 0);

        // Total movies
        Long totalMovies = jdbc.queryForObject("SELECT COUNT(*) FROM mv_movies WHERE deleted_at IS NULL AND audit_status = 2", Long.class);
        data.put("totalMovies", totalMovies != null ? totalMovies : 0);

        // Total cinemas
        Long totalCinemas = jdbc.queryForObject("SELECT COUNT(*) FROM mv_cinemas WHERE deleted_at IS NULL AND audit_status = 1", Long.class);
        data.put("totalCinemas", totalCinemas != null ? totalCinemas : 0);

        // Today's orders
        String today = LocalDate.now().toString();
        Long todayOrders = jdbc.queryForObject(
            "SELECT COUNT(*) FROM mv_orders WHERE DATE(created_at) = ? AND deleted_at IS NULL", Long.class, today);
        data.put("todayOrders", todayOrders != null ? todayOrders : 0);

        // Today's sales
        Double todaySales = jdbc.queryForObject(
            "SELECT COALESCE(SUM(total_paid), 0) FROM mv_orders WHERE DATE(created_at) = ? AND order_status IN (1,2,3) AND deleted_at IS NULL", Double.class, today);
        data.put("todaySales", todaySales != null ? todaySales : 0.0);

        // Genre distribution for pie chart
        List<Map<String, Object>> genreDist = jdbc.queryForList(
            "SELECT g.name, COUNT(mg.movie_id) as cnt FROM mv_genres g " +
            "LEFT JOIN mv_movie_genres mg ON g.id = mg.genre_id " +
            "GROUP BY g.id, g.name ORDER BY cnt DESC");
        data.put("genreDistribution", genreDist);

        // Top 10 movies by rating
        List<Map<String, Object>> topMovies = jdbc.queryForList(
            "SELECT id, title, avg_rating, want_count FROM mv_movies " +
            "WHERE deleted_at IS NULL AND audit_status = 2 ORDER BY avg_rating DESC LIMIT 10");
        data.put("topMovies", topMovies);

        // Sales trend (last 30 days mock data - in production, query from orders)
        List<Map<String, Object>> salesTrend = new ArrayList<>();
        for (int i = 29; i >= 0; i--) {
            String date = LocalDate.now().minusDays(i).toString();
            Double amount = jdbc.queryForObject(
                "SELECT COALESCE(SUM(total_paid), 0) FROM mv_orders WHERE DATE(created_at) = ? AND order_status IN (1,2,3) AND deleted_at IS NULL", Double.class, date);
            salesTrend.add(Map.of("date", date, "amount", amount != null ? amount : 0.0));
        }
        data.put("salesTrend", salesTrend);

        return ApiResponse.ok(data);
    }
}
