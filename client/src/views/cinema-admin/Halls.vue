<template>
  <div class="halls-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">影厅管理</h2>
        <p class="page-subtitle">管理影院的放映厅</p>
      </div>
      <el-button type="primary" @click="openAddDialog">
        <el-icon><Plus /></el-icon>
        添加影厅
      </el-button>
    </div>

    <!-- Hall Cards Grid -->
    <div v-loading="loading" class="hall-cards-grid">
      <el-empty v-if="!loading && halls.length === 0" description="暂无影厅，点击上方按钮添加" />

      <el-card
        v-for="hall in halls"
        :key="hall.id"
        shadow="hover"
        class="hall-card"
        @click="goToSeats(hall.id)"
      >
        <div class="hall-card-content">
          <div class="hall-card-top">
            <h3 class="hall-name">{{ hall.name }}</h3>
            <el-tag :type="hallTypeTag(hall.type)" size="small">{{ hall.type.toUpperCase() }}</el-tag>
          </div>

          <div class="hall-card-body">
            <div class="hall-stat">
              <el-icon :size="18"><User /></el-icon>
              <span>{{ hall.totalSeats }} 座位</span>
            </div>
            <div class="hall-stat">
              <el-icon :size="18"><Grid /></el-icon>
              <span>{{ hall.rows }} 排 x {{ hall.cols }} 列</span>
            </div>
          </div>

          <div class="hall-card-footer">
            <el-tag
              :type="hall.status === 'ACTIVE' ? 'success' : 'info'"
              size="small"
              effect="plain"
            >
              {{ hall.status === 'ACTIVE' ? '启用' : '停用' }}
            </el-tag>

            <div class="hall-card-actions" @click.stop>
              <el-button text type="primary" size="small" @click="openEditDialog(hall)">
                <el-icon><Edit /></el-icon>
                编辑
              </el-button>
              <el-button text type="danger" size="small" @click="handleDelete(hall)">
                <el-icon><Delete /></el-icon>
                删除
              </el-button>
            </div>
          </div>
        </div>
      </el-card>
    </div>

    <!-- Add/Edit Hall Dialog -->
    <el-dialog
      v-model="dialogVisible"
      :title="isEditing ? '编辑影厅' : '添加影厅'"
      width="520px"
      :close-on-click-modal="false"
      destroy-on-close
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="formRules"
        label-width="80px"
        label-position="right"
      >
        <el-form-item label="影厅名称" prop="name">
          <el-input v-model="form.name" placeholder="例如：1号厅、IMAX厅" maxlength="30" />
        </el-form-item>

        <el-form-item label="影厅类型" prop="type">
          <el-select v-model="form.type" placeholder="选择影厅类型" style="width: 100%">
            <el-option label="标准厅" value="STANDARD" />
            <el-option label="IMAX" value="IMAX" />
            <el-option label="3D" value="3D" />
            <el-option label="4DX" value="4DX" />
            <el-option label="VIP厅" value="VIP" />
          </el-select>
        </el-form-item>

        <el-form-item label="排数" prop="rows">
          <el-input-number v-model="form.rows" :min="1" :max="50" style="width: 100%" />
        </el-form-item>

        <el-form-item label="列数" prop="cols">
          <el-input-number v-model="form.cols" :min="1" :max="50" style="width: 100%" />
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio value="ACTIVE">启用</el-radio>
            <el-radio value="INACTIVE">停用</el-radio>
          </el-radio-group>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="submitting" @click="handleSubmit">
          {{ isEditing ? '保存更改' : '添加' }}
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox, type FormInstance, type FormRules } from 'element-plus'
import { Plus, User, Grid, Edit, Delete } from '@element-plus/icons-vue'
import { cinemaAdminApi, type Hall } from '@/api/cinema-admin'

