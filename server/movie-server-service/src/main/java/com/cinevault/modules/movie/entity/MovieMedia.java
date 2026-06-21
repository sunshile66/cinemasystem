package com.cinevault.modules.movie.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("mv_movie_media")
public class MovieMedia implements Serializable {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long movieId;
    private Integer mediaType;
    private String title;
    private String fileUrl;
    private String thumbnailUrl;
    private Integer sortOrder;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    @TableLogic
    private LocalDateTime deletedAt;
}
