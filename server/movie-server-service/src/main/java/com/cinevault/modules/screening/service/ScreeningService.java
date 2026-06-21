package com.cinevault.modules.screening.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.screening.dto.*;
import com.cinevault.modules.screening.entity.*;
import com.cinevault.modules.screening.mapper.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class ScreeningService {

    private final ScreeningMapper screeningMapper;
    private final ScreeningSeatMapper screeningSeatMapper;
    private final HallMapper hallMapper;
    private final HallSeatMapper hallSeatMapper;

    public IPage<Screening> queryScreenings(ScreeningQueryDTO dto) {
        Page<Screening> page = Page.of(dto.getPage(), dto.getSize());
        LambdaQueryWrapper<Screening> wrapper = new LambdaQueryWrapper<>();

        if (dto.getMovieId() != null) {
            wrapper.eq(Screening::getMovieId, dto.getMovieId());
        }
        if (dto.getCinemaId() != null) {
            wrapper.eq(Screening::getHallId, dto.getCinemaId());
        }
        if (dto.getShowDate() != null) {
            wrapper.eq(Screening::getShowDate, dto.getShowDate());
        }

        wrapper.eq(Screening::getStatus, 1)
                .orderByAsc(Screening::getShowDate)
                .orderByAsc(Screening::getStartTime);

        return screeningMapper.selectPage(page, wrapper);
    }

    public List<SeatStatusVO> getScreeningSeats(Long screeningId) {
        Screening screening = screeningMapper.selectById(screeningId);
        if (screening == null) {
            throw BusinessException.notFound("Screening not found: " + screeningId);
        }

        Hall hall = hallMapper.selectById(screening.getHallId());
        if (hall == null) {
            throw BusinessException.notFound("Hall not found: " + screening.getHallId());
        }

        List<HallSeat> hallSeats = hallSeatMapper.selectList(
                new LambdaQueryWrapper<HallSeat>()
                        .eq(HallSeat::getHallId, hall.getId())
                        .eq(HallSeat::getStatus, 1));

        List<ScreeningSeat> screeningSeats = screeningSeatMapper.selectList(
                new LambdaQueryWrapper<ScreeningSeat>()
                        .eq(ScreeningSeat::getScreeningId, screeningId));

        Map<Long, ScreeningSeat> seatStatusMap = screeningSeats.stream()
                .collect(Collectors.toMap(ScreeningSeat::getSeatId, s -> s, (a, b) -> a));

        BigDecimal basePrice = screening.getBaseTicketPrice();
        BigDecimal multiplier = screening.getSurgeMultiplier() != null
                ? screening.getSurgeMultiplier() : BigDecimal.ONE;

        return hallSeats.stream().map(hs -> {
            SeatStatusVO vo = new SeatStatusVO();
            vo.setSeatId(hs.getId());
            vo.setSeatLabel(hs.getSeatLabel());
            vo.setRowIndex(hs.getRowIndex());
            vo.setColIndex(hs.getColIndex());
            vo.setSeatKind(hs.getSeatKind());

            ScreeningSeat ss = seatStatusMap.get(hs.getId());
            if (ss != null) {
                vo.setSeatStatus(ss.getSeatStatus());
                vo.setPrice(ss.getSoldPrice());
            } else {
                vo.setSeatStatus(0);
                BigDecimal seatPrice = hs.getBasePrice() != null
                        ? hs.getBasePrice().multiply(multiplier)
                        : basePrice.multiply(multiplier);
                vo.setPrice(seatPrice);
            }
            return vo;
        }).collect(Collectors.toList());
    }

    @Transactional
    public Screening createScreening(ScreeningSaveDTO dto) {
        Hall hall = hallMapper.selectById(dto.getHallId());
        if (hall == null) {
            throw BusinessException.badRequest("Hall not found: " + dto.getHallId());
        }

        Screening screening = new Screening();
        screening.setMovieId(dto.getMovieId());
        screening.setHallId(dto.getHallId());
        screening.setShowDate(dto.getShowDate());
        screening.setStartTime(dto.getStartTime());
        screening.setEndTime(dto.getEndTime());
        screening.setBaseTicketPrice(dto.getBaseTicketPrice());
        screening.setSurgeMultiplier(dto.getSurgeMultiplier() != null
                ? dto.getSurgeMultiplier() : BigDecimal.ONE);
        screening.setLanguageVersion(dto.getLanguageVersion());
        screening.setSubtitleType(dto.getSubtitleType());
        screening.setIsPresale(dto.getIsPresale() != null ? dto.getIsPresale() : 0);
        screening.setAvailableSeats(hall.getTotalSeats());
        screening.setStatus(1);

        screeningMapper.insert(screening);

        initializeScreeningSeats(screening.getId(), dto.getHallId(), screening.getBaseTicketPrice(),
                screening.getSurgeMultiplier());

        log.info("Screening created: id={}, movieId={}, hallId={}", screening.getId(), dto.getMovieId(), dto.getHallId());
        return screening;
    }

    @Transactional
    public List<Screening> batchCreateScreenings(ScreeningBatchDTO dto) {
        Hall hall = hallMapper.selectById(dto.getHallId());
        if (hall == null) {
            throw BusinessException.badRequest("Hall not found: " + dto.getHallId());
        }

        List<Screening> result = new ArrayList<>();

        for (ScreeningBatchDTO.TimeSlot slot : dto.getTimeSlots()) {
            Screening screening = new Screening();
            screening.setMovieId(dto.getMovieId());
            screening.setHallId(dto.getHallId());
            screening.setShowDate(slot.getShowDate());
            screening.setStartTime(slot.getStartTime());
            screening.setEndTime(slot.getEndTime());
            screening.setBaseTicketPrice(dto.getBaseTicketPrice());
            screening.setSurgeMultiplier(dto.getSurgeMultiplier() != null
                    ? dto.getSurgeMultiplier() : BigDecimal.ONE);
            screening.setLanguageVersion(dto.getLanguageVersion());
            screening.setSubtitleType(dto.getSubtitleType());
            screening.setIsPresale(0);
            screening.setAvailableSeats(hall.getTotalSeats());
            screening.setStatus(1);

            screeningMapper.insert(screening);

            initializeScreeningSeats(screening.getId(), dto.getHallId(), dto.getBaseTicketPrice(),
                    dto.getSurgeMultiplier());

            result.add(screening);
        }

        log.info("Batch screenings created: count={}, movieId={}, hallId={}", result.size(), dto.getMovieId(), dto.getHallId());
        return result;
    }

    private void initializeScreeningSeats(Long screeningId, Long hallId, BigDecimal basePrice, BigDecimal multiplier) {
        List<HallSeat> hallSeats = hallSeatMapper.selectList(
                new LambdaQueryWrapper<HallSeat>()
                        .eq(HallSeat::getHallId, hallId)
                        .eq(HallSeat::getStatus, 1));

        BigDecimal mult = multiplier != null ? multiplier : BigDecimal.ONE;

        for (HallSeat hs : hallSeats) {
            ScreeningSeat ss = new ScreeningSeat();
            ss.setScreeningId(screeningId);
            ss.setSeatId(hs.getId());
            ss.setSeatStatus(0);
            BigDecimal seatPrice = hs.getBasePrice() != null
                    ? hs.getBasePrice().multiply(mult)
                    : basePrice.multiply(mult);
            ss.setSoldPrice(seatPrice);
            screeningSeatMapper.insert(ss);
        }
    }

    public IPage<Hall> queryHalls(Integer pageNum, Integer pageSize, Long cinemaId) {
        Page<Hall> page = Page.of(pageNum != null ? pageNum : 1, pageSize != null ? pageSize : 20);
        LambdaQueryWrapper<Hall> wrapper = new LambdaQueryWrapper<>();

        if (cinemaId != null) {
            wrapper.eq(Hall::getCinemaId, cinemaId);
        }

        wrapper.orderByAsc(Hall::getName);
        return hallMapper.selectPage(page, wrapper);
    }

    public Hall getHallDetail(Long hallId) {
        Hall hall = hallMapper.selectById(hallId);
        if (hall == null) {
            throw BusinessException.notFound("Hall not found: " + hallId);
        }
        return hall;
    }

    @Transactional
    public Hall createHall(Long cinemaId, String name, Integer hallType,
                           Integer rowCount, Integer colCount, Integer supports3d) {
        Hall hall = new Hall();
        hall.setCinemaId(cinemaId);
        hall.setName(name);
        hall.setHallType(hallType != null ? hallType : 0);
        hall.setRowCount(rowCount != null ? rowCount : 0);
        hall.setColCount(colCount != null ? colCount : 0);
        hall.setSupports3d(supports3d != null ? supports3d : 0);
        hall.setSupportsHfr(0);
        hall.setTotalSeats(rowCount != null && colCount != null ? rowCount * colCount : 0);
        hall.setStatus(1);

        hallMapper.insert(hall);
        log.info("Hall created: id={}, name={}, cinemaId={}", hall.getId(), hall.getName(), cinemaId);
        return hall;
    }

    @Transactional
    public void deleteHall(Long hallId) {
        Hall hall = hallMapper.selectById(hallId);
        if (hall == null) {
            throw BusinessException.notFound("Hall not found: " + hallId);
        }
        hallMapper.deleteById(hallId);
        log.info("Hall deleted: id={}", hallId);
    }
}
