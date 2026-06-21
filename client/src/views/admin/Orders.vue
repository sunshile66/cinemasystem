<template>
  <div class="admin-orders">
    <!-- Header -->
    <div class="page-header">
      <h2 class="page-title">订单管理</h2>
    </div>

    <!-- Filters -->
    <div class="filter-bar">
      <el-radio-group v-model="statusFilter" @change="handleFilterChange">
        <el-radio-button value="">全部</el-radio-button>
        <el-radio-button value="paid">已支付</el-radio-button>
        <el-radio-button value="refunding">退款中</el-radio-button>
        <el-radio-button value="refunded">已退款</el-radio-button>
        <el-radio-button value="cancelled">已取消</el-radio-button>
      </el-radio-group>
    </div>

    <!-- Table -->
    <el-card shadow="never" class="table-card">
      <el-table
        v-loading="loading"
        :data="tableData"
        stripe
        style="width: 100%"
        :header-cell-style="{ background: '#fafafa', fontWeight: 600 }"
      >
        <el-table-column prop="orderNo" label="订单号" width="180" show-overflow-tooltip />

        <el-table-column label="用户" min-width="120" show-overflow-tooltip>
          <template #default="{ row }">
            <div class="user-cell">
              <el-avatar :size="24" :src="row.userAvatar" class="user-avatar">
                <el-icon :size="14"><UserFilled /></el-icon>
              </el-avatar>
              <span>{{ row.username || row.userNickname || `用户${row.userId}` }}</span>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="电影" min-width="140" show-overflow-tooltip>
          <template #default="{ row }">
            {{ row.movieTitle || `电影${row.movieId}` }}
          </template>
        </el-table-column>

        <el-table-column label="影院" min-width="140" show-overflow-tooltip>
          <template #default="{ row }">
            {{ row.cinemaName || `影院${row.cinemaId}` }}
          </template>
        </el-table-column>

        <el-table-column label="金额" width="100" align="center">
          <template #default="{ row }">
            <span class="price-text">¥{{ row.amount?.toFixed(2) }}</span>
          </template>
        </el-table-column>

        <el-table-column label="状态" width="100" align="center">
          <template #default="{ row }">
            <el-tag
              :type="orderStatusTagType(row.status)"
              size="small"
              effect="plain"
            >
              {{ orderStatusLabel(row.status) }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="createdAt" label="下单时间" width="160" align="center" />

        <el-table-column label="操作" width="180" fixed="right" align="center">
          <template #default="{ row }">
            <template v-if="row.status === 'refunding'">
              <el-button type="success" size="small" :icon="Select" @click="handleRefund(row, 'approved')">
                通过
              </el-button>
              <el-button type="danger" size="small" :icon="CloseBold" @click="handleRefund(row, 'rejected')">
                驳回
              </el-button>
            </template>
            <span v-else class="text-muted">--</span>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="暂无订单数据" :image-size="120" />
        </template>
      </el-table>
    </el-card>

    <!-- Pagination -->
    <div v-if="total > 0" class="pagination-wrapper">
      <el-pagination
        v-model:current-page="pagination.page"
        v-model:page-size="pagination.pageSize"
        :total="total"
        :page-sizes="[10, 20, 50]"
        layout="total, sizes, prev, pager, next"
        @size-change="handlePageSizeChange"
        @current-change="handlePageChange"
      />
    </div>

    <!-- Refund Dialog -->
    <el-dialog
      v-model="refundDialogVisible"
      :title="refundAction === 'rejected' ? '驳回退款申请' : '确认退款'"
      width="420px"
      :close-on-click-modal="false"
    >
      <p v-if="refundAction === 'approved'">
        确认通过该订单的退款申请吗？款项将原路退回给用户。
      </p>
      <el-form v-if="refundAction === 'rejected'" label-width="80px">
        <el-form-item label="驳回理由">
          <el-input
            v-model="refundReason"
            type="textarea"
            :rows="3"
            placeholder="请输入驳回退款的原因"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="refundDialogVisible = false">取消</el-button>
        <el-button
          :type="refundAction === 'rejected' ? 'danger' : 'success'"
          :loading="refundSubmitting"
          @click="submitRefund"
        >
          确认
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Select, CloseBold, UserFilled } from '@element-plus/icons-vue'
import { adminApi } from '@/api/admin'

// State
const loading = ref(false)
const statusFilter = ref('')
const tableData = ref<any[]>([])
const total = ref(0)
const pagination = reactive({ page: 1, pageSize: 10 })

// Refund dialog
const refundDialogVisible = ref(false)
const refundAction = ref<'approved' | 'rejected' | ''>('')
const refundReason = ref('')
const refundSubmitting = ref(false)
const currentRefundRow = ref<any>(null)

// Status helpers
function orderStatusTagType(status: string) {
  const map: Record<string, string> = {
    paid: 'success',
    refunding: 'warning',
    refunded: 'info',
    cancelled: 'danger'
  }
  return map[status] || 'info'
}

function orderStatusLabel(status: string) {
  const map: Record<string, string> = {
    paid: '已支付',
    refunding: '退款中',
    refunded: '已退款',
    cancelled: '已取消'
  }
  return map[status] || status
}

// Fetch data
async function fetchData() {
  loading.value = true
  try {
    const res = await adminApi.getOrders({
      page: pagination.page,
      pageSize: pagination.pageSize,
      status: statusFilter.value || undefined
    })
    tableData.value = res?.records ?? []
    total.value = res?.total ?? 0
  } catch (err: any) {
    ElMessage.error(err?.message || '加载订单列表失败')
    tableData.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

// Filter
function handleFilterChange() {
  pagination.page = 1
  fetchData()
}

// Page
function handlePageChange() {
  fetchData()
}

function handlePageSizeChange() {
  pagination.page = 1
  fetchData()
}

// Refund
function handleRefund(row: any, action: 'approved' | 'rejected') {
  currentRefundRow.value = row
  refundAction.value = action
  refundReason.value = ''
  refundDialogVisible.value = true
}

async function submitRefund() {
  if (!currentRefundRow.value) return
  refundSubmitting.value = true
  try {
    await adminApi.refundOrder(currentRefundRow.value.id, {
      action: refundAction.value,
      reason: refundAction.value === 'rejected' ? refundReason.value : undefined
    })
    ElMessage.success(refundAction.value === 'approved' ? '退款已通过' : '退款申请已驳回')
    refundDialogVisible.value = false
    fetchData()
  } catch (err: any) {
    ElMessage.error(err?.message || '操作失败')
  } finally {
    refundSubmitting.value = false
  }
}

onMounted(() => {
  fetchData()
})
</script>

<style lang="scss" scoped>
.admin-orders {
  padding: 0;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.page-title {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
  margin: 0;
}

.filter-bar {
  margin-bottom: 16px;
}

.table-card {
  :deep(.el-card__body) {
    padding: 0;
  }
}

.user-cell {
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-avatar {
  flex-shrink: 0;
}

.price-text {
  font-weight: 600;
  color: #e6a23c;
}

.text-muted {
  color: #c0c4cc;
  font-size: 13px;
}

.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
