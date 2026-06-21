<template>
  <div class="verify-page">
    <h2 class="page-title">验票</h2>
    <p class="page-subtitle">输入订单号或扫描二维码验证电影票</p>

    <!-- Search Section -->
    <el-card shadow="hover" class="search-card">
      <div class="search-form">
        <el-input
          v-model="searchCode"
          placeholder="请输入订单号或票券二维码编码"
          size="large"
          clearable
          @keyup.enter="handleSearch"
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
          <template #append>
            <el-button type="primary" :loading="searching" @click="handleSearch">
              查询
            </el-button>
          </template>
        </el-input>
      </div>
    </el-card>

    <!-- Order Detail Result -->
    <el-card shadow="hover" class="result-card" v-if="orderDetail" v-loading="searching">
      <template #header>
        <div class="card-header">
          <span class="card-header-title">订单详情</span>
          <el-tag :type="orderStatusTag()" size="small">{{ orderDetail.statusLabel }}</el-tag>
        </div>
      </template>

      <div class="order-info-grid">
        <div class="order-info-item">
          <span class="info-label">订单编号</span>
          <span class="info-value">{{ orderDetail.orderNo }}</span>
        </div>
        <div class="order-info-item">
          <span class="info-label">影片</span>
          <span class="info-value">{{ orderDetail.movieTitle }}</span>
        </div>
        <div class="order-info-item">
          <span class="info-label">影院</span>
          <span class="info-value">{{ orderDetail.cinemaName }}</span>
        </div>
        <div class="order-info-item">
          <span class="info-label">影厅</span>
          <span class="info-value">{{ orderDetail.hallName }}</span>
        </div>
        <div class="order-info-item">
          <span class="info-label">放映时间</span>
          <span class="info-value">{{ orderDetail.startTime }}</span>
        </div>
        <div class="order-info-item">
          <span class="info-label">票数/金额</span>
          <span class="info-value">{{ orderDetail.seats?.length ?? 0 }} 张 / <strong class="price">¥{{ orderDetail.totalPrice }}</strong></span>
        </div>
      </div>

      <!-- Seats -->
      <div class="seats-section" v-if="orderDetail.seats?.length">
        <h4>座位信息</h4>
        <el-space wrap>
          <el-tag
            v-for="seat in orderDetail.seats"
            :key="seat.seatId"
            type="success"
            size="default"
          >
            {{ seat.rowLabel }}排{{ seat.colLabel }}座
          </el-tag>
        </el-space>
      </div>

      <!-- Verify Button -->
      <div class="verify-action">
        <el-button
          v-if="orderDetail.status === 1"
          type="success"
          size="large"
          :loading="verifying"
          @click="handleVerify"
        >
          <el-icon><Checked /></el-icon>
          确认验票
        </el-button>
        <el-alert
          v-else-if="orderDetail.status === 2"
          title="该订单已验票"
          type="warning"
          show-icon
          :closable="false"
        />
        <el-alert
          v-else-if="orderDetail.status === 0"
          title="该订单尚未支付，无法验票"
          type="error"
          show-icon
          :closable="false"
        />
        <el-alert
          v-else
          title="该订单状态不可验票"
          type="info"
          show-icon
          :closable="false"
        />
      </div>
    </el-card>

    <!-- Empty state -->
    <el-empty
      v-if="!orderDetail && !searching && hasSearched"
      description="未找到订单信息，请检查输入是否正确"
    />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, Checked } from '@element-plus/icons-vue'
import { cinemaAdminApi, type VerifyOrderResult } from '@/api/cinema-admin'

const searchCode = ref('')
const searching = ref(false)
const verifying = ref(false)
const hasSearched = ref(false)
const orderDetail = ref<VerifyOrderResult | null>(null)

async function handleSearch() {
  const code = searchCode.value.trim()
  if (!code) {
    ElMessage.warning('请输入订单号或票券编码')
    return
  }

  searching.value = true
  hasSearched.value = true
  orderDetail.value = null

  try {
    const data: any = await cinemaAdminApi.verifyTicket(code)
    orderDetail.value = data
  } catch {
    // Error already handled by interceptor
  } finally {
    searching.value = false
  }
}

async function handleVerify() {
  if (!orderDetail.value) return

  try {
    await ElMessageBox.confirm(
      `确认将订单 "${orderDetail.value.orderNo}" 标记为已使用？`,
      '确认验票',
      {
        confirmButtonText: '确认验票',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )

    verifying.value = true
    await cinemaAdminApi.confirmVerify(orderDetail.value.id)
    ElMessage.success('验票成功！')

    // Refresh order detail
    if (orderDetail.value) {
      orderDetail.value.status = 2
      orderDetail.value.statusLabel = '已使用'
    }
  } catch (err: any) {
    if (err !== 'cancel' && err?.message) {
      // Error handled by interceptor
    }
  } finally {
    verifying.value = false
  }
}

function orderStatusTag() {
  if (!orderDetail.value) return 'info'
  switch (orderDetail.value.status) {
    case 0: return 'info'
    case 1: return 'success'
    case 2: return 'warning'
    default: return 'info'
  }
}
</script>

<style lang="scss" scoped>
.verify-page {
  padding: 24px;
}

.page-title {
  font-size: 24px;
  font-weight: 700;
  color: #303133;
  margin: 0 0 4px;
}

.page-subtitle {
  font-size: 14px;
  color: #909399;
  margin: 0 0 24px;
}

.search-card {
  border-radius: 12px;
  margin-bottom: 24px;
}

.search-form {
  max-width: 600px;
  margin: 0 auto;
}

.result-card {
  border-radius: 12px;
  margin-bottom: 24px;

  .card-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .card-header-title {
    font-size: 16px;
    font-weight: 600;
    color: #303133;
  }
}

.order-info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 16px;
  margin-bottom: 24px;
}

.order-info-item {
  display: flex;
  flex-direction: column;
  gap: 4px;

  .info-label {
    font-size: 13px;
    color: #909399;
  }

  .info-value {
    font-size: 15px;
    color: #303133;
    font-weight: 500;

    .price {
      color: #f56c6c;
      font-weight: 700;
    }
  }
}

.seats-section {
  margin-bottom: 24px;

  h4 {
    margin: 0 0 12px;
    font-size: 14px;
    color: #606266;
  }
}

.verify-action {
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
}
</style>
