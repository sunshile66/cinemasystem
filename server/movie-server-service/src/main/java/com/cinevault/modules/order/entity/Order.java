package com.cinevault.modules.order.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("mv_orders")
public class Order implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    private String orderNo;

    private Long userId;

    private Long screeningId;

    private Long movieId;

    private Long couponId;

    private Integer ticketCount;

    private BigDecimal subtotal;

    private BigDecimal discountAmount;

    private BigDecimal totalPaid;

    private Integer payChannel;

    private String payTransactionId;

    private Integer orderStatus;

    private BigDecimal refundAmount;

    private String refundReason;

    private LocalDateTime placedAt;

    private LocalDateTime paidAt;

    private LocalDateTime completedAt;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime deletedAt;
}
