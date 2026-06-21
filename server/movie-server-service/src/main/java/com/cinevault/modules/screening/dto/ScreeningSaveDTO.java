package com.cinevault.modules.screening.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;

@Data
public class ScreeningSaveDTO {

    @NotNull(message = "Movie ID must not be null")
    private Long movieId;

    @NotNull(message = "Hall ID must not be null")
    private Long hallId;

    @NotNull(message = "Show date must not be null")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate showDate;

    @NotNull(message = "Start time must not be null")
    private LocalTime startTime;

    @NotNull(message = "End time must not be null")
    private LocalTime endTime;

    @NotNull(message = "Base ticket price must not be null")
    private BigDecimal baseTicketPrice;

    private BigDecimal surgeMultiplier;
    private String languageVersion;
    private String subtitleType;
    private Integer isPresale;
}
