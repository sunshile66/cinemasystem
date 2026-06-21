package com.cinevault.modules.movie.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("mv_cast_crew")
public class CastCrew implements Serializable {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long movieId;
    private String personName;
    private String personNameEn;
    private String roleName;
    private String position;
    private String avatarUrl;
    private Integer sortOrder;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    @TableLogic
    private LocalDateTime deletedAt;
}
