<template>
  <div class="coupons-page">
    <div class="page-title">
      <h2>我的优惠券</h2>
      <p class="page-subtitle">查看和管理您的优惠券</p>
    </div>

    <!-- Tab filters -->
    <el-tabs v-model="activeTab" @tab-change="handleTabChange" class="coupon-tabs">
      <el-tab-pane
        v-for="tab in tabs"
        :key="tab.value"
        :label="`${tab.label} (${tabCounts[tab.value] ?? 0})`"
        :name="tab.value"
      />
    </el-tabs>

    <!-- Loading -->
    <el-skeleton v-if="loading" animated :count="3" class="coupon-skeleton" />

    <!-- Empty state -->
    <el-empty
      v-else-if="coupons.length === 0"
      :description="emptyDescription"
      :image-size="100"
    >
      <el-button type="primary" @click="$router.push('/movies')">
        去选电影
      </el-button>
    </el-empty>

    <!-- Coupon cards -->
    <div v-else class="coupon-list">
      <div
        v-for="coupon in coupons"
        :key="coupon.id"
        class="coupon-card"
        :class="{
          'is-used': coupon.status === 1,
          'is-expired': coupon.status === 2
        }"
      >
        <!-- Left: Value & Type -->
        <div class="coupon-left">
          <div class="coupon-value">
            <template v-if="coupon.type === 'DISCOUNT'">
              <span class="value-number">{{ (coupon.value * 10).toFixed(1) }}</span>
              <span class="value-unit">折</span>
            </template>
            <template v-else>
              <span class="value-currency">¥</span>
              <span class="value-number">{{ coupon.value }}</span>
            </template>
          </div>
          <div class="coupon-type">
            <el-tag
              :type="coupon.type === 'DISCOUNT' ? 'success' : 'danger'"
              size="small"
              effect="dark"
            >
              {{ coupon.type === 'DISCOUNT' ? '折扣券' : '满减券' }}
            </el-tag>
          </div>
        </div>

        <!-- Right: Details -->
        <div class="coupon-right">
          <div class="coupon-name">{{ coupon.name }}</div>
          <div class="coupon-condition">
            满 ¥{{ coupon.minAmount }} 可用
          </div>
          <div v-if="coupon.description" class="coupon-desc">
            {{ coupon.description }}
          </div>
          <div class="coupon-time">
            <el-icon :size="14"><Clock /></el-icon>
            <span>{{ formatDate(coupon.startTime) }} - {{ formatDate(coupon.endTime) }}</span>
          </div>
        </div>

        <!-- Watermark for used/expired -->
        <div v-if="coupon.status !== 0" class="coupon-watermark">
          {{ statusLabel(coupon.status) }}
        </div>
      </div>
    </div>

    <!-- Pagination -->
    <div v-if="total > pageSize" class="pagination-wrapper">
      <el-pagination
        v-model:current-page="page"
        :page-size="pageSize"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="loadCoupons"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { Clock } from '@element-plus/icons-vue'
import { userApi, type Coupon } from '@/api/user'

