<template>
  <div class="seat-select-page">
    <div v-if="loading" class="loading-container">
      <el-skeleton animated>
        <template #template>
          <div class="skeleton-seat">
            <el-skeleton-item variant="text" style="width: 50%" />
            <el-skeleton-item variant="rect" style="width: 100%; height: 400px" />
          </div>
        </template>
      </el-skeleton>
    </div>

    <template v-else-if="screening">
      <!-- Screening info bar -->
      <div class="screening-bar">
        <div class="bar-movie-info">
          <el-image
            :src="screening.moviePoster"
            fit="cover"
            class="bar-poster"
          >
            <template #error>
              <div class="bar-poster-placeholder">
                <el-icon :size="24"><PictureFilled /></el-icon>
              </div>
            </template>
          </el-image>
          <div class="bar-info">
            <h2 class="bar-movie-title">{{ screening.movieTitle || '未知电影' }}</h2>
            <p class="bar-detail">
              {{ screening.cinemaName }} | {{ screening.hallName }} |
              {{ formatDateTime(screening.startTime) }} |
              时长 {{ screening.movieDuration || 0 }}分钟
            </p>
          </div>
        </div>
      </div>

      <div class="seat-layout">
        <!-- Left: Seat map -->
        <div class="seat-map-panel">
          <!-- Screen -->
          <div class="screen-label">
            <div class="screen-curve"></div>
            <span>银幕中央</span>
          </div>

          <!-- Seat map SVG -->
          <div class="seat-map-wrapper" ref="seatMapRef">
            <svg
              :width="svgWidth"
              :height="svgHeight"
              :viewBox="`0 0 ${svgWidth} ${svgHeight}`"
              class="seat-svg"
            >
              <!-- Row labels -->
              <text
                v-for="row in rows"
                :key="'row-' + row"
                :x="labelWidth - 16"
                :y="rowStartY() + (row - 1) * (seatSize + gapY) + seatSize / 2 + 5"
                text-anchor="end"
                class="row-label-text"
              >
                {{ rowLabels[row] || row }}
              </text>

              <!-- Col labels -->
              <text
                v-for="col in cols"
                :key="'col-' + col"
                :x="colStartX() + (col - 1) * (seatSize + gapX) + seatSize / 2"
                :y="colLabelY"
                text-anchor="middle"
                class="col-label-text"
              >
                {{ col }}
              </text>

              <!-- Seats -->
              <g
                v-for="seat in flatSeats"
                :key="seat.id || `${seat.row}-${seat.col}`"
                :transform="`translate(${seatX(seat.col)}, ${seatY(seat.row)})`"
                class="seat-group"
                :class="{
                  'seat-available': seat.status === 0 && !isSelected(seat),
                  'seat-selected': isSelected(seat),
                  'seat-locked': seat.status === 1,
                  'seat-sold': seat.status === 2,
                }"
                @click="toggleSeat(seat)"
              >
                <rect
                  :x="2"
                  :y="2"
                  :width="seatSize - 4"
                  :height="seatSize - 4"
                  :rx="3"
                  :ry="3"
                  class="seat-rect"
                  :fill="getSeatColor(seat)"
                  :stroke="getSeatStroke(seat)"
                  stroke-width="1.5"
                />
                <text
                  :x="seatSize / 2"
                  :y="seatSize / 2 + 5"
                  text-anchor="middle"
                  class="seat-text"
                  fill="#fff"
                  font-size="10"
                  font-weight="500"
                >
                  {{ seat.colLabel || seat.col }}
                </text>
              </g>
            </svg>
          </div>

          <!-- Seat legend -->
          <div class="seat-legend">
            <div class="legend-item">
              <div class="legend-color" style="background: #67c23a"></div>
              <span>可选</span>
            </div>
            <div class="legend-item">
              <div class="legend-color seat-selected-color"></div>
              <span>已选</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #f56c6c"></div>
              <span>已锁定</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #c0c4cc"></div>
              <span>已售</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #e6a23c"></div>
              <span>VIP座位</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #f472b6"></div>
              <span>情侣座</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #409eff"></div>
              <span>无障碍</span>
            </div>
            <div class="legend-item">
              <div class="legend-color" style="background: #9b59b6"></div>
              <span>躺椅</span>
            </div>
          </div>
        </div>

        <!-- Right: Order summary -->
        <div class="order-summary-panel">
          <div class="summary-inner">
            <h3 class="summary-title">订单信息</h3>

            <!-- Countdown -->
            <div v-if="selectedSeats.length > 0" class="countdown-section">
              <div class="countdown-label">
                <el-icon><Clock /></el-icon>
                支付剩余时间
              </div>
              <div class="countdown-timer" :class="{ 'countdown-warning': countdownMinutes < 3 }">
                {{ pad(countdownMinutes) }}:{{ pad(countdownSeconds) }}
              </div>
            </div>

            <!-- Movie info -->
            <div class="summary-movie">
              <p class="summary-row"><span class="s-label">影片</span><span>{{ screening.movieTitle || '-' }}</span></p>
              <p class="summary-row"><span class="s-label">影院</span><span>{{ screening.cinemaName || '-' }}</span></p>
              <p class="summary-row"><span class="s-label">影厅</span><span>{{ screening.hallName || '-' }}</span></p>
              <p class="summary-row"><span class="s-label">场次</span><span>{{ formatDateTime(screening.startTime) }}</span></p>
            </div>

            <!-- Selected seats -->
            <div v-if="selectedSeats.length > 0" class="selected-seats">
              <h4 class="seats-title">
                <el-icon><Select /></el-icon>
                已选座位 ({{ selectedSeats.length }}/6)
              </h4>
              <div class="seat-tags">
                <el-tag
                  v-for="seat in selectedSeats"
                  :key="seat.id || `${seat.row}-${seat.col}`"
                  closable
                  size="default"
                  type="success"
                  @close="toggleSeat(seat)"
                >
                  {{ seat.rowLabel || seat.row }}排{{ seat.colLabel || seat.col }}座
                </el-tag>
              </div>
            </div>

            <!-- Seat type list -->
            <div v-if="selectedSeats.length > 0" class="seat-type-list">
              <div
                v-for="(group, idx) in seatTypeGroups"
                :key="idx"
                class="seat-type-item"
              >
                <span class="type-name">{{ group.label }}</span>
                <span class="type-count">{{ group.seats.length }}张</span>
                <span class="type-price">¥{{ group.unitPrice }} x {{ group.seats.length }}</span>
                <span class="type-subtotal">¥{{ group.subtotal }}</span>
              </div>
            </div>

            <el-divider />

            <!-- Price breakdown -->
            <div class="price-breakdown">
              <div class="pb-row">
                <span>票价总额</span>
                <span>¥{{ totalPrice }}</span>
              </div>
              <div v-if="vipDiscount > 0" class="pb-row discount-row">
                <span>VIP优惠 ({{ (vipDiscount * 100).toFixed(0) }}折)</span>
                <span>-¥{{ (totalPrice * (1 - vipDiscount)).toFixed(2) }}</span>
              </div>
              <div v-if="couponDiscount > 0 && selectedCoupon" class="pb-row discount-row">
                <span>优惠券 ({{ selectedCoupon.name }})</span>
                <span>-¥{{ couponDiscount.toFixed(2) }}</span>
              </div>
            </div>

            <el-divider />

            <!-- Total -->
            <div class="final-total">
              <span class="total-label">应付金额</span>
              <span class="total-price">¥{{ finalPrice.toFixed(2) }}</span>
            </div>

            <!-- Coupon selector -->
            <div v-if="availableCoupons.length > 0" class="coupon-section">
              <el-select
                v-model="selectedCouponId"
                placeholder="选择优惠券"
                clearable
                style="width: 100%"
                @change="handleCouponChange"
              >
                <el-option
                  v-for="c in availableCoupons"
                  :key="c.id"
                  :label="`${c.name} - ¥${c.value}满${c.minAmount}可用`"
                  :value="c.id"
                />
              </el-select>
            </div>

            <!-- Action button -->
            <el-button
              type="primary"
              size="large"
              class="confirm-btn"
              :disabled="selectedSeats.length === 0"
              :loading="submitting"
              @click="handleConfirm"
            >
              <el-icon><Checked /></el-icon>
              确认选座
            </el-button>

            <p class="select-hint" v-if="selectedSeats.length === 0">
              请点击左侧座位图中的可选座位进行选择（最多6个）
            </p>
            <p v-else class="select-hint">
              点击 <el-tag type="success" size="small">已选</el-tag> 标签上的关闭按钮可取消选择
            </p>
          </div>
        </div>
      </div>
    </template>

    <el-empty v-else description="场次信息未找到" :image-size="160" />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  PictureFilled,
  Clock,
  Select,
  Checked
} from '@element-plus/icons-vue'
import { screeningApi, type Screening, type Seat } from '@/api/screening'
import { orderApi, type Coupon } from '@/api/order'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const screeningId = computed(() => route.params.screeningId as string)

