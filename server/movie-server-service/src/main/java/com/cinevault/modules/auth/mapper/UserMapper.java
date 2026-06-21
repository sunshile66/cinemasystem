package com.cinevault.modules.auth.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cinevault.modules.auth.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {

    // MyBatis Plus BaseMapper already provides common CRUD.
    // Add custom queries here if needed.
}
