<template>
  <div class="seats-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">座位管理 - {{ hallName }}</h2>
        <p class="page-subtitle">点击座位切换状态，悬停查看详情</p>
      </div>
      <div class="header-actions">
        <el-button @click="$router.push('/cinema-admin/halls')">
          <el-icon><ArrowLeft /></el-icon>
          返回影厅列表
        </el-button>
        <el-button type="primary" :loading="saving" @click="handleSave">
          <el-icon><Check /></el-icon>
          保存布局
        </el-button>
      </div>
    </div>

    <!-- Legend -->
    <el-card shadow="hover" class="legend-card">
      <div class="legend-items">
        <div class="legend-item">
          <span class="legend-dot dot-available"></span>
          <span>可用</span>
        </div>
        <div class="legend-item">
          <span class="legend-dot dot-maintenance"></span>
          <span>维修中</span>
        </div>
        <div class="legend-item">
          <span class="legend-dot dot-disabled"></span>
          <span>停用</span>
        </div>
        <div class="legend-separator"></div>
        <div class="legend-item">
          <span class="legend-tag tag-standard">标准</span>
          <span>普通座</span>
        </div>
        <div class="legend-item">
          <span class="legend-tag tag-couple">情侣</span>
          <span>情侣座</span>
        </div>
        <div class="legend-item">
          <span class="legend-tag tag-vip">VIP</span>
          <span>VIP座</span>
        </div>
        <div class="legend-item">
          <span class="legend-tag tag-accessible">无障碍</span>
          <span>无障碍</span>
        </div>
        <div class="legend-item">
          <span class="legend-tag tag-recliner">躺椅</span>
          <span>躺椅</span>
        </div>
      </div>
    </el-card>

    <!-- Seat Editor -->
    <el-card shadow="hover" class="seat-editor-card" v-loading="loading">
      <template #header>
        <div class="card-header">
          <span class="card-header-title">影厅布局</span>
          <div class="card-header-actions">
            <el-button size="small" @click="selectAllStatus(0)">全部设为可用</el-button>
            <el-button size="small" type="warning" plain @click="openBatchEditDialog">批量编辑</el-button>
          </div>
        </div>
      </template>

      <el-empty v-if="!loading && seats.length === 0" description="暂无座位数据，请先设置影厅行列数" />

      <div v-else class="seat-grid-wrapper">
        <div class="screen-indicator">
          <span>银 幕</span>
        </div>

        <div
          v-for="row in rows"
          :key="row"
          class="seat-row"
        >
          <span class="row-label">{{ rowLabel(row) }}</span>
          <div class="seat-cells">
            <div
              v-for="col in cols"
              :key="col"
              class="seat-cell"
              :class="seatClass(row, col)"
              :title="seatTooltip(row, col)"
              @click="toggleSeatStatus(row, col)"
              @contextmenu.prevent="openSeatDetail(row, col)"
            >
              <span class="seat-label">{{ getSeatLabel(row, col) }}</span>
              <span class="seat-type-dot" :class="seatTypeDotClass(row, col)"></span>
            </div>
          </div>
        </div>
      </div>
    </el-card>

    <!-- Seat Detail Dialog -->
    <el-dialog
      v-model="detailDialogVisible"
      title="座位详情"
      width="360px"
    >
      <div v-if="selectedSeat" class="seat-detail">
        <p><strong>座位编号：</strong>{{ selectedSeat.rowLabel }}排{{ selectedSeat.colLabel }}座</p>
        <p><strong>当前位置：</strong>第 {{ selectedSeat.row }} 排，第 {{ selectedSeat.col }} 列</p>

        <el-form label-width="80px" class="seat-edit-form">
          <el-form-item label="座位状态">
            <el-radio-group v-model="selectedSeat.status" @change="onSeatDetailChange">
              <el-radio :value="0">可用</el-radio>
              <el-radio :value="1">维修中</el-radio>
              <el-radio :value="2">停用</el-radio>
            </el-radio-group>
          </el-form-item>
          <el-form-item label="座位类型">
            <el-select
              v-model="selectedSeat.type"
              style="width: 200px"
              @change="onSeatDetailChange"
            >
              <el-option label="标准座" :value="0" />
              <el-option label="情侣座" :value="1" />
              <el-option label="VIP座" :value="2" />
              <el-option label="无障碍座" :value="3" />
              <el-option label="躺椅" :value="4" />
            </el-select>
          </el-form-item>
        </el-form>
      </div>
    </el-dialog>

    <!-- Batch Edit Dialog -->
    <el-dialog
      v-model="batchDialogVisible"
      title="批量编辑座位"
      width="420px"
    >
      <el-form label-width="80px">
        <el-form-item label="选择排数">
          <el-select
            v-model="batchTargetRows"
            multiple
            placeholder="留空表示全部排"
            style="width: 100%"
            collapse-tags
          >
            <el-option
              v-for="row in rows"
              :key="row"
              :label="rowLabel(row)"
              :value="row"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="设置状态">
          <el-select v-model="batchStatus" placeholder="留空表示不修改" clearable style="width: 100%">
            <el-option label="可用" :value="0" />
            <el-option label="维修中" :value="1" />
            <el-option label="停用" :value="2" />
          </el-select>
        </el-form-item>
        <el-form-item label="设置类型">
          <el-select v-model="batchType" placeholder="留空表示不修改" clearable style="width: 100%">
            <el-option label="标准座" :value="0" />
            <el-option label="情侣座" :value="1" />
            <el-option label="VIP座" :value="2" />
            <el-option label="无障碍座" :value="3" />
            <el-option label="躺椅" :value="4" />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="batchDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="applyBatchEdit">应用</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft, Check } from '@element-plus/icons-vue'
