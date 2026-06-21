package com.cinevault.modules.cinema.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class CinemaAuditDTO {

    @NotNull(message = "Audit status must not be null")
    private Integer auditStatus;

    private String auditNote;
}