// ---- State ----
const loading = ref(true)
const screening = ref<Screening | null>(null)
const seats = ref<Seat[]>([])
const totalRows = ref(0)
const totalCols = ref(0)
const selectedSeatIds = ref<Set<number>>(new Set())
const submitting = ref(false)

// Countdown - 10 minutes
const countdownSeconds = ref(600)
let countdownTimer: ReturnType<typeof setInterval> | null = null

// Coupons
const availableCoupons = ref<Coupon[]>([])
const selectedCouponId = ref<number | null>(null)
const selectedCoupon = ref<Coupon | null>(null)

// SVG layout constants
const seatSize = 36
const gapX = 8
const gapY = 8
const labelWidth = 40
const labelHeight = 28
const paddingX = 16
const paddingY = 16

// Seat color config
const seatColorMap: Record<number, string> = {
  0: '#67c23a', // standard
  1: '#f472b6', // couple
  2: '#e6a23c', // VIP
  3: '#409eff', // accessible
  4: '#9b59b6'  // recliner
}

const seatTypeLabel: Record<number, string> = {
  0: '普通座',
  1: '情侣座',
  2: 'VIP座',
  3: '无障碍座',
  4: '躺椅座'
}

// ---- Computed ----
const rows = computed(() => {
  const r = new Set<number>()
  seats.value.forEach(s => r.add(s.row))
  return Array.from(r).sort((a, b) => a - b)
})

