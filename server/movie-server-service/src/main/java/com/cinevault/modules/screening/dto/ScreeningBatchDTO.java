package com.cinevault.modules.screening.dto;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@Data
public class ScreeningBatchDTO {

    @NotNull(message = "Movie ID must not be null")
    private Long movieId;

    @NotNull(message = "Hall ID must not be null")
    private Long hallId;

    @NotNull(message = "Base ticket price must not be null")
    private BigDecimal baseTicketPrice;

    private BigDecimal surgeMultiplier;
    private String languageVersion;
    private String subtitleType;

    @NotEmpty(message = "Time slots must not be empty")
    private List<TimeSlot> timeSlots;

    @Data
    public static class TimeSlot {

        @NotNull(message = "Show date must not be null")
        @DateTimeFormat(pattern = "yyyy-MM-dd")
        private LocalDate showDate;

        @NotNull(message = "Start time must not be null")
        private LocalTime startTime;

        @NotNull(message = "End time must not be null")
        private LocalTime endTime;
    }
}