import { cinemaAdminApi, type SeatAdmin, type Hall } from '@/api/cinema-admin'

const route = useRoute()
const router = useRouter()

const loading = ref(false)
const saving = ref(false)
const hallName = ref('')
const seats = ref<SeatAdmin[]>([])
const hallInfo = ref<Hall | null>(null)

const detailDialogVisible = ref(false)
const selectedSeat = ref<SeatAdmin | null>(null)

const batchDialogVisible = ref(false)
const batchTargetRows = ref<number[]>([])
const batchStatus = ref<number | null>(null)
const batchType = ref<number | null>(null)

const hallId = computed(() => Number(route.params.id))

const rows = computed(() => {
  if (seats.value.length === 0) return 0
  return Math.max(...seats.value.map(s => s.row))
})

const cols = computed(() => {
  if (seats.value.length === 0) return 0
  return Math.max(...seats.value.map(s => s.col))
})

// Seat type constants
const typeNames = ['标准', '情侣', 'VIP', '无障碍', '躺椅']

function rowLabel(row: number): string {
  if (row <= 0) return ''
  return String.fromCharCode(64 + row)
}

function getSeat(row: number, col: number): SeatAdmin | undefined {
  return seats.value.find(s => s.row === row && s.col === col)
}

function getSeatLabel(row: number, col: number): string {
  const seat = getSeat(row, col)
  if (!seat) return ''
  return `${seat.colLabel}`
}

function seatClass(row: number, col: number) {
  const seat = getSeat(row, col)
  if (!seat) return 'seat-inactive'

  const classes: string[] = []

  // Status classes
  switch (seat.status) {
    case 0: classes.push('seat-available'); break
    case 1: classes.push('seat-maintenance'); break
    case 2: classes.push('seat-disabled'); break
    default: classes.push('seat-available')
  }

  // Type classes
  switch (seat.type) {
    case 1: classes.push('seat-type-couple'); break
    case 2: classes.push('seat-type-vip'); break
    case 3: classes.push('seat-type-accessible'); break
    case 4: classes.push('seat-type-recliner'); break
  }

  return classes
}

function seatTypeDotClass(row: number, col: number) {
  const seat = getSeat(row, col)
  if (!seat) return ''
  switch (seat.type) {
    case 1: return 'dot-couple'
    case 2: return 'dot-vip'
    case 3: return 'dot-accessible'
    case 4: return 'dot-recliner'
    default: return 'dot-standard'
  }
}

function seatTooltip(row: number, col: number): string {
  const seat = getSeat(row, col)
  if (!seat) return '无座位'
  const statusMap = ['可用', '维修中', '停用']
  return `${seat.rowLabel}排${seat.colLabel}座 - ${typeNames[seat.type]}座 - ${statusMap[seat.status] || '未知'}`
}

function toggleSeatStatus(row: number, col: number) {
  const seat = getSeat(row, col)
  if (!seat) return
  // Cycle: 0 (available) -> 1 (maintenance) -> 2 (disabled) -> 0
  seat.status = (seat.status + 1) % 3
}

function openSeatDetail(row: number, col: number) {
  const seat = getSeat(row, col)
  if (!seat) return
  selectedSeat.value = { ...seat }
  detailDialogVisible.value = true
}

function onSeatDetailChange() {
  if (!selectedSeat.value) return
  const seat = getSeat(selectedSeat.value.row, selectedSeat.value.col)
  if (seat) {
    seat.status = selectedSeat.value.status
    seat.type = selectedSeat.value.type
  }
}

function selectAllStatus(status: number) {
  seats.value.forEach(s => { s.status = status })
}

function openBatchEditDialog() {
  batchTargetRows.value = []
  batchStatus.value = null
  batchType.value = null
  batchDialogVisible.value = true
}