const loading = ref(false)
const coupons = ref<Coupon[]>([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(10)
const activeTab = ref('0')

const tabs = [
  { label: '可用', value: '0' },
  { label: '已用', value: '1' },
  { label: '已过期', value: '2' }
]

// Tab badge counts (fetched separately or set after load)
const tabCounts = ref<Record<string, number>>({})

const emptyDescription = computed(() => {
  switch (activeTab.value) {
    case '1': return '暂无已使用的优惠券'
    case '2': return '暂无已过期的优惠券'
    default: return '暂无可用优惠券'
  }
})

function statusLabel(status: number): string {
  switch (status) {
    case 1: return '已使用'
    case 2: return '已过期'
    default: return ''
  }
}

function formatDate(dateStr: string): string {
  if (!dateStr) return ''
  try {
    const d = new Date(dateStr)
    return d.toLocaleDateString('zh-CN', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    })
  } catch {
    return dateStr
  }
}

async function loadCoupons() {
  loading.value = true
  try {
    const params: { page: number; pageSize: number; status?: number } = {
      page: page.value,
      pageSize: pageSize.value
    }
    if (activeTab.value !== '') {
      params.status = Number(activeTab.value)
    }
    const res = await userApi.getMyCoupons(params)
    coupons.value = res.records || []
    total.value = res.total || 0
  } catch {
    coupons.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

async function loadAllCounts() {
  // Fetch counts for each tab to show badges
  try {
    const [available, used, expired] = await Promise.allSettled([
      userApi.getMyCoupons({ status: 0, pageSize: 1 }),
      userApi.getMyCoupons({ status: 1, pageSize: 1 }),
      userApi.getMyCoupons({ status: 2, pageSize: 1 })
    ])
    tabCounts.value['0'] = available.status === 'fulfilled' ? available.value.total ?? 0 : 0
    tabCounts.value['1'] = used.status === 'fulfilled' ? used.value.total ?? 0 : 0
    tabCounts.value['2'] = expired.status === 'fulfilled' ? expired.value.total ?? 0 : 0
  } catch {
    // Silently fail - badges will show 0
  }
}

function handleTabChange() {
  page.value = 1
  loadCoupons()
}

onMounted(() => {
  loadCoupons()
  loadAllCounts()
})
</script>

<style lang="scss" scoped>
.coupons-page {
  .page-title {
    margin-bottom: 20px;

    h2 {
      font-size: 22px;
      font-weight: 700;
      color: #303133;
      margin: 0 0 4px;
    }

    .page-subtitle {
      font-size: 14px;
      color: #909399;
      margin: 0;
    }
  }
}

.coupon-tabs {
  :deep(.el-tabs__header) {
    margin-bottom: 20px;
  }

  :deep(.el-tabs__nav-wrap::after) {
    display: none;
  }
}

.coupon-skeleton {
  background: #fafafa;
  border-radius: 8px;
  padding: 20px;
}

// Coupon cards
.coupon-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.coupon-card {
  display: flex;
  position: relative;
  border-radius: 10px;
  background: #fff;
  border: 1px solid #ebeef5;
  overflow: hidden;
  transition: transform 0.2s, box-shadow 0.2s;

  &:not(.is-used):not(.is-expired):hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 16px rgba(64, 158, 255, 0.15);
    border-color: #a0cfff;
  }

  &.is-used,
  &.is-expired {
    opacity: 0.6;
    filter: grayscale(0.3);
  }
}

.coupon-left {
  width: 140px;
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #ecf5ff, #d9ecff);
  padding: 20px 16px;
  border-right: 1px dashed #c0d9f0;
  gap: 8px;

  .is-used & {
    background: linear-gradient(135deg, #f5f7fa, #e4e7ed);
    border-right-color: #dcdfe6;
  }

  .is-expired & {
    background: linear-gradient(135deg, #fef0f0, #fde2e2);
    border-right-color: #fbc4c4;
  }

  .coupon-value {
    display: flex;
    align-items: baseline;
    color: #409eff;

    .is-used & {
      color: #909399;
    }

    .is-expired & {
      color: #f56c6c;
    }

    .value-currency {
      font-size: 16px;
      font-weight: 600;
    }

    .value-number {
      font-size: 36px;
      font-weight: 700;
      line-height: 1;
    }

    .value-unit {
      font-size: 16px;
      font-weight: 600;
      margin-left: 2px;
    }
  }

  .coupon-type {
    .el-tag {
      font-weight: 600;
    }
  }
}

.coupon-right {
  flex: 1;
  padding: 16px 20px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 6px;
  min-width: 0;

  .coupon-name {
    font-size: 16px;
    font-weight: 600;
    color: #303133;
  }

  .coupon-condition {
    font-size: 13px;
    color: #e6a23c;
    font-weight: 500;
  }

  .coupon-desc {
    font-size: 12px;
    color: #909399;
  }

  .coupon-time {
    display: flex;
    align-items: center;
    gap: 4px;
    font-size: 12px;
    color: #c0c4cc;
  }
}

// Watermark
.coupon-watermark {
  position: absolute;
  top: 12px;
  right: 16px;
  font-size: 48px;
  font-weight: 900;
  color: rgba(0, 0, 0, 0.04);
  transform: rotate(-15deg);
  pointer-events: none;
  letter-spacing: 4px;
  line-height: 1;
  white-space: nowrap;
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 24px;
}
</style>
