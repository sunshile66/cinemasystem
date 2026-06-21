package com.cinevault.modules.order.dto;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

@Data
public class CreateOrderDTO {

    @NotNull(message = "Screening ID must not be null")
    private Long screeningId;

    @NotNull(message = "Movie ID must not be null")
    private Long movieId;

    @NotEmpty(message = "Seat IDs must not be empty")
    private List<Long> seatIds;
}