const cols = computed(() => {
  const c = new Set<number>()
  seats.value.forEach(s => c.add(s.col))
  return Array.from(c).sort((a, b) => a - b)
})

const rowLabels = computed(() => {
  const labels: Record<number, string> = {}
  seats.value.forEach(s => {
    if (!labels[s.row]) {
      labels[s.row] = s.rowLabel || String(s.row)
    }
  })
  return labels
})

const svgWidth = computed(() => {
  return paddingX * 2 + labelWidth + cols.value.length * (seatSize + gapX)
})

const svgHeight = computed(() => {
  return paddingY * 2 + labelHeight + rows.value.length * (seatSize + gapY)
})

function rowStartY(): number {
  return paddingY + labelHeight
}

function colStartX(): number {
  return paddingX + labelWidth
}

const colLabelY = computed(() => paddingY + labelHeight - 8)

function seatX(col: number): number {
  const colIndex = cols.value.indexOf(col)
  return colStartX() + colIndex * (seatSize + gapX)
}

function seatY(row: number): number {
  const rowIndex = rows.value.indexOf(row)
  return rowStartY() + rowIndex * (seatSize + gapY)
}

const flatSeats = computed(() => seats.value)

const selectedSeats = computed(() => {
  return seats.value.filter(s => selectedSeatIds.value.has(s.id))
})

