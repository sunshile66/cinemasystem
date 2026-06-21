<template>
  <div class="admin-movies">
    <!-- Header -->
    <div class="page-header">
      <h2 class="page-title">电影管理</h2>
      <el-input
        v-model="keyword"
        placeholder="搜索电影名称..."
        clearable
        style="width: 260px"
        :prefix-icon="Search"
        @keyup.enter="handleSearch"
        @clear="handleSearch"
      />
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
        <el-table-column label="封面" width="90" align="center">
          <template #default="{ row }">
            <el-image
              :src="row.coverUrl"
              fit="cover"
              style="width: 56px; height: 78px; border-radius: 4px"
            >
              <template #error>
                <div class="image-placeholder">
                  <el-icon><PictureFilled /></el-icon>
                </div>
              </template>
            </el-image>
          </template>
        </el-table-column>

        <el-table-column prop="title" label="片名" min-width="160" show-overflow-tooltip />

        <el-table-column label="类型" min-width="140">
          <template #default="{ row }">
            <el-tag
              v-for="g in (row.genre || [])"
              :key="g"
              size="small"
              class="genre-tag"
            >{{ g }}</el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="releaseDate" label="上映日期" width="120" align="center" />

        <el-table-column label="评分" width="90" align="center">
          <template #default="{ row }">
            <span class="rating-text">
              <el-icon style="color: #f7ba2a"><StarFilled /></el-icon>
              {{ row.avgRating?.toFixed(1) || '暂无' }}
            </span>
          </template>
        </el-table-column>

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

        <el-table-column label="操作" width="260" fixed="right" align="center">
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
              title="确定删除该电影吗？此操作不可恢复。"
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
          <el-empty description="暂无电影数据" :image-size="120" />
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

    <!-- Audit Reason Dialog (for reject) -->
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
      <p v-else>确认审核通过该电影吗？</p>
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
import {
  Search,
  Select,
  CloseBold,
  Refresh,
  Edit,
  Delete,
  PictureFilled,
  StarFilled
} from '@element-plus/icons-vue'
import { adminApi } from '@/api/admin'

// State
const loading = ref(false)
const keyword = ref('')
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

// Fetch table data
async function fetchData() {
  loading.value = true
  try {
    const res = await adminApi.getMovies({
      page: pagination.page,
      pageSize: pagination.pageSize,
      keyword: keyword.value || undefined,
      auditStatus: auditStatus.value || undefined
    })
    tableData.value = res?.records ?? []
    total.value = res?.total ?? 0
  } catch (err: any) {
    ElMessage.error(err?.message || '加载电影列表失败')
    tableData.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

// Search
function handleSearch() {
  pagination.page = 1
  fetchData()
}

// Filter change
function handleFilterChange() {
  pagination.page = 1
  fetchData()
}

// Page change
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
    await adminApi.auditMovie(currentAuditRow.value.id, {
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
  ElMessage.info(`编辑电影: ${row.title} (ID: ${row.id}) - 路由跳转待实现`)
  // Could route to an edit page or open an edit dialog
}

// Delete
async function handleDelete(row: any) {
  try {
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
.admin-movies {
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

.genre-tag {
  margin-right: 4px;
  margin-bottom: 2px;
}

.rating-text {
  display: inline-flex;
  align-items: center;
  gap: 4px;
}

.image-placeholder {
  width: 56px;
  height: 78px;
  background: #f5f7fa;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #c0c4cc;
  font-size: 20px;
  border-radius: 4px;
}

.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
