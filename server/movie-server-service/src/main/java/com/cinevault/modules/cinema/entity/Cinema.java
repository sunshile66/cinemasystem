package com.cinevault.modules.cinema.entity;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.Collections;
import java.util.List;

@Data
@TableName("mv_cinemas")
public class Cinema implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    @JsonIgnore
    private String accountName;

    @JsonIgnore
    private String passwordHash;

    @JsonProperty("name")
    private String displayName;

    private String slug;

    @JsonProperty("poster")
    private String coverUrl;

    @JsonProperty("address")
    private String addressLine;

    @JsonProperty("phone")
    private String contactPhone;

    @JsonProperty("longitude")
    private BigDecimal geoLng;

    @JsonProperty("latitude")
    private BigDecimal geoLat;

    private Integer areaCode;

    @JsonIgnore
    private LocalTime businessHoursStart;

    @JsonIgnore
    private LocalTime businessHoursEnd;

    /** JSON array string like ["IMAX","3D","停车"] */
    private String features;

    private Integer auditStatus;

    @JsonIgnore
    private String auditNote;

    @JsonIgnore
    private Integer auditCount;

    private Integer operationStatus;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime deletedAt;

    /** Parse features JSON string to array for frontend */
    @JsonProperty("tags")
    public List<String> getTags() {
        if (features == null || features.isBlank()) return Collections.emptyList();
        try {
            return new com.fasterxml.jackson.databind.ObjectMapper()
                    .readValue(features, List.class);
        } catch (Exception e) {
            return Collections.emptyList();
        }
    }

    /** Transient: city derived from areaCode */
    @JsonProperty("city")
    public String getCity() {
        if (areaCode == null) return null;
        int code = areaCode / 10000;
        return switch (code) {
            case 11 -> "北京";
            case 31 -> "上海";
            case 44 -> areaCode / 100 == 4403 ? "深圳" : "广州";
            case 33 -> "杭州";
            case 51 -> "成都";
            case 42 -> "武汉";
            case 32 -> "南京";
            case 50 -> "重庆";
            default -> "其他";
        };
    }

    @JsonProperty("district")
    public String getDistrict() {
        if (areaCode == null) return null;
        int code = (areaCode / 100) % 100;
        return switch (code) {
            case 1 -> "东城区";
            case 2 -> "西城区";
            case 5 -> "朝阳区";
            case 6 -> "海淀区";
            case 7 -> "丰台区";
            case 8 -> "大兴区";
            default -> null;
        };
    }
}
