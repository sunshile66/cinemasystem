package com.cinevault.modules.screening.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SeatStatusVO {

    private Long seatId;
    private String seatLabel;
    private Integer rowIndex;
    private Integer colIndex;
    private Integer seatKind;
    private Integer seatStatus;
    private java.math.BigDecimal price;
}
