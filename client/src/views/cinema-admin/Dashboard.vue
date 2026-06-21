<template>
  <div class="cinema-admin-dashboard">
    <h2 class="page-title">影院仪表盘</h2>
    <p class="page-subtitle">概览今日运营数据</p>

    <!-- Stats Cards -->
    <el-row :gutter="20" class="stats-row">
      <el-col :xs="12" :sm="6" v-for="card in statsCards" :key="card.label">
        <el-card shadow="hover" class="stat-card" :class="card.colorClass">
          <div class="stat-card-inner">
            <div class="stat-icon">
              <el-icon :size="28"><component :is="card.icon" /></el-icon>
            </div>
            <div class="stat-info">
              <div class="stat-value">{{ card.value }}</div>
              <div class="stat-label">{{ card.label }}</div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Quick Actions -->
    <el-row :gutter="20" class="quick-actions-row">
      <el-col :xs="24" :sm="12">
        <el-card shadow="hover" class="quick-action-card">
          <div class="quick-action-content" @click="$router.push('/cinema-admin/screenings')">
            <el-icon :size="40" color="#409eff"><VideoCamera /></el-icon>
            <span class="action-text">排片管理</span>
            <span class="action-desc">查看和安排放映场次</span>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12">
        <el-card shadow="hover" class="quick-action-card">
          <div class="quick-action-content" @click="$router.push('/cinema-admin/verify')">
            <el-icon :size="40" color="#67c23a"><Checked /></el-icon>
            <span class="action-text">验票入口</span>
            <span class="action-desc">扫码或输入订单号验票</span>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Today's Screenings -->
    <el-card shadow="hover" class="screenings-card">
      <template #header>
        <div class="card-header">
          <span class="card-header-title">今日放映列表</span>
          <el-tag type="info" size="small">{{ todayScreenings.length }} 场</el-tag>
        </div>
      </template>
      <el-table :data="todayScreenings" stripe style="width: 100%" v-loading="loading" empty-text="今日暂无放映场次">
        <el-table-column prop="movieTitle" label="影片名称" min-width="160">
          <template #default="{ row }">
            <div class="movie-cell">
              <el-image
                v-if="row.moviePoster"
                :src="row.moviePoster"
                class="movie-poster-thumb"
                fit="cover"
              >
                <template #error>
                  <div class="image-placeholder">
                    <el-icon :size="24"><VideoCamera /></el-icon>
                  </div>
                </template>
              </el-image>
              <span class="movie-title-text">{{ row.movieTitle }}</span>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="hallName" label="影厅" width="120" />
        <el-table-column label="放映时间" width="200">
          <template #default="{ row }">
            <span>{{ formatTime(row.startTime) }} - {{ formatEndTime(row.endTime) }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="language" label="版本" width="100" />
        <el-table-column label="票价" width="100">
          <template #default="{ row }">
            <span class="price">¥{{ row.price }}</span>
          </template>
        </el-table-column>
        <el-table-column label="座位" width="120">
          <template #default="{ row }">
            <span>{{ row.soldSeats ?? 0 }}/{{ row.totalSeats }}</span>
          </template>
        </el-table-column>
        <el-table-column label="上座率" width="100">
          <template #default="{ row }">
            <el-progress
              :percentage="getOccupancy(row)"
              :stroke-width="8"
              :show-text="false"
              :color="progressColor(row)"
            />
            <span class="occupancy-text">{{ getOccupancy(row) }}%</span>
          </template>
        </el-table-column>
        <el-table-column label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="statusTagType(row.status)" size="small">
              {{ statusLabel(row.status) }}
            </el-tag>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  Tickets,
  Money,
  TrendCharts,
  Postcard,
  VideoCamera,
  Checked,
} from '@element-plus/icons-vue'
import { cinemaAdminApi, type ScreeningAdmin } from '@/api/cinema-admin'

const router = useRouter()
const loading = ref(false)
const todayScreenings = ref<ScreeningAdmin[]>([])

const dashboardData = ref({
  todayOrderCount: 0,
  todayRevenue: 0,
  occupancyRate: 0,
  pendingVerifyCount: 0,
})

