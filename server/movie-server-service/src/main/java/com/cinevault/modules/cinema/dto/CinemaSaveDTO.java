package com.cinevault.modules.cinema.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class CinemaSaveDTO {

    private String accountName;
    private String password;

    @NotBlank(message = "Display name must not be blank")
    private String displayName;

    private String slug;
    private String coverUrl;
    private String addressLine;
    private String contactPhone;
    private Integer areaCode;
}
