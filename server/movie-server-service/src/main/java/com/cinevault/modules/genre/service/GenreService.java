package com.cinevault.modules.genre.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.genre.dto.GenreSaveDTO;
import com.cinevault.modules.genre.entity.Genre;
import com.cinevault.modules.genre.mapper.GenreMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class GenreService {

    private final GenreMapper genreMapper;

    public List<Genre> getAllGenres() {
        return genreMapper.selectList(
                new LambdaQueryWrapper<Genre>()
                        .orderByAsc(Genre::getSortOrder)
                        .orderByAsc(Genre::getId));
    }

    public Genre getGenreById(Long id) {
        Genre genre = genreMapper.selectById(id);
        if (genre == null) {
            throw BusinessException.notFound("Genre not found: " + id);
        }
        return genre;
    }

    @Transactional
    public Genre createGenre(GenreSaveDTO dto) {
        Long count = genreMapper.selectCount(
                new LambdaQueryWrapper<Genre>()
                        .eq(Genre::getName, dto.getName()));
        if (count > 0) {
            throw BusinessException.badRequest("Genre name already exists: " + dto.getName());
        }

        Genre genre = new Genre();
        genre.setName(dto.getName());
        genre.setSlug(dto.getSlug() != null ? dto.getSlug() : dto.getName().toLowerCase().replaceAll("[^a-zA-Z0-9]+", "-"));
        genre.setDescription(dto.getDescription());
        genre.setSortOrder(dto.getSortOrder() != null ? dto.getSortOrder() : 0);

        genreMapper.insert(genre);
        log.info("Genre created: id={}, name={}", genre.getId(), genre.getName());
        return genre;
    }

    @Transactional
    public Genre updateGenre(Long id, GenreSaveDTO dto) {
        Genre genre = genreMapper.selectById(id);
        if (genre == null) {
            throw BusinessException.notFound("Genre not found: " + id);
        }

        genre.setName(dto.getName());
        if (dto.getSlug() != null) {
            genre.setSlug(dto.getSlug());
        }
        genre.setDescription(dto.getDescription());
        genre.setSortOrder(dto.getSortOrder());

        genreMapper.updateById(genre);
        log.info("Genre updated: id={}, name={}", genre.getId(), genre.getName());
        return genre;
    }

    @Transactional
    public void deleteGenre(Long id) {
        Genre genre = genreMapper.selectById(id);
        if (genre == null) {
            throw BusinessException.notFound("Genre not found: " + id);
        }
        genreMapper.deleteById(id);
        log.info("Genre deleted: id={}", id);
    }
}
