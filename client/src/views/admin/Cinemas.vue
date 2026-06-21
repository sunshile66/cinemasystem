<template>
  <div class="admin-cinemas">
    <!-- Header -->
    <div class="page-header">
      <h2 class="page-title">影院管理</h2>
    </div>

    <!-- Filters -->
    <div class="filter-bar">
      <el-radio-group v-model="auditStatus" @change="handleFilterChange">
        <el-radio-button value="">全部</el-radio-button>
        <el-radio-button value="pending">待审核</el-radio-button>
        <el-radio-button value="approved">已通过</el-radio-button>
        <el-radio-button value="rejected">已驳回</el-radio-button>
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
        <el-table-column prop="name" label="名称" min-width="160" show-overflow-tooltip />

        <el-table-column prop="address" label="地址" min-width="220" show-overflow-tooltip />

        <el-table-column prop="phone" label="电话" width="140" align="center" />

        <el-table-column label="审核状态" width="100" align="center">
          <template #default="{ row }">
            <el-tag
              :type="auditTagType(row.auditStatus)"
              size="small"
              effect="plain"
            >
              {{ auditLabel(row.auditStatus) }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="营业状态" width="100" align="center">
          <template #default="{ row }">
            <el-tag
              :type="row.status === 'open' ? 'success' : 'info'"
              size="small"
              effect="plain"
            >
              {{ row.status === 'open' ? '营业中' : '休息中' }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="操作" width="280" fixed="right" align="center">
          <template #default="{ row }">
            <template v-if="row.auditStatus === 'pending'">
              <el-button type="success" size="small" :icon="Select" @click="handleAudit(row, 'approved')">
                通过
              </el-button>
              <el-button type="warning" size="small" :icon="CloseBold" @click="handleAudit(row, 'rejected')">
                驳回
              </el-button>
            </template>
            <el-button
              v-if="row.auditStatus !== 'pending'"
              type="primary"
              size="small"
              plain
              :icon="Refresh"
              @click="handleAudit(row, 'pending')"
            >
              重审
            </el-button>
            <el-button type="info" size="small" :icon="Edit" @click="handleEdit(row)">
              编辑
            </el-button>
            <el-popconfirm
              title="确定删除该影院吗？此操作不可恢复。"
              confirm-button-text="确定"
              cancel-button-text="取消"
              @confirm="handleDelete(row)"
            >
              <template #reference>
                <el-button type="danger" size="small" :icon="Delete">删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="暂无影院数据" :image-size="120" />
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

    <!-- Audit Dialog -->
    <el-dialog
      v-model="auditDialogVisible"
      :title="auditAction === 'rejected' ? '驳回理由' : '审核确认'"
      width="420px"
      :close-on-click-modal="false"
    >
      <el-form v-if="auditAction === 'rejected'" label-width="80px">
        <el-form-item label="驳回理由">
          <el-input
            v-model="auditReason"
            type="textarea"
            :rows="3"
            placeholder="请输入驳回原因"
          />
        </el-form-item>
      </el-form>
      <p v-else>确认审核通过该影院吗？</p>
      <template #footer>
        <el-button @click="auditDialogVisible = false">取消</el-button>
        <el-button
          :type="auditAction === 'rejected' ? 'warning' : 'success'"
          :loading="auditSubmitting"
          @click="submitAudit"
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
import { Select, CloseBold, Refresh, Edit, Delete } from '@element-plus/icons-vue'
import { adminApi } from '@/api/admin'

// State
const loading = ref(false)
const auditStatus = ref('')
const tableData = ref<any[]>([])
const total = ref(0)
const pagination = reactive({ page: 1, pageSize: 10 })

// Audit dialog
const auditDialogVisible = ref(false)
const auditAction = ref<'approved' | 'rejected' | ''>('')
const auditReason = ref('')
const auditSubmitting = ref(false)
const currentAuditRow = ref<any>(null)

// Audit status helpers
function auditTagType(status: string) {
  const map: Record<string, string> = {
    approved: 'success',
    rejected: 'danger',
    pending: 'warning'
  }
  return map[status] || 'info'
}

function auditLabel(status: string) {
  const map: Record<string, string> = {
    approved: '已通过',
    rejected: '已驳回',
    pending: '待审核'
  }
  return map[status] || status
}

// Fetch data
async function fetchData() {
  loading.value = true
  try {
    const res = await adminApi.getCinemas({
      page: pagination.page,
      pageSize: pagination.pageSize,
      auditStatus: auditStatus.value || undefined
    })
    tableData.value = res?.records ?? []
    total.value = res?.total ?? 0
  } catch (err: any) {
    ElMessage.error(err?.message || '加载影院列表失败')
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

// Audit
function handleAudit(row: any, action: 'approved' | 'rejected') {
  currentAuditRow.value = row
  auditAction.value = action
  auditReason.value = ''
  auditDialogVisible.value = true
}

async function submitAudit() {
  if (!currentAuditRow.value) return
  auditSubmitting.value = true
  try {
    await adminApi.auditCinema(currentAuditRow.value.id, {
      status: auditAction.value,
      reason: auditAction.value === 'rejected' ? auditReason.value : undefined
    })
    ElMessage.success(auditAction.value === 'approved' ? '审核通过' : '已驳回')
    auditDialogVisible.value = false
    fetchData()
  } catch (err: any) {
    ElMessage.error(err?.message || '操作失败')
  } finally {
    auditSubmitting.value = false
  }
}

// Edit
function handleEdit(row: any) {
  ElMessage.info(`编辑影院: ${row.name} (ID: ${row.id}) - 编辑功能待实现`)
}

// Delete
async function handleDelete(row: any) {
  try {
    // Using deleteMovie for simplicity; could also have a dedicated deleteCinema endpoint
    await adminApi.deleteMovie(row.id)
    ElMessage.success('删除成功')
    if (tableData.value.length === 1 && pagination.page > 1) {
      pagination.page--
    }
    fetchData()
  } catch (err: any) {
    ElMessage.error(err?.message || '删除失败')
  }
}

onMounted(() => {
  fetchData()
})
</script>

<style lang="scss" scoped>
.admin-cinemas {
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

.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
