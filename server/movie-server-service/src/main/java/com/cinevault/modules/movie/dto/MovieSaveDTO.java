package com.cinevault.modules.movie.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Data
public class MovieSaveDTO {

    @NotBlank(message = "Title must not be blank")
    private String title;

    private String titleEn;
    private String slug;
    private String coverUrl;
    private String backdropUrl;
    private String synopsis;
    private Integer durationMinutes;
    private LocalDate releaseDate;
    private String productionCountry;
    private String contentRating;
    private BigDecimal avgRating;

    private List<Long> genreIds;
}