const statsCards = computed(() => [
  {
    label: '今日订单数',
    value: dashboardData.value.todayOrderCount,
    icon: Tickets,
    colorClass: 'card-blue',
  },
  {
    label: '今日收入',
    value: `¥${dashboardData.value.todayRevenue.toFixed(2)}`,
    icon: Money,
    colorClass: 'card-green',
  },
  {
    label: '上座率',
    value: `${dashboardData.value.occupancyRate}%`,
    icon: TrendCharts,
    colorClass: 'card-orange',
  },
  {
    label: '待验票数',
    value: dashboardData.value.pendingVerifyCount,
    icon: Postcard,
    colorClass: 'card-purple',
  },
])

function formatTime(time: string) {
  if (!time) return ''
  return time.slice(11, 16)
}

function formatEndTime(time: string) {
  if (!time) return ''
  return time.slice(11, 16)
}

function getOccupancy(row: ScreeningAdmin) {
  if (!row.totalSeats || row.totalSeats === 0) return 0
  return Math.round(((row.soldSeats ?? 0) / row.totalSeats) * 100)
}

function progressColor(row: ScreeningAdmin) {
  const rate = getOccupancy(row)
  if (rate >= 80) return '#67c23a'
  if (rate >= 50) return '#409eff'
  return '#e6a23c'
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

async function fetchDashboard() {
  loading.value = true
  try {
    const data: any = await cinemaAdminApi.getDashboard()
    dashboardData.value = {
      todayOrderCount: data.todayOrderCount ?? 0,
      todayRevenue: data.todayRevenue ?? 0,
      occupancyRate: data.occupancyRate ?? 0,
      pendingVerifyCount: data.pendingVerifyCount ?? 0,
    }
    todayScreenings.value = data.todayScreenings ?? []
  } catch {
    ElMessage.error('获取仪表盘数据失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchDashboard()
})
</script>

<style lang="scss" scoped>
.cinema-admin-dashboard {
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

.stats-row {
  margin-bottom: 20px;
}

.stat-card {
  margin-bottom: 16px;
  border-radius: 12px;
  transition: transform 0.2s;

  &:hover {
    transform: translateY(-2px);
  }

  &.card-blue {
    border-left: 4px solid #409eff;
    .stat-icon { color: #409eff; background: #ecf5ff; }
  }
  &.card-green {
    border-left: 4px solid #67c23a;
    .stat-icon { color: #67c23a; background: #f0f9eb; }
  }
  &.card-orange {
    border-left: 4px solid #e6a23c;
    .stat-icon { color: #e6a23c; background: #fdf6ec; }
  }
  &.card-purple {
    border-left: 4px solid #7b5cfc;
    .stat-icon { color: #7b5cfc; background: #f3f0ff; }
  }
}

.stat-card-inner {
  display: flex;
  align-items: center;
  gap: 16px;
}

.stat-icon {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.stat-info {
  min-width: 0;
}

.stat-value {
  font-size: 24px;
  font-weight: 700;
  color: #303133;
  line-height: 1.2;
}

.stat-label {
  font-size: 13px;
  color: #909399;
  margin-top: 4px;
}

.quick-actions-row {
  margin-bottom: 20px;
}

.quick-action-card {
  margin-bottom: 16px;
  border-radius: 12px;
}

.quick-action-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 16px 0;
  cursor: pointer;
  transition: transform 0.2s;

  &:hover {
    transform: scale(1.02);
  }

  .action-text {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
    margin-top: 12px;
  }

  .action-desc {
    font-size: 13px;
    color: #909399;
    margin-top: 4px;
  }
}

.screenings-card {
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

.movie-cell {
  display: flex;
  align-items: center;
  gap: 10px;
}

.movie-poster-thumb {
  width: 36px;
  height: 48px;
  border-radius: 4px;
  flex-shrink: 0;
}

.image-placeholder {
  width: 36px;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f5f7fa;
  color: #c0c4cc;
  border-radius: 4px;
}

.movie-title-text {
  font-weight: 500;
}

.price {
  color: #f56c6c;
  font-weight: 600;
}

.occupancy-text {
  display: inline-block;
  margin-left: 8px;
  font-size: 12px;
  color: #909399;
}
</style>