const totalPrice = computed(() => {
  return selectedSeats.value.reduce((sum, s) => sum + s.price, 0)
})

const vipDiscount = computed(() => {
  if (userStore.isVip && userStore.vipDiscount > 0) {
    return userStore.vipDiscount
  }
  return 0
})

const couponDiscount = computed(() => {
  if (!selectedCoupon.value) return 0
  return selectedCoupon.value.value
})

const finalPrice = computed(() => {
  let price = totalPrice.value
  if (vipDiscount.value > 0) {
    price = price * vipDiscount.value
  }
  if (couponDiscount.value > 0) {
    price = Math.max(0, price - couponDiscount.value)
  }
  return price
})

const countdownMinutes = computed(() => Math.floor(countdownSeconds.value / 60))
const countdownDisplaySeconds = computed(() => countdownSeconds.value % 60)

interface SeatTypeGroup {
  label: string
  seats: Seat[]
  unitPrice: number
  subtotal: number
}

const seatTypeGroups = computed<SeatTypeGroup[]>(() => {
  const map = new Map<number, SeatTypeGroup>()
  for (const s of selectedSeats.value) {
    if (!map.has(s.type)) {
      map.set(s.type, {
        label: seatTypeLabel[s.type] || '未知',
        seats: [],
        unitPrice: s.price,
        subtotal: 0
      })
    }
    const group = map.get(s.type)!
    group.seats.push(s)
    group.subtotal = group.seats.length * group.unitPrice
  }
  return Array.from(map.values())
})

// ---- Methods ----
function getSeatColor(seat: Seat): string {
  if (isSelected(seat)) return '#409eff'
  if (seat.status === 1) return '#f56c6c'
  if (seat.status === 2) return '#c0c4cc'
  return seatColorMap[seat.type] || '#67c23a'
}

function getSeatStroke(seat: Seat): string {
  if (isSelected(seat)) return '#337ecc'
  if (seat.status === 1) return '#c03636'
  if (seat.status === 2) return '#a0a4ac'
  return '#d4d7de'
}

function isSelected(seat: Seat): boolean {
  return selectedSeatIds.value.has(seat.id)
}

function isClickable(seat: Seat): boolean {
  return seat.status === 0 || isSelected(seat)
}

function toggleSeat(seat: Seat) {
  if (seat.status === 1 || seat.status === 2) {
    // Locked or sold - cannot toggle
    if (!isSelected(seat)) return
  }

  if (isSelected(seat)) {
    selectedSeatIds.value.delete(seat.id)
    // Trigger reactivity
    selectedSeatIds.value = new Set(selectedSeatIds.value)
    // Reset countdown if no seats selected
    if (selectedSeatIds.value.size === 0) {
      resetCountdown()
    }
  } else {
    if (selectedSeatIds.value.size >= 6) {
      ElMessage.warning('最多选择6个座位')
      return
    }
    selectedSeatIds.value.add(seat.id)
    selectedSeatIds.value = new Set(selectedSeatIds.value)
    // Start countdown on first seat selection
    if (selectedSeatIds.value.size === 1) {
      startCountdown()
    }
  }
}

function pad(n: number): string {
  return n.toString().padStart(2, '0')
}

