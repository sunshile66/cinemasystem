package com.cinevault.modules.movie.dto;

import lombok.Data;

@Data
public class MovieQueryDTO {

    private String keyword;
    private Long genreId;
    private String status;
    private String sort;
    private Integer page = 1;
    private Integer size = 20;
}
