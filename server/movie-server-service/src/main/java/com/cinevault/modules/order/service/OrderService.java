package com.cinevault.modules.order.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.order.dto.CreateOrderDTO;
import com.cinevault.modules.order.dto.OrderDetailVO;
import com.cinevault.modules.order.entity.Order;
import com.cinevault.modules.order.entity.OrderItem;
import com.cinevault.modules.order.mapper.OrderItemMapper;
import com.cinevault.modules.order.mapper.OrderMapper;
import com.cinevault.modules.screening.entity.Screening;
import com.cinevault.modules.screening.entity.ScreeningSeat;
import com.cinevault.modules.screening.mapper.ScreeningMapper;
import com.cinevault.modules.screening.mapper.ScreeningSeatMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class OrderService {

    private final OrderMapper orderMapper;
    private final OrderItemMapper orderItemMapper;
    private final ScreeningMapper screeningMapper;
    private final ScreeningSeatMapper screeningSeatMapper;

    @Transactional
    public Order createOrder(Long userId, CreateOrderDTO dto) {
        Screening screening = screeningMapper.selectById(dto.getScreeningId());
        if (screening == null) {
            throw BusinessException.notFound("Screening not found: " + dto.getScreeningId());
        }

        if (screening.getStatus() != 1) {
            throw BusinessException.badRequest("Screening is not available");
        }

        List<ScreeningSeat> seats = screeningSeatMapper.selectList(
                new LambdaQueryWrapper<ScreeningSeat>()
                        .eq(ScreeningSeat::getScreeningId, dto.getScreeningId())
                        .in(ScreeningSeat::getSeatId, dto.getSeatIds()));

        if (seats.size() != dto.getSeatIds().size()) {
            throw BusinessException.badRequest("Some seats do not exist for this screening");
        }

        for (ScreeningSeat seat : seats) {
            if (seat.getSeatStatus() != 0) {
                throw BusinessException.badRequest("Seat " + seat.getSeatId() + " is not available");
            }
        }

        BigDecimal subtotal = seats.stream()
                .map(ScreeningSeat::getSoldPrice)
                .filter(p -> p != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        String orderNo = "MV" + System.currentTimeMillis() + userId;

        Order order = new Order();
        order.setOrderNo(orderNo);
        order.setUserId(userId);
        order.setScreeningId(dto.getScreeningId());
        order.setMovieId(dto.getMovieId());
        order.setTicketCount(dto.getSeatIds().size());
        order.setSubtotal(subtotal);
        order.setDiscountAmount(BigDecimal.ZERO);
        order.setTotalPaid(subtotal);
        order.setOrderStatus(0);
        order.setPlacedAt(LocalDateTime.now());

        orderMapper.insert(order);

        for (ScreeningSeat seat : seats) {
            OrderItem item = new OrderItem();
            item.setOrderId(order.getId());
            item.setUserId(userId);
            item.setMovieId(dto.getMovieId());
            item.setSeatId(seat.getSeatId());
            item.setTicketPrice(seat.getSoldPrice());
            item.setQrCode(UUID.randomUUID().toString().replace("-", "").substring(0, 16));
            orderItemMapper.insert(item);

            seat.setSeatStatus(1);
            seat.setOrderItemId(item.getId());
            seat.setLockExpiresAt(LocalDateTime.now().plusMinutes(15));
            screeningSeatMapper.updateById(seat);
        }

        screening.setAvailableSeats(screening.getAvailableSeats() - dto.getSeatIds().size());
        if (screening.getAvailableSeats() <= 0) {
            screening.setStatus(3);
        }
        screeningMapper.updateById(screening);

        log.info("Order created: id={}, orderNo={}, userId={}, tickets={}",
                order.getId(), orderNo, userId, dto.getSeatIds().size());
        return order;
    }

    @Transactional
    public Order payOrder(Long userId, Long orderId) {
        Order order = orderMapper.selectById(orderId);
        if (order == null) {
            throw BusinessException.notFound("Order not found: " + orderId);
        }
        if (!order.getUserId().equals(userId)) {
            throw BusinessException.forbidden("Access denied: not your order");
        }
        if (order.getOrderStatus() != 0) {
            throw BusinessException.badRequest("Order cannot be paid, current status: " + order.getOrderStatus());
        }

        order.setOrderStatus(1);
        order.setPaidAt(LocalDateTime.now());
        order.setPayChannel(1);
        order.setPayTransactionId("SIM" + System.currentTimeMillis());

        orderMapper.updateById(order);

        List<OrderItem> items = orderItemMapper.selectList(
                new LambdaQueryWrapper<OrderItem>()
                        .eq(OrderItem::getOrderId, orderId));

        List<Long> seatIds = items.stream().map(OrderItem::getSeatId).toList();
        if (!seatIds.isEmpty()) {
            List<ScreeningSeat> seats = screeningSeatMapper.selectList(
                    new LambdaQueryWrapper<ScreeningSeat>()
                            .eq(ScreeningSeat::getScreeningId, order.getScreeningId())
                            .in(ScreeningSeat::getSeatId, seatIds));
            for (ScreeningSeat seat : seats) {
                seat.setSeatStatus(2);
                screeningSeatMapper.updateById(seat);
            }
        }

        log.info("Order paid: id={}, orderNo={}, amount={}", orderId, order.getOrderNo(), order.getTotalPaid());
        return order;
    }

    @Transactional
    public Order cancelOrder(Long userId, Long orderId) {
        Order order = orderMapper.selectById(orderId);
        if (order == null) {
            throw BusinessException.notFound("Order not found: " + orderId);
        }
        if (!order.getUserId().equals(userId)) {
            throw BusinessException.forbidden("Access denied: not your order");
        }
        if (order.getOrderStatus() == 4 || order.getOrderStatus() == 6) {
            throw BusinessException.badRequest("Order is already cancelled or refunded");
        }

        order.setOrderStatus(4);
        orderMapper.updateById(order);

        List<OrderItem> items = orderItemMapper.selectList(
                new LambdaQueryWrapper<OrderItem>()
                        .eq(OrderItem::getOrderId, orderId));

        List<Long> seatIds = items.stream().map(OrderItem::getSeatId).toList();
        if (!seatIds.isEmpty()) {
            List<ScreeningSeat> seats = screeningSeatMapper.selectList(
                    new LambdaQueryWrapper<ScreeningSeat>()
                            .eq(ScreeningSeat::getScreeningId, order.getScreeningId())
                            .in(ScreeningSeat::getSeatId, seatIds));
            for (ScreeningSeat seat : seats) {
                seat.setSeatStatus(0);
                seat.setOrderItemId(null);
                seat.setLockSessionId(null);
                seat.setLockExpiresAt(null);
                screeningSeatMapper.updateById(seat);
            }
        }

        Screening screening = screeningMapper.selectById(order.getScreeningId());
        if (screening != null) {
            screening.setAvailableSeats(screening.getAvailableSeats() + order.getTicketCount());
            if (screening.getStatus() == 3) {
                screening.setStatus(1);
            }
            screeningMapper.updateById(screening);
        }

        log.info("Order cancelled: id={}, orderNo={}", orderId, order.getOrderNo());
        return order;
    }

    public IPage<Order> getUserOrders(Long userId, Integer pageNum, Integer pageSize) {
        Page<Order> page = Page.of(pageNum != null ? pageNum : 1, pageSize != null ? pageSize : 20);
        LambdaQueryWrapper<Order> wrapper = new LambdaQueryWrapper<Order>()
                .eq(Order::getUserId, userId)
                .orderByDesc(Order::getCreatedAt);
        return orderMapper.selectPage(page, wrapper);
    }

    public OrderDetailVO getOrderDetail(Long userId, Long orderId) {
        Order order = orderMapper.selectById(orderId);
        if (order == null) {
            throw BusinessException.notFound("Order not found: " + orderId);
        }
        if (!order.getUserId().equals(userId)) {
            throw BusinessException.forbidden("Access denied: not your order");
        }

        List<OrderItem> items = orderItemMapper.selectList(
                new LambdaQueryWrapper<OrderItem>()
                        .eq(OrderItem::getOrderId, orderId));

        OrderDetailVO vo = new OrderDetailVO();
        vo.setOrder(order);
        vo.setItems(items);
        return vo;
    }
}
