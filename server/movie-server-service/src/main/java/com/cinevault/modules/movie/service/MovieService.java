package com.cinevault.modules.movie.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.genre.entity.Genre;
import com.cinevault.modules.genre.entity.MovieGenre;
import com.cinevault.modules.genre.mapper.GenreMapper;
import com.cinevault.modules.genre.mapper.MovieGenreMapper;
import com.cinevault.modules.movie.dto.MovieQueryDTO;
import com.cinevault.modules.movie.dto.MovieSaveDTO;
import com.cinevault.modules.movie.entity.CastCrew;
import com.cinevault.modules.movie.entity.Movie;
import com.cinevault.modules.movie.entity.MovieMedia;
import com.cinevault.modules.movie.entity.MovieRating;
import com.cinevault.modules.movie.mapper.CastCrewMapper;
import com.cinevault.modules.movie.mapper.MovieMapper;
import com.cinevault.modules.movie.mapper.MovieMediaMapper;
import com.cinevault.modules.movie.mapper.MovieRatingMapper;
import com.cinevault.modules.screening.entity.Hall;
import com.cinevault.modules.screening.entity.Screening;
import com.cinevault.modules.screening.mapper.HallMapper;
import com.cinevault.modules.screening.mapper.ScreeningMapper;
import com.cinevault.modules.cinema.entity.Cinema;
import com.cinevault.modules.cinema.mapper.CinemaMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class MovieService {

    private final MovieMapper movieMapper;
    private final GenreMapper genreMapper;
    private final MovieGenreMapper movieGenreMapper;
    private final CastCrewMapper castCrewMapper;
    private final MovieMediaMapper movieMediaMapper;
    private final MovieRatingMapper movieRatingMapper;
    private final ScreeningMapper screeningMapper;
    private final HallMapper hallMapper;
    private final CinemaMapper cinemaMapper;

    public IPage<Movie> queryMovies(MovieQueryDTO dto) {
        Page<Movie> page = Page.of(dto.getPage(), dto.getSize());
        LambdaQueryWrapper<Movie> wrapper = new LambdaQueryWrapper<>();

        if (StringUtils.hasText(dto.getKeyword())) {
            wrapper.and(w -> w
                    .like(Movie::getTitle, dto.getKeyword())
                    .or()
                    .like(Movie::getTitleEn, dto.getKeyword()));
        }

        if ("now-showing".equals(dto.getStatus())) {
            wrapper.le(Movie::getReleaseDate, LocalDate.now())
                    .eq(Movie::getAuditStatus, 2);
        } else if ("coming-soon".equals(dto.getStatus())) {
            wrapper.gt(Movie::getReleaseDate, LocalDate.now())
                    .eq(Movie::getAuditStatus, 2);
        } else if ("ended".equalsIgnoreCase(dto.getStatus())) {
            wrapper.lt(Movie::getReleaseDate, LocalDate.now().minusYears(1))
                    .eq(Movie::getAuditStatus, 2);
        }

        if (dto.getGenreId() != null) {
            List<Long> movieIds = movieGenreMapper.selectList(
                            new LambdaQueryWrapper<MovieGenre>()
                                    .eq(MovieGenre::getGenreId, dto.getGenreId()))
                    .stream()
                    .map(MovieGenre::getMovieId)
                    .collect(Collectors.toList());
            if (movieIds.isEmpty()) {
                return page;
            }
            wrapper.in(Movie::getId, movieIds);
        }

        if ("newest".equals(dto.getSort())) {
            wrapper.orderByDesc(Movie::getReleaseDate);
        } else if ("rating".equals(dto.getSort())) {
            wrapper.orderByDesc(Movie::getAvgRating);
        } else {
            // hottest: default, sort by wantCount
            wrapper.orderByDesc(Movie::getWantCount);
        }

        wrapper.eq(Movie::getAuditStatus, 2);

        return movieMapper.selectPage(page, wrapper);
    }

    public Movie getMovieDetail(Long id) {
        Movie movie = movieMapper.selectById(id);
        if (movie == null) {
            throw BusinessException.notFound("Movie not found: " + id);
        }
        return movie;
    }

    @Transactional
    public Movie createMovie(MovieSaveDTO dto) {
        Movie movie = new Movie();
        movie.setTitle(dto.getTitle());
        movie.setTitleEn(dto.getTitleEn());
        movie.setSlug(dto.getSlug() != null ? dto.getSlug() : dto.getTitle().toLowerCase().replaceAll("[^a-zA-Z0-9\\u4e00-\\u9fa5]+", "-"));
        movie.setCoverUrl(dto.getCoverUrl());
        movie.setBackdropUrl(dto.getBackdropUrl());
        movie.setSynopsis(dto.getSynopsis());
        movie.setDurationMinutes(dto.getDurationMinutes());
        movie.setReleaseDate(dto.getReleaseDate());
        movie.setProductionCountry(dto.getProductionCountry());
        movie.setContentRating(dto.getContentRating());
        movie.setAvgRating(dto.getAvgRating());
        movie.setRatingCount(0);
        movie.setWantCount(0);
        movie.setAuditStatus(0);

        movieMapper.insert(movie);

        if (dto.getGenreIds() != null && !dto.getGenreIds().isEmpty()) {
            for (Long genreId : dto.getGenreIds()) {
                MovieGenre mg = new MovieGenre();
                mg.setMovieId(movie.getId());
                mg.setGenreId(genreId);
                movieGenreMapper.insert(mg);
            }
        }

        log.info("Movie created: id={}, title={}", movie.getId(), movie.getTitle());
        return movie;
    }

    @Transactional
    public Movie updateMovie(Long id, MovieSaveDTO dto) {
        Movie movie = movieMapper.selectById(id);
        if (movie == null) {
            throw BusinessException.notFound("Movie not found: " + id);
        }

        movie.setTitle(dto.getTitle());
        movie.setTitleEn(dto.getTitleEn());
        if (dto.getSlug() != null) {
            movie.setSlug(dto.getSlug());
        }
        movie.setCoverUrl(dto.getCoverUrl());
        movie.setBackdropUrl(dto.getBackdropUrl());
        movie.setSynopsis(dto.getSynopsis());
        movie.setDurationMinutes(dto.getDurationMinutes());
        movie.setReleaseDate(dto.getReleaseDate());
        movie.setProductionCountry(dto.getProductionCountry());
        movie.setContentRating(dto.getContentRating());
        movie.setAvgRating(dto.getAvgRating());

        movieMapper.updateById(movie);

        if (dto.getGenreIds() != null) {
            movieGenreMapper.delete(new LambdaQueryWrapper<MovieGenre>()
                    .eq(MovieGenre::getMovieId, id));
            for (Long genreId : dto.getGenreIds()) {
                MovieGenre mg = new MovieGenre();
                mg.setMovieId(id);
                mg.setGenreId(genreId);
                movieGenreMapper.insert(mg);
            }
        }

        log.info("Movie updated: id={}, title={}", movie.getId(), movie.getTitle());
        return movie;
    }

    @Transactional
    public void deleteMovie(Long id) {
        Movie movie = movieMapper.selectById(id);
        if (movie == null) {
            throw BusinessException.notFound("Movie not found: " + id);
        }
        movieMapper.deleteById(id);
        movieGenreMapper.delete(new LambdaQueryWrapper<MovieGenre>()
                .eq(MovieGenre::getMovieId, id));
        log.info("Movie deleted: id={}", id);
    }

    public IPage<Movie> adminQueryMovies(Integer pageNum, Integer pageSize, String keyword, Integer auditStatus) {
        Page<Movie> page = Page.of(pageNum != null ? pageNum : 1, pageSize != null ? pageSize : 20);
        LambdaQueryWrapper<Movie> wrapper = new LambdaQueryWrapper<>();

        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w
                    .like(Movie::getTitle, keyword)
                    .or()
                    .like(Movie::getTitleEn, keyword));
        }

        if (auditStatus != null) {
            wrapper.eq(Movie::getAuditStatus, auditStatus);
        }

        wrapper.orderByDesc(Movie::getCreatedAt);
        return movieMapper.selectPage(page, wrapper);
    }

    public List<Genre> getMovieGenres(Long movieId) {
        List<Long> genreIds = movieGenreMapper.selectList(
                        new LambdaQueryWrapper<MovieGenre>()
                                .eq(MovieGenre::getMovieId, movieId))
                .stream()
                .map(MovieGenre::getGenreId)
                .collect(Collectors.toList());
        if (genreIds.isEmpty()) return List.of();
        return genreMapper.selectBatchIds(genreIds);
    }

    public List<CastCrew> getMovieCast(Long movieId) {
        return castCrewMapper.selectList(
                new LambdaQueryWrapper<CastCrew>()
                        .eq(CastCrew::getMovieId, movieId)
                        .orderByAsc(CastCrew::getSortOrder));
    }

    public List<MovieMedia> getMovieMedia(Long movieId) {
        return movieMediaMapper.selectList(
                new LambdaQueryWrapper<MovieMedia>()
                        .eq(MovieMedia::getMovieId, movieId)
                        .orderByAsc(MovieMedia::getSortOrder));
    }

    /** Enrich movies with their genre names (set on transient field) */
    public void enrichWithGenres(List<Movie> movies) {
        if (movies == null || movies.isEmpty()) return;
        List<Long> movieIds = movies.stream().map(Movie::getId).toList();
        List<MovieGenre> allMappings = movieGenreMapper.selectList(
                new LambdaQueryWrapper<MovieGenre>().in(MovieGenre::getMovieId, movieIds));
        if (allMappings.isEmpty()) return;
        List<Long> genreIds = allMappings.stream().map(MovieGenre::getGenreId).distinct().toList();
        List<Genre> allGenres = genreMapper.selectBatchIds(genreIds);
        Map<Long, String> genreIdToName = allGenres.stream()
                .collect(Collectors.toMap(Genre::getId, Genre::getName));
        Map<Long, List<String>> movieGenres = new HashMap<>();
        for (MovieGenre mg : allMappings) {
            String name = genreIdToName.get(mg.getGenreId());
            if (name != null) {
                movieGenres.computeIfAbsent(mg.getMovieId(), k -> new ArrayList<>()).add(name);
            }
        }
        for (Movie movie : movies) {
            movie.setGenreNames(movieGenres.getOrDefault(movie.getId(), List.of()));
        }
    }

    public IPage<MovieRating> getMovieReviews(Long movieId, Integer page, Integer pageSize) {
        return movieRatingMapper.selectPage(
                Page.of(page, pageSize),
                new LambdaQueryWrapper<MovieRating>()
                        .eq(MovieRating::getMovieId, movieId)
                        .isNotNull(MovieRating::getReviewText)
                        .ne(MovieRating::getReviewText, "")
                        .orderByDesc(MovieRating::getCreatedAt));
    }

    public Movie buildMovieDetail(Long id) {
        Movie movie = getMovieDetail(id);
        List<Genre> genres = getMovieGenres(id);
        List<CastCrew> castList = getMovieCast(id);
        List<MovieMedia> mediaList = getMovieMedia(id);

        // Populate transient fields
        movie.setGenreNames(genres.stream().map(Genre::getName).toList());

        // Director
        castList.stream().filter(c -> "director".equals(c.getPosition())).findFirst()
                .ifPresent(d -> movie.setDirector(d.getPersonName()));

        // Cast (actors)
        movie.setCast(castList.stream()
                .filter(c -> "actor".equals(c.getPosition()))
                .limit(6).map(CastCrew::getPersonName).toList());

        // Language from first screening
        List<Screening> screenings = screeningMapper.selectList(
                new LambdaQueryWrapper<Screening>()
                        .eq(Screening::getMovieId, id)
                        .ge(Screening::getShowDate, LocalDate.now())
                        .orderByAsc(Screening::getShowDate, Screening::getStartTime));
        if (!screenings.isEmpty()) {
            movie.setLanguage(screenings.get(0).getLanguageVersion());
        }

        // Trailer from media
        mediaList.stream().filter(m -> m.getMediaType() != null && m.getMediaType() == 1).findFirst()
                .ifPresent(t -> movie.setTrailerUrl(t.getFileUrl()));

        // Gallery from media
        movie.setGallery(mediaList.stream()
                .filter(m -> m.getMediaType() != null && m.getMediaType() == 2)
                .map(MovieMedia::getFileUrl).toList());

        // Status derived from release date
        if (movie.getReleaseDate() != null) {
            if (movie.getReleaseDate().isAfter(LocalDate.now())) {
                movie.setStatus("coming-soon");
            } else if (movie.getReleaseDate().isBefore(LocalDate.now().minusYears(1))) {
                movie.setStatus("ENDED");
            } else {
                movie.setStatus("now-showing");
            }
        }

        // Enrich screenings with cinema/hall names
        List<Map<String, Object>> enrichedScreenings = new ArrayList<>();
        for (Screening s : screenings) {
            Hall hall = hallMapper.selectById(s.getHallId());
            Cinema cinema = hall != null ? cinemaMapper.selectById(hall.getCinemaId()) : null;
            Map<String, Object> es = new java.util.LinkedHashMap<>();
            es.put("id", s.getId());
            es.put("hallId", s.getHallId());
            es.put("showDate", s.getShowDate().toString());
            es.put("startTime", s.getStartTime().toString());
            es.put("endTime", s.getEndTime().toString());
            es.put("baseTicketPrice", s.getBaseTicketPrice());
            es.put("languageVersion", s.getLanguageVersion());
            es.put("subtitleType", s.getSubtitleType());
            es.put("hallName", hall != null ? hall.getName() : "未知影厅");
            es.put("cinemaName", cinema != null ? cinema.getDisplayName() : "未知影院");
            es.put("cinemaId", cinema != null ? cinema.getId() : null);
            enrichedScreenings.add(es);
        }
        movie.setScreenings(enrichedScreenings);

        return movie;
    }
}
