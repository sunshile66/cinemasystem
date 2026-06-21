package com.cinevault.modules.movie.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Data
@TableName("mv_movies")
public class Movie implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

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

    private Integer ratingCount;

    private Integer wantCount;

    private Integer auditStatus;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime deletedAt;

    @TableField(exist = false)
    @com.fasterxml.jackson.annotation.JsonProperty("genre")
    private List<String> genreNames;

    @TableField(exist = false)
    private String director;

    @TableField(exist = false)
    private List<String> cast;

    @TableField(exist = false)
    private String language;

    @TableField(exist = false)
    private String trailerUrl;

    @TableField(exist = false)
    private List<String> gallery;

    @TableField(exist = false)
    private String status;

    @TableField(exist = false)
    private List<Map<String, Object>> screenings;
}
