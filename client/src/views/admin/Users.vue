<template>
  <div class="admin-users">
    <!-- Header -->
    <div class="page-header">
      <h2 class="page-title">用户管理</h2>
      <el-input
        v-model="keyword"
        placeholder="搜索昵称、邮箱、手机号..."
        clearable
        style="width: 280px"
        :prefix-icon="Search"
        @keyup.enter="handleSearch"
        @clear="handleSearch"
      />
    </div>

    <!-- Filters -->
    <div class="filter-bar">
      <el-select
        v-model="roleFilter"
        placeholder="全部角色"
        clearable
        style="width: 140px"
        @change="handleFilterChange"
      >
        <el-option label="普通用户" value="USER" />
        <el-option label="管理员" value="ADMIN" />
        <el-option label="影院管理员" value="CINEMA_ADMIN" />
      </el-select>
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
        <el-table-column label="头像" width="70" align="center">
          <template #default="{ row }">
            <el-avatar :size="40" :src="row.avatar">
              <el-icon :size="20"><UserFilled /></el-icon>
            </el-avatar>
          </template>
        </el-table-column>

        <el-table-column prop="nickname" label="昵称" min-width="120" show-overflow-tooltip />

        <el-table-column prop="email" label="邮箱" min-width="180" show-overflow-tooltip />

        <el-table-column prop="phone" label="手机" width="130" align="center">
          <template #default="{ row }">
            {{ row.phone || '未绑定' }}
          </template>
        </el-table-column>

        <el-table-column label="角色" width="120" align="center">
          <template #default="{ row }">
            <el-tag
              :type="roleTagType(row.role)"
              size="small"
              effect="plain"
            >
              {{ roleLabel(row.role) }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="状态" width="100" align="center">
          <template #default="{ row }">
            <el-tag
              :type="row.status === 'active' ? 'success' : 'danger'"
              size="small"
              effect="plain"
            >
              {{ row.status === 'active' ? '正常' : '封禁' }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="createdAt" label="注册时间" width="160" align="center" />

        <el-table-column label="操作" width="300" fixed="right" align="center">
          <template #default="{ row }">
            <template v-if="row.status === 'active'">
              <el-button type="danger" size="small" :icon="Lock" @click="handleStatus(row, 'ban')">
                封号
              </el-button>
            </template>
            <template v-else>
              <el-button type="success" size="small" :icon="Unlock" @click="handleStatus(row, 'unban')">
                解封
              </el-button>
            </template>
            <template v-if="row.muted">
              <el-button type="success" size="small" :icon="ChatLineSquare" @click="handleStatus(row, 'unmute')">
                解禁
              </el-button>
            </template>
            <template v-else>
              <el-button type="warning" size="small" :icon="MuteNotification" @click="handleStatus(row, 'mute')">
                禁言
              </el-button>
            </template>
            <el-button type="info" size="small" :icon="Edit" @click="handleEditRole(row)">
              编辑角色
            </el-button>
          </template>
        </el-table-column>

        <template #empty>
          <el-empty description="暂无用户数据" :image-size="120" />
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

    <!-- Edit Role Dialog -->
    <el-dialog
      v-model="roleDialogVisible"
      title="编辑用户角色"
      width="400px"
      :close-on-click-modal="false"
    >
      <el-form label-width="80px">
        <el-form-item label="当前角色">
          <el-tag :type="roleTagType(currentRoleRow?.role)" effect="plain">
            {{ roleLabel(currentRoleRow?.role) }}
          </el-tag>
        </el-form-item>
        <el-form-item label="新角色">
          <el-select v-model="selectedRole" placeholder="选择角色" style="width: 100%">
            <el-option label="普通用户" value="USER" />
            <el-option label="管理员" value="ADMIN" />
            <el-option label="影院管理员" value="CINEMA_ADMIN" />
          </el-select>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="roleDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="roleSubmitting" @click="submitRoleEdit">
          确认更新
        </el-button>
      </template>
    </el-dialog>

    <!-- Confirm Dialog for ban/mute actions -->
    <el-dialog
      v-model="statusDialogVisible"
      :title="statusDialogTitle"
      width="400px"
      :close-on-click-modal="false"
    >
      <p>{{ statusDialogMessage }}</p>
      <template #footer>
        <el-button @click="statusDialogVisible = false">取消</el-button>
        <el-button
          :type="statusAction === 'ban' || statusAction === 'mute' ? 'danger' : 'success'"
          :loading="statusSubmitting"
          @click="submitStatusChange"
        >
          确认
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage } from 'element-plus'
import {
  Search,
  Lock,
  Unlock,
  ChatLineSquare,
  MuteNotification,
  Edit,
  UserFilled
} from '@element-plus/icons-vue'
import { adminApi } from '@/api/admin'

// State
const loading = ref(false)
const keyword = ref('')
const roleFilter = ref('')
const tableData = ref<any[]>([])
const total = ref(0)
const pagination = reactive({ page: 1, pageSize: 10 })

// Status dialog
const statusDialogVisible = ref(false)
const statusAction = ref('')
const currentStatusRow = ref<any>(null)
const statusSubmitting = ref(false)

// Role dialog
const roleDialogVisible = ref(false)
const currentRoleRow = ref<any>(null)
const selectedRole = ref('')
const roleSubmitting = ref(false)

// Computed for status dialog
const statusDialogTitle = computed(() => {
  const map: Record<string, string> = {
    ban: '封禁用户',
    unban: '解封用户',
    mute: '禁言用户',
    unmute: '解除禁言'
  }
  return map[statusAction.value] || '操作确认'
})

const statusDialogMessage = computed(() => {
  const nickname = currentStatusRow.value?.nickname || '未知用户'
  const map: Record<string, string> = {
    ban: `确定要封禁用户「${nickname}」吗？封禁后该用户将无法登录。`,
    unban: `确定要解封用户「${nickname}」吗？`,
    mute: `确定要禁言用户「${nickname}」吗？禁言后该用户将无法发表评论。`,
    unmute: `确定要解除用户「${nickname}」的禁言吗？`
  }
  return map[statusAction.value] || '确认执行该操作？'
})

// Role helpers
function roleTagType(role: string) {
  const map: Record<string, string> = {
    USER: 'info',
    ADMIN: 'danger',
    CINEMA_ADMIN: 'warning'
  }
  return map[role] || 'info'
}

function roleLabel(role: string) {
  const map: Record<string, string> = {
    USER: '普通用户',
    ADMIN: '管理员',
    CINEMA_ADMIN: '影院管理员'
  }
  return map[role] || role
}

// Fetch data
async function fetchData() {
  loading.value = true
  try {
    const res = await adminApi.getUsers({
      page: pagination.page,
      pageSize: pagination.pageSize,
      keyword: keyword.value || undefined,
      role: roleFilter.value || undefined
    })
    tableData.value = res?.records ?? []
    total.value = res?.total ?? 0
  } catch (err: any) {
    ElMessage.error(err?.message || '加载用户列表失败')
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

// Status actions (ban/unban/mute/unmute)
function handleStatus(row: any, action: string) {
  currentStatusRow.value = row
  statusAction.value = action
  statusDialogVisible.value = true
}

async function submitStatusChange() {
  if (!currentStatusRow.value) return
  statusSubmitting.value = true
  try {
    const data: any = {}
    if (statusAction.value === 'ban') data.status = 'banned'
    else if (statusAction.value === 'unban') data.status = 'active'
    else if (statusAction.value === 'mute') data.muted = true
    else if (statusAction.value === 'unmute') data.muted = false

    await adminApi.updateUserStatus(currentStatusRow.value.id, data)

    const msgMap: Record<string, string> = {
      ban: '用户已封禁',
      unban: '用户已解封',
      mute: '用户已禁言',
      unmute: '已解除禁言'
    }
    ElMessage.success(msgMap[statusAction.value] || '操作成功')
    statusDialogVisible.value = false
    fetchData()
  } catch (err: any) {
    ElMessage.error(err?.message || '操作失败')
  } finally {
    statusSubmitting.value = false
  }
}

// Role edit
function handleEditRole(row: any) {
  currentRoleRow.value = row
  selectedRole.value = row.role
  roleDialogVisible.value = true
}

async function submitRoleEdit() {
  if (!currentRoleRow.value) return
  roleSubmitting.value = true
  try {
    await adminApi.updateUserStatus(currentRoleRow.value.id, {
      role: selectedRole.value
    })
    ElMessage.success('角色更新成功')
    roleDialogVisible.value = false
    fetchData()
  } catch (err: any) {
    ElMessage.error(err?.message || '操作失败')
  } finally {
    roleSubmitting.value = false
  }
}

onMounted(() => {
  fetchData()
})
</script>

<style lang="scss" scoped>
.admin-users {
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
