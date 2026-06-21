<template>
  <div class="order-confirm-page">
    <div v-if="loading" class="loading-container">
      <el-skeleton animated :rows="6" />
    </div>

    <template v-else-if="order">
      <div class="confirm-container">
        <!-- Header -->
        <div class="confirm-header">
          <el-icon :size="48" color="#67c23a"><CircleCheckFilled /></el-icon>
          <h2>订单已生成，请确认支付</h2>
          <p class="order-no">订单号：{{ order.orderNo }}</p>
        </div>

        <div class="confirm-body">
          <!-- Movie & screening info -->
          <div class="info-card">
            <div class="info-card-header">
              <h3><el-icon><Film /></el-icon> 影片信息</h3>
            </div>
            <div class="info-content">
              <div class="info-row">
                <div class="movie-basic">
                  <el-image
                    :src="order.moviePoster"
                    fit="cover"
                    class="confirm-poster"
                  >
                    <template #error>
                      <div class="poster-placeholder">
                        <el-icon :size="40"><PictureFilled /></el-icon>
                      </div>
                    </template>
                  </el-image>
                  <div class="movie-text">
                    <h4 class="movie-name">{{ order.movieTitle }}</h4>
                    <p class="movie-meta">{{ order.hallName }} | {{ order.cinemaName }}</p>
                  </div>
                </div>
              </div>

              <el-divider margin="16px 0" />

              <el-row :gutter="20">
                <el-col :span="12">
                  <div class="info-item">
                    <span class="label">影院</span>
                    <span class="value">{{ order.cinemaName }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-item">
                    <span class="label">影厅</span>
                    <span class="value">{{ order.hallName }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-item">
                    <span class="label">场次时间</span>
                    <span class="value highlight">{{ formatDateTime(order.startTime) }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-item">
                    <span class="label">预计散场</span>
                    <span class="value">{{ formatDateTime(order.endTime) }}</span>
                  </div>
                </el-col>
              </el-row>
            </div>
          </div>

          <!-- Seat info -->
          <div class="info-card">
            <div class="info-card-header">
              <h3><el-icon><Select /></el-icon> 座位信息</h3>
            </div>
            <div class="info-content">
              <div class="selected-seats-display">
                <el-tag
                  v-for="seat in order.seats"
                  :key="seat.seatId"
                  size="large"
                  effect="plain"
                >
                  {{ seat.rowLabel }}排{{ seat.colLabel }}座
                  <span class="seat-type-badge">{{ seatTypeLabel[seat.seatType] || '普通座' }}</span>
                </el-tag>
              </div>
            </div>
          </div>

          <!-- Price breakdown -->
          <div class="info-card">
            <div class="info-card-header">
              <h3><el-icon><Money /></el-icon> 费用明细</h3>
            </div>
            <div class="info-content">
              <div v-for="seat in order.seats" :key="seat.seatId" class="price-row">
                <span>{{ seat.rowLabel }}排{{ seat.colLabel }}座 ({{ seatTypeLabel[seat.seatType] || '普通座' }})</span>
                <span>¥{{ seat.price }}</span>
              </div>
              <el-divider margin="12px 0" />
              <div class="price-row">
                <span>票价合计</span>
                <span class="price-bold">¥{{ order.totalPrice }}</span>
              </div>
              <div v-if="order.vipDiscount && order.vipDiscount > 0" class="price-row discount">
                <span>
                  <el-tag type="warning" size="small" effect="plain">VIP</el-tag>
                  VIP折扣 ({{ ((1 - order.vipDiscount) * 100).toFixed(0) }}% off)
                </span>
                <span>-¥{{ (order.totalPrice * (1 - order.vipDiscount)).toFixed(2) }}</span>
              </div>
              <div v-if="order.couponDiscount && order.couponDiscount > 0" class="price-row discount">
                <span>
                  <el-tag type="success" size="small" effect="plain">优惠券</el-tag>
                  优惠券减免
                </span>
                <span>-¥{{ order.couponDiscount.toFixed(2) }}</span>
              </div>
              <div v-if="order.discount && order.discount > 0" class="price-row discount">
                <span>其他优惠</span>
                <span>-¥{{ order.discount.toFixed(2) }}</span>
              </div>
              <el-divider margin="12px 0" />
              <div class="price-row total-row">
                <span>实付金额</span>
                <span class="final-price">¥{{ order.payAmount.toFixed(2) }}</span>
              </div>
            </div>
          </div>

          <!-- Coupon selector on confirm page -->
          <div class="info-card" v-if="availableCoupons.length > 0 && !order.couponId">
            <div class="info-card-header">
              <h3><el-icon><Discount /></el-icon> 可用优惠券</h3>
            </div>
            <div class="info-content">
              <el-select
                v-model="selectedCouponId"
                placeholder="选择要使用的优惠券"
                clearable
                style="width: 100%"
              >
                <el-option
                  v-for="c in availableCoupons"
                  :key="c.id"
                  :label="`${c.name} - ¥${c.value}`"
                  :value="c.id"
                />
              </el-select>
            </div>
          </div>

          <!-- VIP info -->
          <div class="info-card" v-if="userStore.isVip">
            <div class="info-card-header">
              <h3><el-icon><Medal /></el-icon> VIP权益</h3>
            </div>
            <div class="info-content">
              <div class="vip-info-row">
                <el-tag type="warning" size="large">VIP {{ userStore.vipLevel }}</el-tag>
                <span>专享 {{ ((userStore.vipDiscount) * 10).toFixed(1) }} 折优惠</span>
              </div>
            </div>
          </div>

          <!-- Pay button -->
          <div class="pay-section">
            <div class="pay-total">
              <span>应付：</span>
              <span class="pay-amount">¥{{ order.payAmount.toFixed(2) }}</span>
            </div>
            <el-button
              type="primary"
              size="large"
              class="pay-btn"
              :loading="paying"
              @click="handlePay"
            >
              <el-icon><CreditCard /></el-icon>
              立即支付
            </el-button>
          </div>
        </div>
      </div>
    </template>

    <el-empty v-else description="订单未找到" :image-size="160" />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  CircleCheckFilled,
  Film,
  Select,
  Money,
  Discount,
  Medal,
  CreditCard,
  PictureFilled
} from '@element-plus/icons-vue'
import { orderApi, type Order, type Coupon } from '@/api/order'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const orderId = computed(() => route.query.orderId as string || route.query.orderNo as string)

// ---- State ----
const loading = ref(true)
const order = ref<Order | null>(null)
const paying = ref(false)
const availableCoupons = ref<Coupon[]>([])
const selectedCouponId = ref<number | null>(null)

const seatTypeLabel: Record<number, string> = {
  0: '普通座',
  1: '情侣座',
  2: 'VIP座',
  3: '无障碍座',
  4: '躺椅座'
}

// Countdown - 15 minutes for payment
const countdownSeconds = ref(900)
let countdownTimer: ReturnType<typeof setInterval> | null = null

// ---- Methods ----
function formatDateTime(dateStr: string): string {
  if (!dateStr) return ''
  try {
    const d = new Date(dateStr)
    return d.toLocaleString('zh-CN', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch {
    return dateStr
  }
}

function stopCountdown() {
  if (countdownTimer) {
    clearInterval(countdownTimer)
    countdownTimer = null
  }
}

async function loadOrder() {
  loading.value = true
  try {
    order.value = await orderApi.getOrderDetail(orderId.value)
    // Start countdown for pending orders
    if (order.value.status === 0) {
      startPaymentCountdown()
    }
  } catch (err: any) {
    ElMessage.error(err?.message || '加载订单失败')
    router.push('/user/orders')
  } finally {
    loading.value = false
  }
}

async function loadCoupons() {
  if (!userStore.isLoggedIn) return
  try {
    availableCoupons.value = await orderApi.getCoupons({
      amount: order.value?.totalPrice || 0
    })
  } catch {
    availableCoupons.value = []
  }
}

function startPaymentCountdown() {
  stopCountdown()
  countdownSeconds.value = 900
  countdownTimer = setInterval(() => {
    countdownSeconds.value--
    if (countdownSeconds.value <= 0) {
      stopCountdown()
      ElMessage.warning('订单支付已超时，请重新下单')
      router.replace('/')
    }
  }, 1000)
}

async function handlePay() {
  if (!order.value) return

  paying.value = true
  try {
    const result = await orderApi.payOrder(orderId.value)
    stopCountdown()
    ElMessage.success('支付成功！')
    // Redirect to order detail page
    router.replace(`/user/orders/${order.value.id}`)
  } catch (err: any) {
    ElMessage.error(err?.message || '支付失败，请重试')
  } finally {
    paying.value = false
  }
}

onMounted(() => {
  loadOrder().then(() => loadCoupons())
})

onUnmounted(() => {
  stopCountdown()
})
</script>

<style lang="scss" scoped>
.order-confirm-page {
  margin: -20px;
  min-height: calc(100vh - 120px);
  background: #f5f7fa;
  padding-bottom: 48px;
}

.loading-container {
  max-width: 720px;
  margin: 0 auto;
  padding: 40px 20px;
}

.confirm-container {
  max-width: 720px;
  margin: 0 auto;
  padding: 0 20px;
}

// Header
.confirm-header {
  text-align: center;
  padding: 36px 0 28px;

  h2 {
    font-size: 22px;
    font-weight: 600;
    color: #303133;
    margin: 12px 0 8px;
  }

  .order-no {
    font-size: 14px;
    color: #909399;
    margin: 0;
  }
}

.confirm-body {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

// Info card
.info-card {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

  .info-card-header {
    background: #fafafa;
    padding: 14px 20px;
    border-bottom: 1px solid #ebeef5;

    h3 {
      margin: 0;
      font-size: 15px;
      font-weight: 600;
      color: #303133;
      display: flex;
      align-items: center;
      gap: 8px;
    }
  }

  .info-content {
    padding: 20px;
  }
}

// Movie info
.movie-basic {
  display: flex;
  gap: 16px;
  align-items: center;

  .confirm-poster {
    width: 72px;
    height: 96px;
    border-radius: 8px;
    flex-shrink: 0;
  }

  .poster-placeholder {
    width: 72px;
    height: 96px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f0f2f5;
    border-radius: 8px;
    color: #c0c4cc;
  }

  .movie-text {
    .movie-name {
      font-size: 18px;
      font-weight: 600;
      color: #303133;
      margin: 0 0 6px;
    }

    .movie-meta {
      font-size: 13px;
      color: #909399;
      margin: 0;
    }
  }
}

.info-item {
  margin-bottom: 12px;

  .label {
    display: block;
    font-size: 12px;
    color: #909399;
    margin-bottom: 2px;
  }

  .value {
    font-size: 14px;
    color: #303133;

    &.highlight {
      color: #409eff;
      font-weight: 600;
    }
  }
}

// Seats display
.selected-seats-display {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;

  .seat-type-badge {
    font-size: 11px;
    color: #909399;
    margin-left: 4px;
  }
}

// Price rows
.price-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 6px 0;
  font-size: 14px;
  color: #606266;

  .price-bold {
    font-weight: 600;
    color: #303133;
  }

  &.discount {
    color: #67c23a;
    font-size: 13px;
  }

  &.total-row {
    font-size: 16px;
    font-weight: 600;
    color: #303133;
    padding: 8px 0;

    .final-price {
      font-size: 24px;
      font-weight: 700;
      color: #f56c6c;
    }
  }
}

// VIP info
.vip-info-row {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 14px;
  color: #606266;
}

// Pay section
.pay-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #fff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

  @media (max-width: 500px) {
    flex-direction: column;
    gap: 16px;
  }

  .pay-total {
    font-size: 16px;
    color: #303133;

    .pay-amount {
      font-size: 32px;
      font-weight: 700;
      color: #f56c6c;
    }
  }

  .pay-btn {
    height: 48px;
    min-width: 160px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 8px;
  }
}
</style>
