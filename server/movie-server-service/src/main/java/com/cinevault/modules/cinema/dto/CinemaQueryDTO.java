package com.cinevault.modules.cinema.dto;

import lombok.Data;

@Data
public class CinemaQueryDTO {

    private Integer areaCode;
    private String keyword;
    private Long brandId;
    private Integer page = 1;
    private Integer size = 20;
}
