package com.cinevault.modules.movie.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.cinevault.common.annotation.RequirePermission;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import com.cinevault.modules.movie.dto.MovieQueryDTO;
import com.cinevault.modules.movie.dto.MovieSaveDTO;
import com.cinevault.modules.movie.entity.Movie;
import com.cinevault.modules.movie.service.MovieService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class MovieController {

    private final MovieService movieService;

    // ==================== Public Endpoints ====================

    @GetMapping("/public/movies")
    public ApiResponse<PageResponse<Movie>> listMovies(MovieQueryDTO dto) {
        IPage<Movie> page = movieService.queryMovies(dto);
        movieService.enrichWithGenres(page.getRecords());
        PageResponse<Movie> result = PageResponse.of(
                page.getCurrent(), page.getSize(), page.getTotal(), page.getRecords());
        return ApiResponse.ok(result);
    }

    @GetMapping("/public/movies/{id}")
    public ApiResponse<Map<String, Object>> getMovieDetail(@PathVariable Long id) {
        Map<String, Object> data = movieService.buildMovieDetail(id);
        return ApiResponse.ok(data);
    }

    @GetMapping("/public/movies/{id}/cast")
    public ApiResponse<?> getMovieCast(@PathVariable Long id) {
        return ApiResponse.ok(movieService.getMovieCast(id));
    }

    @GetMapping("/public/movies/{id}/media")
    public ApiResponse<?> getMovieMedia(@PathVariable Long id) {
        return ApiResponse.ok(movieService.getMovieMedia(id));
    }

    @GetMapping("/public/movies/{id}/reviews")
    public ApiResponse<?> getMovieReviews(@PathVariable Long id,
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "5") Integer pageSize) {
        return ApiResponse.ok(movieService.getMovieReviews(id, page, pageSize));
    }

    // ==================== Admin Endpoints ====================

    @GetMapping("/admin/movies")
    @RequirePermission("movie:view")
    public ApiResponse<PageResponse<Movie>> adminListMovies(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Integer auditStatus) {
        IPage<Movie> result = movieService.adminQueryMovies(page, size, keyword, auditStatus);
        return ApiResponse.ok(PageResponse.of(
                result.getCurrent(), result.getSize(), result.getTotal(), result.getRecords()));
    }

    @PostMapping("/admin/movies")
    @RequirePermission("movie:create")
    public ApiResponse<Movie> createMovie(@Valid @RequestBody MovieSaveDTO dto) {
        return ApiResponse.ok("Movie created successfully", movieService.createMovie(dto));
    }

    @PutMapping("/admin/movies/{id}")
    @RequirePermission("movie:update")
    public ApiResponse<Movie> updateMovie(@PathVariable Long id, @Valid @RequestBody MovieSaveDTO dto) {
        return ApiResponse.ok("Movie updated successfully", movieService.updateMovie(id, dto));
    }

    @DeleteMapping("/admin/movies/{id}")
    @RequirePermission("movie:delete")
    public ApiResponse<Void> deleteMovie(@PathVariable Long id) {
        movieService.deleteMovie(id);
        return ApiResponse.ok("Movie deleted successfully");
    }
}
