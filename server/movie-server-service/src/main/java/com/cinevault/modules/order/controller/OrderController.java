package com.cinevault.modules.order.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import com.cinevault.common.security.SecurityUtils;
import com.cinevault.modules.order.dto.CreateOrderDTO;
import com.cinevault.modules.order.dto.OrderDetailVO;
import com.cinevault.modules.order.entity.Order;
import com.cinevault.modules.order.service.OrderService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
public class OrderController {

    private final OrderService orderService;

    // ==================== Booking Endpoints ====================

    @PostMapping("/booking/create-order")
    public ApiResponse<Order> createOrder(@Valid @RequestBody CreateOrderDTO dto) {
        Long userId = SecurityUtils.getCurrentUserId();
        Order order = orderService.createOrder(userId, dto);
        return ApiResponse.ok("Order created successfully", order);
    }

    @PostMapping("/booking/pay/{orderId}")
    public ApiResponse<Order> payOrder(@PathVariable Long orderId) {
        Long userId = SecurityUtils.getCurrentUserId();
        Order order = orderService.payOrder(userId, orderId);
        return ApiResponse.ok("Payment successful", order);
    }

    @PostMapping("/booking/cancel/{orderId}")
    public ApiResponse<Order> cancelOrder(@PathVariable Long orderId) {
        Long userId = SecurityUtils.getCurrentUserId();
        Order order = orderService.cancelOrder(userId, orderId);
        return ApiResponse.ok("Order cancelled successfully", order);
    }

    // ==================== User Endpoints ====================

    @GetMapping("/user/orders")
    public ApiResponse<PageResponse<Order>> getUserOrders(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer size) {
        Long userId = SecurityUtils.getCurrentUserId();
        IPage<Order> result = orderService.getUserOrders(userId, page, size);
        PageResponse<Order> pageResponse = PageResponse.of(
                result.getCurrent(), result.getSize(), result.getTotal(), result.getRecords());
        return ApiResponse.ok(pageResponse);
    }

    @GetMapping("/user/orders/{id}")
    public ApiResponse<OrderDetailVO> getOrderDetail(@PathVariable Long id) {
        Long userId = SecurityUtils.getCurrentUserId();
        OrderDetailVO detail = orderService.getOrderDetail(userId, id);
        return ApiResponse.ok(detail);
    }
}