function formatDateTime(dateStr: string): string {
  if (!dateStr) return ''
  try {
    const d = new Date(dateStr)
    return d.toLocaleString('zh-CN', {
      month: '2-digit',
      day: '2-digit',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch {
    return dateStr
  }
}

function startCountdown() {
  stopCountdown()
  countdownSeconds.value = 600
  countdownTimer = setInterval(() => {
    countdownSeconds.value--
    if (countdownSeconds.value <= 0) {
      stopCountdown()
      ElMessage.warning('选座已超时，请重新选择')
      selectedSeatIds.value = new Set()
    }
  }, 1000)
}

function stopCountdown() {
  if (countdownTimer) {
    clearInterval(countdownTimer)
    countdownTimer = null
  }
}

function resetCountdown() {
  stopCountdown()
  countdownSeconds.value = 600
}

function handleCouponChange(id: number | string | null) {
  selectedCouponId.value = id as number | null
  selectedCoupon.value = availableCoupons.value.find(c => c.id === id) || null
}

async function loadData() {
  loading.value = true
  try {
    const res = await screeningApi.getScreeningSeats(screeningId.value)
    screening.value = res.screening
    seats.value = res.seats || []
    totalRows.value = res.rows || 0
    totalCols.value = res.cols || 0
  } catch (err: any) {
    ElMessage.error(err?.message || '加载座位信息失败')
    router.back()
  } finally {
    loading.value = false
  }
}

async function loadCoupons() {
  if (!userStore.isLoggedIn) return
  try {
    availableCoupons.value = await orderApi.getCoupons({ amount: totalPrice.value })
  } catch {
    availableCoupons.value = []
  }
}

async function handleConfirm() {
  if (selectedSeats.value.length === 0) {
    ElMessage.warning('请先选择座位')
    return
  }

  submitting.value = true
  try {
    const order = await orderApi.createOrder({
      screeningId: Number(screeningId.value),
      seatIds: selectedSeats.value.map(s => s.id),
      couponId: selectedCouponId.value || undefined
    })
    stopCountdown()
    ElMessage.success('下单成功，请确认支付')
    router.push({
      path: `/booking/${screeningId.value}/confirm`,
      query: {
        orderId: order.id,
        orderNo: order.orderNo
      }
    })
  } catch (err: any) {
    ElMessage.error(err?.message || '下单失败，请重试')
  } finally {
    submitting.value = false
  }
}

onMounted(() => {
  loadData()
  loadCoupons()
})

onUnmounted(() => {
  stopCountdown()
})
</script>

<style lang="scss" scoped>
.seat-select-page {
  margin: -20px;
  min-height: calc(100vh - 120px);
  background: #f5f7fa;
}

.loading-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;

  .skeleton-seat {
    display: flex;
    flex-direction: column;
    gap: 20px;
  }
}

// Screening info bar
.screening-bar {
  background: #fff;
  padding: 16px 24px;
  border-bottom: 1px solid #e4e7ed;

  .bar-movie-info {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    align-items: center;
    gap: 16px;

    .bar-poster {
      width: 60px;
      height: 80px;
      border-radius: 6px;
      flex-shrink: 0;
    }

    .bar-poster-placeholder {
      width: 60px;
      height: 80px;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #f0f2f5;
      border-radius: 6px;
      color: #c0c4cc;
    }

    .bar-info {
      .bar-movie-title {
        font-size: 20px;
        font-weight: 600;
        color: #303133;
        margin: 0 0 6px;
      }

      .bar-detail {
        font-size: 13px;
        color: #909399;
        margin: 0;
      }
    }
  }
}

// Layout
.seat-layout {
  max-width: 1200px;
  margin: 24px auto;
  padding: 0 20px 48px;
  display: flex;
  gap: 24px;

  @media (max-width: 900px) {
    flex-direction: column;
  }
}

// Seat map panel
.seat-map-panel {
  flex: 1;
  min-width: 0;
  background: #fff;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);
}

.screen-label {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-bottom: 32px;

  .screen-curve {
    width: 70%;
    max-width: 480px;
    height: 32px;
    background: linear-gradient(to bottom, #e8eaed, transparent);
    border-top-left-radius: 100%;
    border-top-right-radius: 100%;
  }

  span {
    font-size: 13px;
    color: #c0c4cc;
    letter-spacing: 4px;
    margin-top: 4px;
  }
}

.seat-map-wrapper {
  overflow-x: auto;
  overflow-y: auto;
  max-height: 520px;
  display: flex;
  justify-content: center;

  &::-webkit-scrollbar {
    height: 6px;
    width: 6px;
  }
  &::-webkit-scrollbar-thumb {
    background: #dcdfe6;
    border-radius: 3px;
  }
}

.seat-svg {
  flex-shrink: 0;
}

.row-label-text,
.col-label-text {
  fill: #909399;
  font-size: 12px;
}

.seat-group {
  cursor: pointer;
  transition: opacity 0.2s;

  &.seat-sold {
    cursor: not-allowed;
  }
  &.seat-locked {
    cursor: not-allowed;
  }
  &.seat-selected .seat-rect {
    filter: drop-shadow(0 2px 4px rgba(64, 158, 255, 0.4));
  }
}

.seat-legend {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  justify-content: center;
  margin-top: 24px;
  padding-top: 20px;
  border-top: 1px solid #ebeef5;

  .legend-item {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 12px;
    color: #909399;

    .legend-color {
      width: 18px;
      height: 18px;
      border-radius: 3px;
      border: 1px solid #dcdfe6;
    }

    .seat-selected-color {
      background: #409eff;
      border-color: #337ecc;
    }
  }
}

// Order summary panel
.order-summary-panel {
  width: 340px;
  flex-shrink: 0;

  @media (max-width: 900px) {
    width: 100%;
  }

  .summary-inner {
    background: #fff;
    border-radius: 12px;
    padding: 24px;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);
    position: sticky;
    top: 80px;
  }

  .summary-title {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
    margin: 0 0 20px;
  }
}

.countdown-section {
  background: #ecf5ff;
  border-radius: 8px;
  padding: 12px 16px;
  text-align: center;
  margin-bottom: 16px;

  .countdown-label {
    font-size: 12px;
    color: #909399;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 4px;
    margin-bottom: 4px;
  }

  .countdown-timer {
    font-size: 28px;
    font-weight: 700;
    color: #409eff;
    font-variant-numeric: tabular-nums;
    letter-spacing: 2px;

    &.countdown-warning {
      color: #f56c6c;
      animation: pulse 1s infinite;
    }
  }
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

.summary-movie {
  background: #fafafa;
  border-radius: 8px;
  padding: 12px 14px;
  margin-bottom: 16px;

  .summary-row {
    display: flex;
    font-size: 13px;
    margin: 0 0 6px;
    color: #606266;

    &:last-child {
      margin-bottom: 0;
    }

    .s-label {
      width: 48px;
      color: #909399;
      flex-shrink: 0;
    }
  }
}

.selected-seats {
  margin-bottom: 16px;

  .seats-title {
    font-size: 14px;
    font-weight: 500;
    color: #303133;
    margin: 0 0 10px;
    display: flex;
    align-items: center;
    gap: 6px;
  }

  .seat-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
  }
}

.seat-type-list {
  margin-bottom: 4px;

  .seat-type-item {
    display: flex;
    align-items: center;
    padding: 6px 0;
    font-size: 13px;
    color: #606266;

    .type-name {
      width: 70px;
      color: #909399;
    }

    .type-count {
      width: 36px;
    }

    .type-price {
      flex: 1;
      text-align: right;
      color: #909399;
    }

    .type-subtotal {
      width: 60px;
      text-align: right;
      font-weight: 600;
      color: #303133;
    }
  }
}

.price-breakdown {
  .pb-row {
    display: flex;
    justify-content: space-between;
    font-size: 14px;
    color: #606266;
    padding: 4px 0;

    &.discount-row {
      color: #67c23a;
      font-size: 13px;
    }
  }
}

.final-total {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;

  .total-label {
    font-size: 15px;
    font-weight: 500;
    color: #303133;
  }

  .total-price {
    font-size: 28px;
    font-weight: 700;
    color: #f56c6c;

    &::before {
      content: '';
    }
  }
}

.coupon-section {
  margin-bottom: 16px;
}

.confirm-btn {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: 500;
  border-radius: 8px;
}

.select-hint {
  text-align: center;
  font-size: 12px;
  color: #c0c4cc;
  margin: 12px 0 0;
}
</style>
