package com.cinevault.modules.genre.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cinevault.modules.genre.entity.MovieGenre;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface MovieGenreMapper extends BaseMapper<MovieGenre> {
}
