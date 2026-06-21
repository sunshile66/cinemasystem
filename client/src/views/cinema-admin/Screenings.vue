<template>
  <div class="screenings-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">排片管理</h2>
        <p class="page-subtitle">管理电影放映场次</p>
      </div>
      <div class="header-actions">
        <el-button @click="openBatchDialog">
          <el-icon><Operation /></el-icon>
          批量排片
        </el-button>
        <el-button type="primary" @click="openAddDialog">
          <el-icon><Plus /></el-icon>
          添加场次
        </el-button>
      </div>
    </div>

    <!-- Date Picker -->
    <el-card shadow="hover" class="date-card">
      <div class="date-section">
        <div class="date-nav">
          <el-button :icon="ArrowLeft" circle @click="changeDate(-1)" />
          <el-date-picker
            v-model="selectedDate"
            type="date"
            placeholder="选择日期"
            format="YYYY/MM/DD"
            value-format="YYYY-MM-DD"
            :clearable="false"
            @change="fetchScreenings"
          />
          <el-button :icon="ArrowRight" circle @click="changeDate(1)" />
          <el-button @click="selectedDate = today(); fetchScreenings()">今天</el-button>
        </div>
        <span class="date-count">{{ screenings.length }} 场</span>
      </div>
    </el-card>

    <!-- Screening List -->
    <div v-loading="loading" class="screening-list">
      <el-empty v-if="!loading && screenings.length === 0" description="该日期暂无排片" />

      <el-card
        v-for="screening in screenings"
        :key="screening.id"
        shadow="hover"
        class="screening-card"
      >
        <div class="screening-card-layout">
          <!-- Poster -->
          <div class="screening-poster" v-if="screening.moviePoster">
            <el-image :src="screening.moviePoster" fit="cover" class="poster-img">
              <template #error>
                <div class="poster-placeholder">
                  <el-icon :size="28"><VideoCamera /></el-icon>
                </div>
              </template>
            </el-image>
          </div>

          <!-- Info -->
          <div class="screening-info">
            <h3 class="screening-movie-name">{{ screening.movieTitle }}</h3>
            <div class="screening-meta">
              <span class="meta-item">
                <el-icon><House /></el-icon>
                {{ screening.hallName }}
              </span>
              <span class="meta-item">
                <el-icon><Clock /></el-icon>
                {{ formatTime(screening.startTime) }} - {{ formatTime(screening.endTime) }}
              </span>
              <span class="meta-item">
                <el-icon><Tickets /></el-icon>
                {{ screening.language }}
              </span>
            </div>
          </div>

          <!-- Price & Seats -->
          <div class="screening-stats">
            <div class="stat-price">
              <span class="price-label">票价</span>
              <span class="price-value">¥{{ screening.price }}</span>
            </div>
            <div class="stat-seats">
              <span class="seats-label">座位</span>
              <span class="seats-value">
                <strong>{{ screening.availableSeats }}</strong> / {{ screening.totalSeats }}
              </span>
              <el-progress
                :percentage="getOccupancy(screening)"
                :stroke-width="6"
                :show-text="false"
                :color="progressColor(screening)"
                style="width: 80px"
              />
            </div>
          </div>

          <!-- Status & Actions -->
          <div class="screening-actions">
            <el-tag :type="statusTagType(screening.status)" size="small" effect="plain">
              {{ statusLabel(screening.status) }}
            </el-tag>
            <el-button text type="danger" size="small" @click="handleDelete(screening)">
              <el-icon><Delete /></el-icon>
            </el-button>
          </div>
        </div>
      </el-card>
    </div>

    <!-- Add Screening Dialog -->
    <el-dialog
      v-model="addDialogVisible"
      title="添加场次"
      width="540px"
      :close-on-click-modal="false"
      destroy-on-close
    >
      <el-form
        ref="addFormRef"
        :model="addForm"
        :rules="addFormRules"
        label-width="80px"
        label-position="right"
      >
        <el-form-item label="影片" prop="movieId">
          <el-select v-model="addForm.movieId" placeholder="选择影片" style="width: 100%" filterable>
            <el-option
              v-for="m in movies"
              :key="m.id"
              :label="m.title"
              :value="m.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="影厅" prop="hallId">
          <el-select v-model="addForm.hallId" placeholder="选择影厅" style="width: 100%">
            <el-option
              v-for="h in halls"
              :key="h.id"
              :label="h.name"
              :value="h.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="日期" prop="date">
          <el-date-picker
            v-model="addForm.date"
            type="date"
            placeholder="选择日期"
            format="YYYY/MM/DD"
            value-format="YYYY-MM-DD"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="开始时间" prop="startTime">
          <el-time-picker
            v-model="addForm.startTime"
            placeholder="选择开始时间"
            format="HH:mm"
            value-format="HH:mm"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="票价(¥)" prop="price">
          <el-input-number
            v-model="addForm.price"
            :min="0"
            :precision="2"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="语言版本" prop="language">
          <el-select v-model="addForm.language" placeholder="选择语言版本" style="width: 100%">
            <el-option label="中文原声" value="中文原声" />
            <el-option label="中文配音" value="中文配音" />
            <el-option label="英文原声" value="英文原声" />
            <el-option label="英文中字" value="英文中字" />
            <el-option label="日文原声" value="日文原声" />
            <el-option label="日文中字" value="日文中字" />
            <el-option label="韩文原声" value="韩文原声" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="addDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="addSubmitting" @click="handleAddScreening">
          确认添加
        </el-button>
      </template>
    </el-dialog>

    <!-- Batch Create Dialog -->
    <el-dialog
      v-model="batchDialogVisible"
      title="批量排片"
      width="640px"
      :close-on-click-modal="false"
      destroy-on-close
    >
      <el-form
        ref="batchFormRef"
        :model="batchForm"
        :rules="batchFormRules"
        label-width="80px"
        label-position="right"
      >
        <el-form-item label="日期范围" prop="dateRange">
          <el-date-picker
            v-model="batchForm.dateRange"
            type="daterange"
            range-separator="至"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
            format="YYYY/MM/DD"
            value-format="YYYY-MM-DD"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="选择影厅" prop="hallIds">
          <el-select
            v-model="batchForm.hallIds"
            placeholder="选择影厅（可多选）"
            style="width: 100%"
            multiple
            collapse-tags
            collapse-tags-tooltip
          >
            <el-option v-for="h in halls" :key="h.id" :label="h.name" :value="h.id" />
          </el-select>
        </el-form-item>

        <el-form-item label="选择影片" prop="movieIds">
          <el-select
            v-model="batchForm.movieIds"
            placeholder="选择影片（可多选）"
            style="width: 100%"
            multiple
            filterable
            collapse-tags
            collapse-tags-tooltip
          >
            <el-option v-for="m in movies" :key="m.id" :label="m.title" :value="m.id" />
          </el-select>
        </el-form-item>

        <el-form-item label="时间段" prop="timeRange">
          <el-time-picker
            v-model="batchForm.timeRange"
            is-range
            range-separator="至"
            start-placeholder="最早时间"
            end-placeholder="最晚时间"
            format="HH:mm"
            value-format="HH:mm"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="场次间隔">
          <el-input-number
            v-model="batchForm.intervalMinutes"
            :min="90"
            :max="240"
            :step="10"
            style="width: 140px"
          />
          <span class="form-hint">分钟（含影片时长）</span>
        </el-form-item>

        <el-form-item label="票价(¥)" prop="price">
          <el-input-number
            v-model="batchForm.price"
            :min="0"
            :precision="2"
            style="width: 200px"
          />
        </el-form-item>

        <el-form-item label="语言版本" prop="language">
          <el-select v-model="batchForm.language" placeholder="选择语言版本" style="width: 100%">
            <el-option label="中文原声" value="中文原声" />
            <el-option label="中文配音" value="中文配音" />
            <el-option label="英文原声" value="英文原声" />
            <el-option label="英文中字" value="英文中字" />
            <el-option label="日文原声" value="日文原声" />
            <el-option label="日文中字" value="日文中字" />
            <el-option label="韩文原声" value="韩文原声" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="batchDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="batchSubmitting" @click="handleBatchCreate">
          生成排片
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox, type FormInstance, type FormRules } from 'element-plus'
import {
  ArrowLeft,
  ArrowRight,
  Plus,
  Operation,
  VideoCamera,
  House,
  Clock,
  Tickets,
  Delete,
} from '@element-plus/icons-vue'
import { cinemaAdminApi, type ScreeningAdmin, type Hall } from '@/api/cinema-admin'
import { movieApi, type Movie } from '@/api/movie'