function applyBatchEdit() {
  const targetRowsSet = batchTargetRows.value.length > 0
    ? new Set(batchTargetRows.value)
    : null

  seats.value.forEach(seat => {
    if (targetRowsSet && !targetRowsSet.has(seat.row)) return
    if (batchStatus.value !== null && batchStatus.value !== undefined) {
      seat.status = batchStatus.value
    }
    if (batchType.value !== null && batchType.value !== undefined) {
      seat.type = batchType.value
    }
  })

  batchDialogVisible.value = false
  ElMessage.success('批量编辑已应用（需保存后生效）')
}

async function handleSave() {
  saving.value = true
  try {
    const seatsData = seats.value.map(s => ({
      id: s.id,
      row: s.row,
      col: s.col,
      rowLabel: s.rowLabel,
      colLabel: s.colLabel,
      type: s.type,
      status: s.status,
    }))

    await cinemaAdminApi.updateHallSeats(hallId.value, { seats: seatsData })
    ElMessage.success('座位布局保存成功')
  } catch {
    // Error handled by interceptor
  } finally {
    saving.value = false
  }
}

async function fetchSeats() {
  loading.value = true
  try {
    const data: any = await cinemaAdminApi.getHallSeats(hallId.value)
    if (data.seats) {
      seats.value = data.seats
    } else if (Array.isArray(data)) {
      seats.value = data
    }
    if (data.hall) {
      hallInfo.value = data.hall
      hallName.value = data.hall.name
    } else if (data.name) {
      hallName.value = data.name
    }
  } catch {
    ElMessage.error('获取座位数据失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchSeats()
})
</script>

<style lang="scss" scoped>
.seats-page {
  padding: 24px;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 20px;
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

.legend-card {
  border-radius: 12px;
  margin-bottom: 20px;
}

.legend-items {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
  align-items: center;
}

.legend-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #606266;
}

.legend-dot {
  width: 16px;
  height: 16px;
  border-radius: 4px;
  border: 1px solid #dcdfe6;

  &.dot-available { background: #e1f3d8; border-color: #b3e19d; }
  &.dot-maintenance { background: #faecd8; border-color: #f3d19e; }
  &.dot-disabled { background: #e9e9eb; border-color: #c8c9cc; }
}

.legend-tag {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  display: inline-block;

  &.tag-standard { background: #409eff; }
  &.tag-couple { background: #f56c6c; }
  &.tag-vip { background: #e6a23c; }
  &.tag-accessible { background: #67c23a; }
  &.tag-recliner { background: #7b5cfc; }
}

.legend-separator {
  width: 1px;
  height: 20px;
  background: #dcdfe6;
}

.seat-editor-card {
  border-radius: 12px;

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

.seat-grid-wrapper {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  overflow-x: auto;
  padding: 20px 0;
}

.screen-indicator {
  width: 70%;
  max-width: 600px;
  background: linear-gradient(180deg, #dcdfe6 0%, #f5f7fa 100%);
  border-radius: 4px;
  text-align: center;
  padding: 8px 0;
  margin-bottom: 24px;
  font-size: 14px;
  color: #909399;
  letter-spacing: 8px;
}

.seat-row {
  display: flex;
  align-items: center;
  gap: 8px;

  .row-label {
    width: 28px;
    text-align: center;
    font-size: 13px;
    font-weight: 600;
    color: #606266;
    flex-shrink: 0;
  }
}

.seat-cells {
  display: flex;
  gap: 4px;
  flex-wrap: nowrap;
}

.seat-cell {
  width: 32px;
  height: 32px;
  border-radius: 4px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  font-size: 11px;
  font-weight: 500;
  color: #606266;
  transition: all 0.15s;
  position: relative;
  border: 1px solid transparent;

  &:hover {
    transform: scale(1.1);
    z-index: 2;
  }

  &.seat-available {
    background: #e1f3d8;
    border-color: #b3e19d;
  }

  &.seat-maintenance {
    background: #faecd8;
    border-color: #f3d19e;
  }

  &.seat-disabled {
    background: #e9e9eb;
    border-color: #c8c9cc;
    color: #c0c4cc;
  }

  &.seat-type-couple {
    border-width: 2px;
    border-style: dashed;
    border-color: #f56c6c;
  }

  .seat-label {
    line-height: 1;
  }

  .seat-type-dot {
    width: 5px;
    height: 5px;
    border-radius: 50%;
    position: absolute;
    bottom: 2px;
    right: 2px;

    &.dot-standard { background: #409eff; }
    &.dot-couple { background: #f56c6c; }
    &.dot-vip { background: #e6a23c; }
    &.dot-accessible { background: #67c23a; }
    &.dot-recliner { background: #7b5cfc; }
  }
}

.seat-detail p {
  margin: 0 0 8px;
  font-size: 14px;
  color: #303133;
}

.seat-edit-form {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
}
</style>
