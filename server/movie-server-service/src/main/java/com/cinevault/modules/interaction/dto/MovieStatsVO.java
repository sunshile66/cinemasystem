package com.cinevault.modules.interaction.dto;

import lombok.Data;

@Data
public class MovieStatsVO {

    private Long movieId;
    private Long likeCount;
    private Long wantCount;
    private Long favoriteCount;
}
