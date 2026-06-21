<template>
  <div class="order-detail-page">
    <div v-if="loading" class="loading-container">
      <el-skeleton animated :rows="8" />
    </div>

    <template v-else-if="order">
      <div class="detail-container">
        <!-- Status header -->
        <div class="status-header" :class="statusHeaderClass">
          <div class="status-icon">
            <el-icon :size="52">
              <CircleCheckFilled v-if="order.status === 1 || order.status === 3" />
              <WarningFilled v-else-if="order.status === 4 || order.status === 5 || order.status === 6" />
              <Clock v-else />
            </el-icon>
          </div>
          <h2 class="status-title">{{ statusTitle }}</h2>
          <p class="status-desc">{{ statusDesc }}</p>
        </div>

        <div class="detail-body">
          <!-- Order basic info -->
          <div class="info-card">
            <div class="card-title">
              <el-icon><Document /></el-icon>
              订单信息
            </div>
            <div class="card-content">
              <el-row :gutter="24">
                <el-col :span="12">
                  <div class="info-line">
                    <span class="info-label">订单编号</span>
                    <span class="info-value mono">{{ order.orderNo }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-line">
                    <span class="info-label">下单时间</span>
                    <span class="info-value">{{ formatDateTime(order.createdAt) }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-line">
                    <span class="info-label">支付时间</span>
                    <span class="info-value">{{ order.paidAt ? formatDateTime(order.paidAt) : '-' }}</span>
                  </div>
                </el-col>
                <el-col :span="12">
                  <div class="info-line">
                    <span class="info-label">订单状态</span>
                    <span class="info-value">
                      <el-tag :type="statusTagType" size="small" effect="dark">
                        {{ order.statusLabel || statusMap[order.status] || '未知' }}
                      </el-tag>
                    </span>
                  </div>
                </el-col>
              </el-row>
            </div>
          </div>

          <!-- Movie & Screening info -->
          <div class="info-card">
            <div class="card-title">
              <el-icon><Film /></el-icon>
              影片信息
            </div>
            <div class="card-content">
              <div class="movie-display">
                <el-image
                  :src="order.moviePoster"
                  fit="cover"
                  class="movie-poster-lg"
                >
                  <template #error>
                    <div class="poster-fallback">
                      <el-icon :size="48"><PictureFilled /></el-icon>
                    </div>
                  </template>
                </el-image>
                <div class="movie-details">
                  <h3 class="movie-title-lg">{{ order.movieTitle }}</h3>
                  <el-row :gutter="20">
                    <el-col :span="12">
                      <p class="detail-line"><span class="d-label">影院</span> {{ order.cinemaName }}</p>
                    </el-col>
                    <el-col :span="12">
                      <p class="detail-line"><span class="d-label">影厅</span> {{ order.hallName }}</p>
                    </el-col>
                    <el-col :span="12">
                      <p class="detail-line"><span class="d-label">场次开始</span> <strong>{{ formatDateTime(order.startTime) }}</strong></p>
                    </el-col>
                    <el-col :span="12">
                      <p class="detail-line"><span class="d-label">预计散场</span> {{ formatDateTime(order.endTime) }}</p>
                    </el-col>
                  </el-row>
                </div>
              </div>
            </div>
          </div>

          <!-- Seat info -->
          <div class="info-card">
            <div class="card-title">
              <el-icon><Select /></el-icon>
              座位详情
            </div>
            <div class="card-content">
              <div class="seat-tags-list">
                <el-tag
                  v-for="seat in order.seats"
                  :key="seat.seatId"
                  size="large"
                  effect="plain"
                  class="seat-tag-lg"
                >
                  {{ seat.rowLabel }}排{{ seat.colLabel }}座
                  <span class="tag-sub">({{ seatTypeLabel[seat.seatType] || '普通座' }})</span>
                </el-tag>
              </div>
            </div>
          </div>

          <!-- Price details -->
          <div class="info-card">
            <div class="card-title">
              <el-icon><Money /></el-icon>
              费用明细
            </div>
            <div class="card-content">
              <div v-for="s in order.seats" :key="s.seatId" class="fee-row">
                <span>{{ s.rowLabel }}排{{ s.colLabel }}座 ({{ seatTypeLabel[s.seatType] || '普通座' }})</span>
                <span>¥{{ s.price }}</span>
              </div>
              <el-divider margin="8px 0" />
              <div class="fee-row fee-subtotal">
                <span>票价合计</span>
                <span>¥{{ order.totalPrice }}</span>
              </div>
              <div v-if="order.vipDiscount && order.vipDiscount > 0" class="fee-row fee-discount">
                <span>VIP折扣</span>
                <span>-¥{{ (order.totalPrice * (1 - order.vipDiscount)).toFixed(2) }}</span>
              </div>
              <div v-if="order.couponDiscount && order.couponDiscount > 0" class="fee-row fee-discount">
                <span>优惠券</span>
                <span>-¥{{ order.couponDiscount.toFixed(2) }}</span>
              </div>
              <div v-if="order.discount && order.discount > 0" class="fee-row fee-discount">
                <span>其他优惠</span>
                <span>-¥{{ order.discount.toFixed(2) }}</span>
              </div>
              <el-divider margin="8px 0" />
              <div class="fee-row fee-final">
                <span>实付金额</span>
                <span class="final-amount">¥{{ order.payAmount.toFixed(2) }}</span>
              </div>
            </div>
          </div>

          <!-- QR Code section -->
          <div class="info-card">
            <div class="card-title">
              <el-icon><Picture /></el-icon>
              取票码
            </div>
            <div class="card-content qr-section">
              <div v-if="order.qrCode" class="qr-code-wrap">
                <el-image :src="order.qrCode" fit="contain" class="qr-image">
                  <template #error>
                    <div class="qr-placeholder">
                      <el-icon :size="80"><PictureFilled /></el-icon>
                      <span>二维码加载失败</span>
                    </div>
                  </template>
                </el-image>
              </div>
              <div v-else class="qr-placeholder">
                <div class="mock-qr">
                  <svg viewBox="0 0 120 120" width="120" height="120">
                    <rect width="120" height="120" fill="#fff" />
                    <!-- Simple mock QR pattern -->
                    <rect x="10" y="10" width="30" height="30" rx="2" fill="#333" />
                    <rect x="15" y="15" width="20" height="20" rx="1" fill="#fff" />
                    <rect x="23" y="23" width="4" height="4" fill="#333" />

                    <rect x="80" y="10" width="30" height="30" rx="2" fill="#333" />
                    <rect x="85" y="15" width="20" height="20" rx="1" fill="#fff" />
                    <rect x="93" y="23" width="4" height="4" fill="#333" />

                    <rect x="10" y="80" width="30" height="30" rx="2" fill="#333" />
                    <rect x="15" y="85" width="20" height="20" rx="1" fill="#fff" />
                    <rect x="23" y="93" width="4" height="4" fill="#333" />

                    <!-- Random pattern in middle -->
                    <rect x="50" y="20" width="6" height="6" fill="#333" />
                    <rect x="66" y="20" width="6" height="6" fill="#333" />
                    <rect x="58" y="40" width="6" height="6" fill="#333" />
                    <rect x="50" y="60" width="6" height="6" fill="#333" />
                    <rect x="66" y="60" width="6" height="6" fill="#333" />
                    <rect x="58" y="80" width="6" height="6" fill="#333" />
                    <rect x="30" y="50" width="6" height="6" fill="#333" />
                    <rect x="86" y="50" width="6" height="6" fill="#333" />
                    <rect x="50" y="52" width="6" height="6" fill="#333" />
                    <rect x="66" y="52" width="6" height="6" fill="#333" />
                  </svg>
                </div>
                <p class="qr-hint">凭此取票码至影院自助机取票</p>
              </div>
              <div class="qr-info">
                <p><strong>{{ order.orderNo }}</strong></p>
                <p>请在开场前至影院自助机扫码取票</p>
              </div>
            </div>
          </div>

          <!-- Action buttons -->
          <div class="action-bar">
            <el-button
              v-if="order.status === 0"
              type="primary"
              size="large"
              @click="handlePay"
            >
              <el-icon><CreditCard /></el-icon>
              去支付
            </el-button>
            <el-button
              v-if="order.status === 0"
              size="large"
              type="danger"
              @click="handleCancel"
            >
              <el-icon><Close /></el-icon>
              取消订单
            </el-button>
            <el-button
              v-if="order.status === 1"
              size="large"
              type="warning"
              @click="handleRefund"
            >
              <el-icon><Refresh /></el-icon>
              申请退款
            </el-button>
            <el-button size="large" @click="$router.push('/user/orders')">
              <el-icon><Back /></el-icon>
              返回订单列表
            </el-button>
          </div>
        </div>
      </div>
    </template>

    <el-empty v-else description="订单未找到" :image-size="160">
      <el-button type="primary" @click="$router.push('/user/orders')">
        返回订单列表
      </el-button>
    </el-empty>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  CircleCheckFilled,
  WarningFilled,
  Clock,
  Document,
  Film,
  Select,
  Money,
  Picture,
  PictureFilled,
  CreditCard,
  Close,
  Refresh,
  Back
} from '@element-plus/icons-vue'
import { orderApi, type Order } from '@/api/order'

const route = useRoute()
const router = useRouter()

const orderId = computed(() => route.params.id as string)

const statusMap: Record<number, string> = {
  0: '待支付',
  1: '已支付',
  2: '已使用',
  3: '已完成',
  4: '已取消',
  5: '已过期',
  6: '已退款'
}

const seatTypeLabel: Record<number, string> = {
  0: '普通座',
  1: '情侣座',
  2: 'VIP座',
  3: '无障碍座',
  4: '躺椅座'
}

// ---- State ----
const loading = ref(true)
const order = ref<Order | null>(null)

// ---- Computed ----
const statusTitle = computed(() => {
  if (!order.value) return ''
  switch (order.value.status) {
    case 0: return '订单待支付'
    case 1: return '支付成功'
    case 2: return '已取票'
    case 3: return '观影完成'
    case 4: return '订单已取消'
    case 5: return '订单已过期'
    case 6: return '已退款'
    default: return '未知状态'
  }
})

const statusDesc = computed(() => {
  if (!order.value) return ''
  switch (order.value.status) {
    case 0: return '请尽快完成支付，逾期将自动取消'
    case 1: return '请于开场前至影院取票观影'
    case 2: return '祝您观影愉快'
    case 3: return '感谢您的观影，欢迎再次光临'
    case 4: return '该订单已被取消'
    case 5: return '该订单因超时未支付已自动取消'
    case 6: return '退款将退回原支付方式'
    default: return ''
  }
})

const statusHeaderClass = computed(() => {
  if (!order.value) return ''
  switch (order.value.status) {
    case 0: return 'status-pending'
    case 1: case 2: case 3: return 'status-success'
    case 4: case 5: case 6: return 'status-fail'
    default: return ''
  }
})

const statusTagType = computed(() => {
  if (!order.value) return ''
  switch (order.value.status) {
    case 0: return 'warning'
    case 1: case 2: return ''
    case 3: return 'success'
    case 4: case 5: case 6: return 'danger'
    default: return ''
  }
})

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

async function loadOrder() {
  loading.value = true
  try {
    order.value = await orderApi.getOrderDetail(orderId.value)
  } catch (err: any) {
    ElMessage.error(err?.message || '加载订单失败')
    order.value = null
  } finally {
    loading.value = false
  }
}

async function handlePay() {
  if (!order.value) return
  try {
    await orderApi.payOrder(orderId.value)
    ElMessage.success('支付成功')
    loadOrder()
  } catch (err: any) {
    ElMessage.error(err?.message || '支付失败')
  }
}

async function handleCancel() {
  if (!order.value) return
  try {
    await ElMessageBox.confirm('确定要取消该订单吗？', '取消订单', {
      confirmButtonText: '确定取消',
      cancelButtonText: '再想想',
      type: 'warning'
    })
    await orderApi.cancelOrder(orderId.value)
    ElMessage.success('订单已取消')
    loadOrder()
  } catch {
    // User cancelled
  }
}

async function handleRefund() {
  if (!order.value) return
  try {
    await ElMessageBox.confirm('确定要申请退款吗？退款将退回原支付方式。', '申请退款', {
      confirmButtonText: '确定退款',
      cancelButtonText: '再想想',
      type: 'warning'
    })
    await orderApi.refundOrder(orderId.value)
    ElMessage.success('退款申请已提交')
    loadOrder()
  } catch {
    // User cancelled
  }
}

onMounted(() => {
  loadOrder()
})
</script>

<style lang="scss" scoped>
.order-detail-page {
  margin: -20px;
  min-height: calc(100vh - 120px);
  background: #f5f7fa;
  padding-bottom: 48px;
}

.loading-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 40px 20px;
}

