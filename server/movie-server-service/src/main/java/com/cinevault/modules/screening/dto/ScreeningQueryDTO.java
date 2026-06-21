package com.cinevault.modules.screening.dto;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;

@Data
public class ScreeningQueryDTO {

    private Long movieId;
    private Long cinemaId;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate showDate;

    private Integer page = 1;
    private Integer size = 20;
}
