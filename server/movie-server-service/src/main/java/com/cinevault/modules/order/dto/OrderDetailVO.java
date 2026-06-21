package com.cinevault.modules.order.dto;

import com.cinevault.modules.order.entity.Order;
import com.cinevault.modules.order.entity.OrderItem;
import lombok.Data;

import java.util.List;

@Data
public class OrderDetailVO {

    private Order order;
    private List<OrderItem> items;
}
