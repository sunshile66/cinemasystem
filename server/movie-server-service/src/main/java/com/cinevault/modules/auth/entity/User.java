package com.cinevault.modules.auth.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

@Data
@TableName("mv_users")
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long roleId;

    private String nickname;

    @TableField("avatar_url")
    private String avatarUrl;

    private String email;

    private String phone;

    @TableField("password_hash")
    private String passwordHash;

    @TableField("account_status")
    private Integer accountStatus;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime deletedAt;

    /** Permissions loaded from role-permission mapping, stored transiently. */
    @TableField(exist = false)
    private List<String> permissionList;

    public boolean isEnabled() {
        return accountStatus != null && accountStatus == 0;
    }

    public String getLoginName() {
        return email;
    }
}
