<template>
  <div class="order-list-page">
    <div class="page-header">
      <h1>我的订单</h1>
    </div>

    <div class="page-content">
      <!-- Tab filters -->
      <div class="tab-bar">
        <el-tabs v-model="activeTab" @tab-change="handleTabChange">
          <el-tab-pane
            v-for="tab in tabs"
            :key="tab.value"
            :label="tab.label"
            :name="tab.value"
          />
        </el-tabs>
      </div>

      <!-- Loading -->
      <el-skeleton v-if="loading" animated :count="4" class="order-skeleton" />

      <!-- Empty state -->
      <el-empty
        v-else-if="orders.length === 0"
        description="暂无订单"
        :image-size="120"
      >
        <el-button type="primary" @click="$router.push('/movies')">
          去选电影
        </el-button>
      </el-empty>

      <!-- Order cards -->
      <div v-else class="order-cards">
        <el-card
          v-for="order in orders"
          :key="order.id"
          class="order-card"
          shadow="hover"
          @click="$router.push(`/user/orders/${order.id}`)"
        >
          <div class="order-header">
            <div class="order-cinema">
              <el-icon><Location /></el-icon>
              <span>{{ order.cinemaName }}</span>
            </div>
            <el-tag
              :type="statusTagType(order.status)"
              size="small"
              effect="dark"
            >
              {{ order.statusLabel || statusMap[order.status] || '未知' }}
            </el-tag>
          </div>

          <div class="order-body">
            <el-image
              :src="order.moviePoster"
              fit="cover"
              class="order-poster"
            >
              <template #error>
                <div class="poster-fallback">
                  <el-icon :size="28"><PictureFilled /></el-icon>
                </div>
              </template>
            </el-image>
            <div class="order-info">
              <h3 class="order-movie-title">{{ order.movieTitle }}</h3>
              <div class="order-meta">
                <div class="meta-row">
                  <span class="meta-label">影院</span>
                  <span>{{ order.cinemaName }}</span>
                </div>
                <div class="meta-row">
                  <span class="meta-label">影厅</span>
                  <span>{{ order.hallName }}</span>
                </div>
                <div class="meta-row">
                  <span class="meta-label">场次</span>
                  <span>{{ formatDateTime(order.startTime) }}</span>
                </div>
                <div class="meta-row">
                  <span class="meta-label">座位</span>
                  <span class="seat-list">
                    <el-tag
                      v-for="seat in order.seats"
                      :key="seat.seatId"
                      size="small"
                      effect="plain"
                    >
                      {{ seat.rowLabel }}排{{ seat.colLabel }}座
                    </el-tag>
                  </span>
                </div>
              </div>
            </div>
            <div class="order-price">
              <span class="price-label">实付</span>
              <span class="price-value">¥{{ order.payAmount }}</span>
              <span v-if="order.totalPrice > order.payAmount" class="price-original">
                ¥{{ order.totalPrice }}
              </span>
            </div>
          </div>
        </el-card>
      </div>

      <!-- Pagination -->
      <div v-if="total > pageSize" class="pagination-wrapper">
        <el-pagination
          v-model:current-page="page"
          :page-size="pageSize"
          :total="total"
          layout="total, prev, pager, next"
          @current-change="loadOrders"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { Location, PictureFilled } from '@element-plus/icons-vue'
import { orderApi, type Order } from '@/api/order'

const loading = ref(false)
const orders = ref<Order[]>([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(10)
const activeTab = ref('')

const tabs = [
  { label: '全部', value: '' },
  { label: '待支付', value: '0' },
  { label: '已支付', value: '1' },
  { label: '已完成', value: '3' },
  { label: '已取消', value: '4' },
  { label: '已退款', value: '6' }
]

const statusMap: Record<number, string> = {
  0: '待支付',
  1: '已支付',
  2: '已使用',
  3: '已完成',
  4: '已取消',
  5: '已过期',
  6: '已退款'
}

function statusTagType(status: number): '' | 'success' | 'warning' | 'danger' | 'info' {
  switch (status) {
    case 0: return 'warning'
    case 1: return 'success'
    case 2: return 'success'
    case 3: return 'info'
    case 4: return 'danger'
    case 5: return 'info'
    case 6: return 'danger'
    default: return ''
  }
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

async function loadOrders() {
  loading.value = true
  try {
    const params: { page: number; pageSize: number; status?: number } = {
      page: page.value,
      pageSize: pageSize.value
    }
    if (activeTab.value !== '') {
      params.status = Number(activeTab.value)
    }
    const res = await orderApi.getOrders(params)
    orders.value = res.records || []
    total.value = res.total || 0
  } catch {
    orders.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

function handleTabChange() {
  page.value = 1
  loadOrders()
}

onMounted(() => {
  loadOrders()
})
</script>

<style lang="scss" scoped>
.order-list-page {
  margin: -20px;
  min-height: calc(100vh - 120px);
  background: #f5f7fa;
}

.page-header {
  background: linear-gradient(135deg, #1a1a2e 0%, #0f3460 100%);
  padding: 40px 0;

  h1 {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
    font-size: 28px;
    font-weight: 700;
    color: #fff;
  }
}

.page-content {
  max-width: 1000px;
  margin: 0 auto;
  padding: 20px 20px 48px;
}

.tab-bar {
  margin-bottom: 20px;

  :deep(.el-tabs__header) {
    margin-bottom: 0;
  }

  :deep(.el-tabs__nav-wrap::after) {
    display: none;
  }
}

.order-skeleton {
  background: #fff;
  border-radius: 8px;
  padding: 24px;
}

// Order cards
.order-cards {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.order-card {
  cursor: pointer;
  border-radius: 10px;
  transition: transform 0.2s, box-shadow 0.2s;

  &:hover {
    transform: translateY(-2px);
  }

  :deep(.el-card__body) {
    padding: 0;
  }
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 20px;
  background: #fafafa;
  border-bottom: 1px solid #ebeef5;

  .order-cinema {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 14px;
    font-weight: 500;
    color: #303133;
  }
}

.order-body {
  display: flex;
  align-items: center;
  padding: 16px 20px;
  gap: 16px;

  @media (max-width: 600px) {
    flex-wrap: wrap;
  }

  .order-poster {
    width: 64px;
    height: 88px;
    border-radius: 6px;
    flex-shrink: 0;
  }

  .poster-fallback {
    width: 64px;
    height: 88px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f0f2f5;
    border-radius: 6px;
    color: #c0c4cc;
  }

  .order-info {
    flex: 1;
    min-width: 0;

    .order-movie-title {
      font-size: 16px;
      font-weight: 600;
      color: #303133;
      margin: 0 0 10px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }

    .order-meta {
      .meta-row {
        font-size: 13px;
        color: #909399;
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 4px;

        .meta-label {
          width: 40px;
          flex-shrink: 0;
          color: #c0c4cc;
        }

        .seat-list {
          display: flex;
          flex-wrap: wrap;
          gap: 4px;
        }
      }
    }
  }

  .order-price {
    text-align: right;
    flex-shrink: 0;

    .price-label {
      display: block;
      font-size: 12px;
      color: #c0c4cc;
    }

    .price-value {
      font-size: 28px;
      font-weight: 700;
      color: #f56c6c;
    }

    .price-original {
      display: block;
      font-size: 12px;
      color: #c0c4cc;
      text-decoration: line-through;
    }
  }
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 24px;
}
</style>
