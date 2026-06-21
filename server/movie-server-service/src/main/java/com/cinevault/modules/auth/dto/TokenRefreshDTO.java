package com.cinevault.modules.auth.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TokenRefreshDTO {

    @NotBlank(message = "Refresh token must not be blank")
    private String refreshToken;
}
