package com.cinevault.modules.ai.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RecommendResult {

    private Long movieId;
    private String title;
    private String coverUrl;
    private BigDecimal avgRating;
    private String reason;
    private List<String> genres;
    private Double score;
}
