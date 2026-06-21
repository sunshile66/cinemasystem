import request from './request'

export interface UserProfile {
  id: number
  username: string
  nickname: string
  email: string
  phone: string
  avatar: string
  role: string
  isVip: boolean
  vipLevel: number
  vipDiscount: number
  balance: number
  points: number
  createdAt: string
}

export interface UpdateProfileParams {
  nickname?: string
  email?: string
  phone?: string
  avatar?: string
}

export interface Coupon {
  id: number
  name: string
  type: 'FULL_REDUCTION' | 'DISCOUNT' // 满减 / 折扣
  typeLabel?: string
  value: number // 满减金额 或 折扣百分比
  minAmount: number // 最低消费金额
  discount?: number // 折扣券的折扣（如 0.85 表示 8.5 折）
  startTime: string
  endTime: string
  status: number // 0-可用 1-已用 2-已过期
  description?: string
}

export interface CouponQuery {
  page?: number
  pageSize?: number
  status?: number
}

export interface VipInfo {
  isVip: boolean
  level: number
  levelName: string
  discount: number
  points: number
  totalSpent: number
  expireTime?: string
  benefits: string[]
}

export interface VipTier {
  level: number
  name: string
  icon: string
  discount: number
  pointsMultiplier: number
  monthlyCoupons: number
  birthdayBonus: number
  upgradeCondition: string
  minSpent?: number
  color: string
  benefits: string[]
}

export interface MessageItem {
  id: number
  title: string
  content: string
  type: 'SYSTEM' | 'ORDER' | 'PROMOTION' | 'VIP'
  isRead: boolean
  createdAt: string
}

export interface MessageQuery {
  page?: number
  pageSize?: number
  type?: string
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export const userApi = {
  /**
   * Get current user profile
   */
  getUserProfile(): Promise<UserProfile> {
    return request.get('/user/profile')
  },

  /**
   * Update user profile
   */
  updateUserProfile(data: UpdateProfileParams): Promise<UserProfile> {
    return request.put('/user/profile', data)
  },

  /**
   * Get user coupons
   */
  getMyCoupons(params: CouponQuery = {}): Promise<PaginatedResult<Coupon>> {
    return request.get('/user/coupons', { params })
  },

  /**
   * Get VIP info for current user
   */
  getVipInfo(): Promise<VipInfo> {
    return request.get('/user/vip')
  },

  /**
   * Get public VIP tiers
   */
  getVipTiers(): Promise<VipTier[]> {
    return request.get('/public/vip-tiers')
  },

  /**
   * Get user messages / notifications
   */
  getMessages(params: MessageQuery = {}): Promise<PaginatedResult<MessageItem>> {
    return request.get('/user/messages', { params })
  },

  /**
   * Mark a single message as read
   */
  markMessageRead(id: number): Promise<void> {
    return request.put(`/user/messages/${id}/read`)
  },

  /**
   * Mark all messages as read
   */
  markAllMessagesRead(): Promise<void> {
    return request.put('/user/messages/read-all')
  }
}
