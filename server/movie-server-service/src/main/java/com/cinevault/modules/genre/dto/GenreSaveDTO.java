package com.cinevault.modules.genre.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class GenreSaveDTO {

    @NotBlank(message = "Genre name must not be blank")
    private String name;

    private String slug;
    private String description;
    private Integer sortOrder;
}