const loading = ref(false)
const screenings = ref<ScreeningAdmin[]>([])
const halls = ref<Hall[]>([])
const movies = ref<Movie[]>([])

const selectedDate = ref(today())

// ---------- Add Screening ----------
const addDialogVisible = ref(false)
const addSubmitting = ref(false)
const addFormRef = ref<FormInstance>()

const addForm = reactive({
  movieId: null as number | null,
  hallId: null as number | null,
  date: today(),
  startTime: '10:00',
  price: 49.9,
  language: '中文原声',
})

const addFormRules: FormRules = {
  movieId: [{ required: true, message: '请选择影片', trigger: 'change' }],
  hallId: [{ required: true, message: '请选择影厅', trigger: 'change' }],
  date: [{ required: true, message: '请选择日期', trigger: 'change' }],
  startTime: [{ required: true, message: '请选择开始时间', trigger: 'change' }],
  price: [{ required: true, message: '请输入票价', trigger: 'blur' }],
  language: [{ required: true, message: '请选择语言版本', trigger: 'change' }],
}

// ---------- Batch Screening ----------
const batchDialogVisible = ref(false)
const batchSubmitting = ref(false)
const batchFormRef = ref<FormInstance>()

const batchForm = reactive({
  dateRange: [today(), today()] as string[],
  hallIds: [] as number[],
  movieIds: [] as number[],
  timeRange: ['09:00', '22:00'] as string[],
  intervalMinutes: 150,
  price: 49.9,
  language: '中文原声',
})

