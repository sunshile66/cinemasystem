package com.cinevault.modules.cinema.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.cinema.dto.CinemaAuditDTO;
import com.cinevault.modules.cinema.dto.CinemaQueryDTO;
import com.cinevault.modules.cinema.dto.CinemaSaveDTO;
import com.cinevault.modules.cinema.entity.Cinema;
import com.cinevault.modules.cinema.mapper.CinemaMapper;
import com.cinevault.modules.screening.entity.Hall;
import com.cinevault.modules.screening.mapper.HallMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class CinemaService {

    private final CinemaMapper cinemaMapper;
    private final HallMapper hallMapper;

    public IPage<Cinema> queryCinemas(CinemaQueryDTO dto) {
        Page<Cinema> page = Page.of(dto.getPage(), dto.getSize());
        LambdaQueryWrapper<Cinema> wrapper = new LambdaQueryWrapper<>();

        if (dto.getAreaCode() != null) {
            wrapper.eq(Cinema::getAreaCode, dto.getAreaCode());
        }

        if (StringUtils.hasText(dto.getKeyword())) {
            wrapper.and(w -> w
                    .like(Cinema::getDisplayName, dto.getKeyword())
                    .or()
                    .like(Cinema::getAddressLine, dto.getKeyword()));
        }

        if (dto.getBrandId() != null) {
            wrapper.eq(Cinema::getId, dto.getBrandId());
        }

        wrapper.eq(Cinema::getAuditStatus, 1)
                .eq(Cinema::getOperationStatus, 1)
                .orderByAsc(Cinema::getDisplayName);

        return cinemaMapper.selectPage(page, wrapper);
    }

    public Cinema getCinemaDetail(Long id) {
        Cinema cinema = cinemaMapper.selectById(id);
        if (cinema == null) {
            throw BusinessException.notFound("Cinema not found: " + id);
        }
        return cinema;
    }

    public List<Hall> getCinemaHalls(Long cinemaId) {
        return hallMapper.selectList(
                new LambdaQueryWrapper<Hall>()
                        .eq(Hall::getCinemaId, cinemaId)
                        .orderByAsc(Hall::getName));
    }

    public IPage<Cinema> adminQueryCinemas(Integer pageNum, Integer pageSize, String keyword, Integer auditStatus) {
        Page<Cinema> page = Page.of(pageNum != null ? pageNum : 1, pageSize != null ? pageSize : 20);
        LambdaQueryWrapper<Cinema> wrapper = new LambdaQueryWrapper<>();

        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w
                    .like(Cinema::getDisplayName, keyword)
                    .or()
                    .like(Cinema::getAccountName, keyword));
        }

        if (auditStatus != null) {
            wrapper.eq(Cinema::getAuditStatus, auditStatus);
        }

        wrapper.orderByDesc(Cinema::getCreatedAt);
        return cinemaMapper.selectPage(page, wrapper);
    }

    @Transactional
    public Cinema auditCinema(Long id, CinemaAuditDTO dto) {
        Cinema cinema = cinemaMapper.selectById(id);
        if (cinema == null) {
            throw BusinessException.notFound("Cinema not found: " + id);
        }

        cinema.setAuditStatus(dto.getAuditStatus());
        cinema.setAuditNote(dto.getAuditNote());
        cinema.setAuditCount(cinema.getAuditCount() != null ? cinema.getAuditCount() + 1 : 1);

        cinemaMapper.updateById(cinema);
        log.info("Cinema audited: id={}, status={}", id, dto.getAuditStatus());
        return cinema;
    }

    @Transactional
    public Cinema updateCinemaProfile(Long cinemaId, CinemaSaveDTO dto) {
        Cinema cinema = cinemaMapper.selectById(cinemaId);
        if (cinema == null) {
            throw BusinessException.notFound("Cinema not found: " + cinemaId);
        }

        cinema.setDisplayName(dto.getDisplayName());
        if (dto.getSlug() != null) {
            cinema.setSlug(dto.getSlug());
        }
        cinema.setCoverUrl(dto.getCoverUrl());
        cinema.setAddressLine(dto.getAddressLine());
        cinema.setContactPhone(dto.getContactPhone());
        cinema.setAreaCode(dto.getAreaCode());

        cinemaMapper.updateById(cinema);
        log.info("Cinema profile updated: id={}", cinemaId);
        return cinema;
    }
}
