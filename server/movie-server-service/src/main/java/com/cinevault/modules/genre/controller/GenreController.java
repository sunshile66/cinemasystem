package com.cinevault.modules.genre.controller;

import com.cinevault.common.annotation.RequirePermission;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.modules.genre.dto.GenreSaveDTO;
import com.cinevault.modules.genre.entity.Genre;
import com.cinevault.modules.genre.service.GenreService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class GenreController {

    private final GenreService genreService;

    @GetMapping("/public/genres")
    public ApiResponse<List<Genre>> listGenres() {
        List<Genre> genres = genreService.getAllGenres();
        return ApiResponse.ok(genres);
    }

    @PostMapping("/admin/genres")
    @RequirePermission("genres.create")
    public ApiResponse<Genre> createGenre(@Valid @RequestBody GenreSaveDTO dto) {
        Genre genre = genreService.createGenre(dto);
        return ApiResponse.ok("Genre created successfully", genre);
    }

    @PutMapping("/admin/genres/{id}")
    @RequirePermission("genres.update")
    public ApiResponse<Genre> updateGenre(@PathVariable Long id, @Valid @RequestBody GenreSaveDTO dto) {
        Genre genre = genreService.updateGenre(id, dto);
        return ApiResponse.ok("Genre updated successfully", genre);
    }

    @DeleteMapping("/admin/genres/{id}")
    @RequirePermission("genres.delete")
    public ApiResponse<Void> deleteGenre(@PathVariable Long id) {
        genreService.deleteGenre(id);
        return ApiResponse.ok("Genre deleted successfully");
    }
}