const batchFormRules: FormRules = {
  dateRange: [{ required: true, message: '请选择日期范围', trigger: 'change' }],
  hallIds: [{ required: true, message: '请选择至少一个影厅', trigger: 'change' }],
  movieIds: [{ required: true, message: '请选择至少一部影片', trigger: 'change' }],
  timeRange: [{ required: true, message: '请选择时间段', trigger: 'change' }],
  price: [{ required: true, message: '请输入票价', trigger: 'blur' }],
  language: [{ required: true, message: '请选择语言版本', trigger: 'change' }],
}

// ---------- Helpers ----------
function today(): string {
  const d = new Date()
  const yyyy = d.getFullYear()
  const mm = String(d.getMonth() + 1).padStart(2, '0')
  const dd = String(d.getDate()).padStart(2, '0')
  return `${yyyy}-${mm}-${dd}`
}

function formatTime(time: string) {
  if (!time) return ''
  return time.slice(11, 16)
}

function getOccupancy(row: ScreeningAdmin) {
  if (!row.totalSeats || row.totalSeats === 0) return 0
  const sold = row.totalSeats - (row.availableSeats ?? 0)
  return Math.round((sold / row.totalSeats) * 100)
}

function progressColor(row: ScreeningAdmin) {
  const rate = getOccupancy(row)
  if (rate >= 80) return '#f56c6c'
  if (rate >= 50) return '#e6a23c'
  return '#409eff'
}

function statusTagType(status: string) {
  switch (status) {
    case 'ON_SALE': return 'success'
    case 'SOLD_OUT': return 'danger'
    case 'CANCELLED': return 'info'
    case 'ENDED': return ''
    default: return 'info'
  }
}

function statusLabel(status: string) {
  switch (status) {
    case 'ON_SALE': return '热映中'
    case 'SOLD_OUT': return '已售罄'
    case 'CANCELLED': return '已取消'
    case 'ENDED': return '已结束'
    default: return status
  }
}

function changeDate(delta: number) {
  const d = new Date(selectedDate.value)
  d.setDate(d.getDate() + delta)
  selectedDate.value = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
  fetchScreenings()
}

// ---------- Add Screening ----------
function openAddDialog() {
  addForm.movieId = null
  addForm.hallId = null
  addForm.date = selectedDate.value
  addForm.startTime = '10:00'
  addForm.price = 49.9
  addForm.language = '中文原声'
  addDialogVisible.value = true
}

async function handleAddScreening() {
  const valid = await addFormRef.value?.validate().catch(() => false)
  if (!valid) return

  addSubmitting.value = true
  try {
    await cinemaAdminApi.createScreening({ ...addForm })
    ElMessage.success('场次添加成功')
    addDialogVisible.value = false
    await fetchScreenings()
  } catch {
    // Error handled by interceptor
  } finally {
    addSubmitting.value = false
  }
}

// ---------- Batch Create ----------
function openBatchDialog() {
  batchForm.dateRange = [selectedDate.value, selectedDate.value]
  batchForm.hallIds = []
  batchForm.movieIds = []
  batchForm.timeRange = ['09:00', '22:00']
  batchForm.intervalMinutes = 150
  batchForm.price = 49.9
  batchForm.language = '中文原声'
  batchDialogVisible.value = true
}

