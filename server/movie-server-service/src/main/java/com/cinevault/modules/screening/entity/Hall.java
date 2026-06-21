package com.cinevault.modules.screening.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("mv_halls")
public class Hall implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long cinemaId;

    private String name;

    private Integer hallType;

    private Integer totalSeats;

    private Integer rowCount;

    private Integer colCount;

    @TableField("supports_3d")
    private Integer supports3d;

    @TableField("supports_hfr")
    private Integer supportsHfr;

    private String audioSystem;

    private BigDecimal screenWidthM;

    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime deletedAt;
}
