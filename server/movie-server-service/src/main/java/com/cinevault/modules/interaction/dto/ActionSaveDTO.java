package com.cinevault.modules.interaction.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ActionSaveDTO {

    @JsonProperty("targetId")
    private Long movieId;

    private String actionType;

    /** Parse actionType string to int: WANT_TO_SEE=4, LIKE=3, FAVORITE=1, FOLLOW=2 */
    public Integer getActionTypeInt() {
        if (actionType == null) return null;
        return switch (actionType.toUpperCase()) {
            case "WANT_TO_SEE" -> 4;
            case "LIKE" -> 3;
            case "FAVORITE" -> 1;
            case "FOLLOW" -> 2;
            default -> Integer.parseInt(actionType);
        };
    }
}