async function handleBatchCreate() {
  const valid = await batchFormRef.value?.validate().catch(() => false)
  if (!valid) return

  batchSubmitting.value = true
  try {
    const payload = {
      startDate: batchForm.dateRange[0],
      endDate: batchForm.dateRange[1],
      hallIds: batchForm.hallIds,
      movieIds: batchForm.movieIds,
      startTime: batchForm.timeRange[0],
      endTime: batchForm.timeRange[1],
      intervalMinutes: batchForm.intervalMinutes,
      price: batchForm.price,
      language: batchForm.language,
    }
    await cinemaAdminApi.batchCreateScreenings(payload)
    ElMessage.success('批量排片已生成')
    batchDialogVisible.value = false
    await fetchScreenings()
  } catch {
    // Error handled by interceptor
  } finally {
    batchSubmitting.value = false
  }
}

// ---------- Delete ----------
async function handleDelete(screening: ScreeningAdmin) {
  try {
    await ElMessageBox.confirm(
      `确定删除 "${screening.movieTitle}" 在 ${screening.hallName} 的场次？`,
      '确认删除',
      {
        confirmButtonText: '删除',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )
    await cinemaAdminApi.deleteScreening(screening.id)
    ElMessage.success('场次已删除')
    await fetchScreenings()
  } catch (err: any) {
    if (err !== 'cancel') {
      // Error handled by interceptor
    }
  }
}

// ---------- Data ----------
async function fetchScreenings() {
  loading.value = true
  try {
    const data: any = await cinemaAdminApi.getScreenings({ date: selectedDate.value })
    screenings.value = Array.isArray(data) ? data : (data?.records ?? [])
  } catch {
    ElMessage.error('获取排片数据失败')
  } finally {
    loading.value = false
  }
}

async function fetchHalls() {
  try {
    const data: any = await cinemaAdminApi.getHalls()
    halls.value = Array.isArray(data) ? data : (data?.records ?? [])
  } catch {
    // Silently fail for sub-resources
  }
}

async function fetchMovies() {
  try {
    const data: any = await movieApi.getMovies({ pageSize: 500, status: 'now-showing' })
    movies.value = data?.records ?? []
  } catch {
    // Silently fail for sub-resources
  }
}

onMounted(() => {
  fetchScreenings()
  fetchHalls()
  fetchMovies()
})
</script>

<style lang="scss" scoped>
.screenings-page {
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

.header-actions {
  display: flex;
  gap: 10px;
}

.date-card {
  border-radius: 12px;
  margin-bottom: 20px;
}

.date-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 12px;
}

.date-nav {
  display: flex;
  align-items: center;
  gap: 10px;
}

.date-count {
  font-size: 14px;
  color: #909399;
}

.screening-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.screening-card {
  border-radius: 12px;
}

.screening-card-layout {
  display: flex;
  align-items: center;
  gap: 20px;
}

.screening-poster {
  width: 70px;
  height: 96px;
  border-radius: 6px;
  overflow: hidden;
  flex-shrink: 0;

  .poster-img {
    width: 100%;
    height: 100%;
  }

  .poster-placeholder {
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f5f7fa;
    color: #c0c4cc;
  }
}

.screening-info {
  flex: 1;
  min-width: 0;

  .screening-movie-name {
    font-size: 16px;
    font-weight: 600;
    color: #303133;
    margin: 0 0 8px;
  }

  .screening-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 16px;
  }

  .meta-item {
    display: flex;
    align-items: center;
    gap: 4px;
    font-size: 13px;
    color: #606266;
  }
}

.screening-stats {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
  min-width: 120px;
}

.stat-price {
  text-align: right;

  .price-label {
    font-size: 12px;
    color: #909399;
    margin-right: 6px;
  }

  .price-value {
    font-size: 18px;
    font-weight: 700;
    color: #f56c6c;
  }
}

.stat-seats {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  gap: 6px;

  .seats-label {
    font-size: 12px;
    color: #909399;
  }

  .seats-value {
    font-size: 13px;
    color: #606266;
    min-width: 50px;
    text-align: right;

    strong {
      color: #409eff;
    }
  }
}

.screening-actions {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
}

.form-hint {
  font-size: 12px;
  color: #909399;
  margin-left: 8px;
}

@media (max-width: 768px) {
  .screening-card-layout {
    flex-wrap: wrap;
  }

  .screening-stats {
    width: 100%;
    flex-direction: row;
    justify-content: space-between;
  }
}
</style>
