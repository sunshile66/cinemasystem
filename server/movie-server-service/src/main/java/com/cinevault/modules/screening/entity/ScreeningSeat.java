package com.cinevault.modules.screening.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("mv_screening_seats")
public class ScreeningSeat implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long screeningId;

    private Long seatId;

    private Long orderItemId;

    private Integer seatStatus;

    private String lockSessionId;

    private LocalDateTime lockExpiresAt;

    private BigDecimal soldPrice;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}