const router = useRouter()
const loading = ref(false)
const halls = ref<Hall[]>([])
const dialogVisible = ref(false)
const isEditing = ref(false)
const editingId = ref<number | null>(null)
const submitting = ref(false)
const formRef = ref<FormInstance>()

const form = reactive({
  name: '',
  type: 'STANDARD',
  rows: 10,
  cols: 10,
  status: 'ACTIVE',
})

const formRules: FormRules = {
  name: [
    { required: true, message: '请输入影厅名称', trigger: 'blur' },
    { min: 1, max: 30, message: '名称长度在1-30个字符', trigger: 'blur' },
  ],
  type: [{ required: true, message: '请选择影厅类型', trigger: 'change' }],
  rows: [{ required: true, message: '请输入排数', trigger: 'blur' }],
  cols: [{ required: true, message: '请输入列数', trigger: 'blur' }],
  status: [{ required: true, message: '请选择状态', trigger: 'change' }],
}

function hallTypeTag(type: string) {
  switch (type) {
    case 'IMAX': return 'danger'
    case '3D': return 'warning'
    case '4DX': return 'success'
    case 'VIP': return ''
    default: return 'info'
  }
}

function resetForm() {
  form.name = ''
  form.type = 'STANDARD'
  form.rows = 10
  form.cols = 10
  form.status = 'ACTIVE'
  editingId.value = null
  isEditing.value = false
  formRef.value?.resetFields()
}

function openAddDialog() {
  resetForm()
  dialogVisible.value = true
}

function openEditDialog(hall: Hall) {
  isEditing.value = true
  editingId.value = hall.id
  form.name = hall.name
  form.type = hall.type
  form.rows = hall.rows
  form.cols = hall.cols
  form.status = hall.status
  dialogVisible.value = true
}

async function handleSubmit() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return

  submitting.value = true
  try {
    if (isEditing.value && editingId.value) {
      await cinemaAdminApi.updateHall(editingId.value, { ...form })
      ElMessage.success('影厅信息已更新')
    } else {
      await cinemaAdminApi.createHall({ ...form })
      ElMessage.success('影厅添加成功')
    }
    dialogVisible.value = false
    await fetchHalls()
  } catch {
    // Error handled by interceptor
  } finally {
    submitting.value = false
  }
}

async function handleDelete(hall: Hall) {
  try {
    await ElMessageBox.confirm(
      `确定要删除影厅 "${hall.name}" 吗？删除后不可恢复。`,
      '确认删除',
      {
        confirmButtonText: '删除',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )
    await cinemaAdminApi.deleteHall(hall.id)
    ElMessage.success('影厅已删除')
    await fetchHalls()
  } catch (err: any) {
    if (err !== 'cancel') {
      // Error handled by interceptor
    }
  }
}

function goToSeats(hallId: number) {
  router.push(`/cinema-admin/halls/${hallId}/seats`)
}

async function fetchHalls() {
  loading.value = true
  try {
    const data: any = await cinemaAdminApi.getHalls()
    halls.value = Array.isArray(data) ? data : (data?.records ?? [])
  } catch {
    ElMessage.error('获取影厅列表失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchHalls()
})
</script>

<style lang="scss" scoped>
.halls-page {
  padding: 24px;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 24px;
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
  margin: 0;
}

.hall-cards-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 20px;
}

.hall-card {
  border-radius: 12px;
  cursor: pointer;
  transition: transform 0.2s, box-shadow 0.2s;

  &:hover {
    transform: translateY(-2px);
  }
}

.hall-card-content {
  .hall-card-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 16px;
  }

  .hall-name {
    font-size: 17px;
    font-weight: 600;
    color: #303133;
    margin: 0;
  }
}

.hall-card-body {
  display: flex;
  gap: 24px;
  margin-bottom: 16px;
}

.hall-stat {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #606266;
}

.hall-card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 12px;
  border-top: 1px solid #ebeef5;
}

.hall-card-actions {
  display: flex;
  gap: 4px;
}
</style>
