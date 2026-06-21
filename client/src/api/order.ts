import request from './request'

export interface OrderItem {
  seatId: number
  rowLabel: string
  colLabel: string
  seatType: number
  price: number
}

export interface CreateOrderData {
  screeningId: number
  seatIds: number[]
  couponId?: number
}

export interface Order {
  id: number
  orderNo: string
  screeningId: number
  movieTitle: string
  moviePoster: string
  cinemaName: string
  hallName: string
  startTime: string
  endTime: string
  seats: OrderItem[]
  totalPrice: number
  discount: number
  payAmount: number
  couponId?: number
  couponDiscount?: number
  vipDiscount?: number
  status: number // 0-pending, 1-paid, 2-used, 3-completed, 4-cancelled, 5-expired, 6-refunded
  statusLabel: string
  qrCode?: string
  createdAt: string
  paidAt?: string
}

export interface OrderQuery {
  page?: number
  pageSize?: number
  status?: number
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export interface Coupon {
  id: number
  name: string
  type: 'DISCOUNT' | 'CASH'
  value: number
  minAmount: number
  startDate: string
  endDate: string
  status: 'AVAILABLE' | 'USED' | 'EXPIRED'
}

export const orderApi = {
  /**
   * Create order (requires auth)
   */
  createOrder(data: CreateOrderData): Promise<Order> {
    return request.post('/booking/create-order', data)
  },

  /**
   * Pay for order (requires auth)
   */
  payOrder(orderId: number | string): Promise<{ payUrl?: string; success: boolean }> {
    return request.post(`/booking/pay/${orderId}`)
  },

  /**
   * Cancel order (requires auth)
   */
  cancelOrder(orderId: number | string): Promise<void> {
    return request.post(`/booking/cancel/${orderId}`)
  },

  /**
   * Get user orders (requires auth)
   */
  getOrders(params: OrderQuery = {}): Promise<PaginatedResult<Order>> {
    return request.get('/user/orders', { params })
  },

  /**
   * Get order detail (requires auth)
   */
  getOrderDetail(id: number | string): Promise<Order> {
    return request.get(`/user/orders/${id}`)
  },

  /**
   * Get available coupons (requires auth)
   */
  getCoupons(params?: { amount?: number }): Promise<Coupon[]> {
    return request.get('/user/coupons', { params })
  },

  /**
   * Request refund (requires auth)
   */
  refundOrder(orderId: number | string): Promise<void> {
    return request.post(`/booking/refund/${orderId}`)
  }
}