.detail-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 20px;
}

// Status header
.status-header {
  text-align: center;
  padding: 40px 0 32px;
  border-radius: 0 0 16px 16px;
  margin-bottom: 24px;

  &.status-pending {
    background: linear-gradient(135deg, #e6a23c20, #f5dab120);
  }
  &.status-success {
    background: linear-gradient(135deg, #67c23a20, #b3e19d20);
  }
  &.status-fail {
    background: linear-gradient(135deg, #f56c6c20, #fab6b620);
  }

  .status-icon {
    margin-bottom: 12px;
    color: v-bind('statusHeaderClass === "status-success" ? "#67c23a" : statusHeaderClass === "status-fail" ? "#f56c6c" : "#e6a23c"');
  }

  .status-title {
    font-size: 24px;
    font-weight: 600;
    color: #303133;
    margin: 0 0 8px;
  }

  .status-desc {
    font-size: 14px;
    color: #606266;
    margin: 0;
  }
}

.detail-body {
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

  .card-title {
    padding: 14px 20px;
    font-size: 15px;
    font-weight: 600;
    color: #303133;
    background: #fafafa;
    border-bottom: 1px solid #ebeef5;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .card-content {
    padding: 20px;
  }
}

.info-line {
  display: flex;
  align-items: center;
  margin-bottom: 10px;

  .info-label {
    width: 80px;
    font-size: 13px;
    color: #909399;
    flex-shrink: 0;
  }

  .info-value {
    font-size: 14px;
    color: #303133;

    &.mono {
      font-family: 'Courier New', monospace;
      font-size: 13px;
      color: #409eff;
    }
  }
}

// Movie display
.movie-display {
  display: flex;
  gap: 20px;

  @media (max-width: 500px) {
    flex-direction: column;
    align-items: center;
  }

  .movie-poster-lg {
    width: 100px;
    height: 136px;
    border-radius: 8px;
    flex-shrink: 0;
  }

  .poster-fallback {
    width: 100px;
    height: 136px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f0f2f5;
    border-radius: 8px;
    color: #c0c4cc;
  }

  .movie-details {
    flex: 1;

    .movie-title-lg {
      font-size: 20px;
      font-weight: 600;
      color: #303133;
      margin: 0 0 12px;
    }

    .detail-line {
      font-size: 13px;
      color: #606266;
      margin: 0 0 6px;

      .d-label {
        color: #909399;
        margin-right: 8px;
      }
    }
  }
}

// Seat tags
.seat-tags-list {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;

  .seat-tag-lg {
    height: 36px;
    line-height: 36px;
    font-size: 14px;

    .tag-sub {
      font-size: 12px;
      color: #909399;
    }
  }
}

// Fee rows
.fee-row {
  display: flex;
  justify-content: space-between;
  padding: 5px 0;
  font-size: 14px;
  color: #606266;

  &.fee-subtotal {
    font-weight: 600;
    color: #303133;
  }

  &.fee-discount {
    color: #67c23a;
    font-size: 13px;
  }

  &.fee-final {
    font-size: 16px;
    font-weight: 600;
    color: #303133;

    .final-amount {
      font-size: 24px;
      font-weight: 700;
      color: #f56c6c;
    }
  }
}

// QR Code
.qr-section {
  display: flex;
  gap: 24px;
  align-items: center;

  @media (max-width: 500px) {
    flex-direction: column;
    text-align: center;
  }

  .qr-code-wrap .qr-image {
    width: 120px;
    height: 120px;
    border-radius: 8px;
    border: 2px solid #ebeef5;
  }

  .qr-placeholder {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
    color: #c0c4cc;
    font-size: 13px;

    .mock-qr {
      border: 2px solid #ebeef5;
      border-radius: 8px;
      overflow: hidden;
    }
  }

  .qr-info {
    flex: 1;

    p {
      margin: 0 0 6px;
      font-size: 14px;
      color: #606266;

      strong {
        color: #303133;
        font-size: 16px;
        letter-spacing: 1px;
      }
    }
  }
}

// Action bar
.action-bar {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  justify-content: center;
  padding: 8px 0;
}
</style>
