<template>
  <div class="admin-dashboard">
    <!-- Stats Cards Row -->
    <el-row :gutter="20" class="stats-row">
      <el-col :span="4" :xs="12" :sm="12" :md="4" v-for="card in statsCards" :key="card.label">
        <el-card shadow="hover" class="stat-card" :body-style="{ padding: '20px' }">
          <div class="stat-icon" :style="{ backgroundColor: card.bgColor }">
            <el-icon :size="24" :color="card.iconColor">
              <component :is="card.icon" />
            </el-icon>
          </div>
          <div class="stat-content">
            <div class="stat-label">{{ card.label }}</div>
            <div class="stat-value">{{ card.value }}</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Charts Row -->
    <el-row :gutter="20" class="charts-row">
      <!-- Pie Chart: Genre Distribution -->
      <el-col :span="8" :xs="24">
        <el-card shadow="hover" class="chart-card">
          <template #header>
            <div class="chart-header">
              <span>影片类型分布</span>
            </div>
          </template>
          <div v-loading="loading" class="chart-container">
            <div v-if="!loading && genreData.length === 0" class="chart-empty">
              <el-empty description="暂无数据" :image-size="80" />
            </div>
            <div ref="pieChartRef" class="chart-box"></div>
          </div>
        </el-card>
      </el-col>

      <!-- Line Chart: Sales Trend -->
      <el-col :span="16" :xs="24">
        <el-card shadow="hover" class="chart-card">
          <template #header>
            <div class="chart-header">
              <span>近30天销售额趋势</span>
            </div>
          </template>
          <div v-loading="loading" class="chart-container">
            <div v-if="!loading && salesTrendData.length === 0" class="chart-empty">
              <el-empty description="暂无数据" :image-size="80" />
            </div>
            <div ref="lineChartRef" class="chart-box"></div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Bar Chart: Top 10 Movies by Box Office -->
    <el-row :gutter="20" class="charts-row">
      <el-col :span="24">
        <el-card shadow="hover" class="chart-card">
          <template #header>
            <div class="chart-header">
              <span>热门电影 TOP10（按票房）</span>
            </div>
          </template>
          <div v-loading="loading" class="chart-container">
            <div v-if="!loading && topMoviesData.length === 0" class="chart-empty">
              <el-empty description="暂无数据" :image-size="80" />
            </div>
            <div ref="barChartRef" class="chart-box chart-box-tall"></div>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, nextTick, onBeforeUnmount } from 'vue'
import * as echarts from 'echarts'
import {
  UserFilled,
  VideoCameraFilled,
  OfficeBuilding,
  Tickets,
  Money
} from '@element-plus/icons-vue'
import { adminApi } from '@/api/admin'
import { ElMessage } from 'element-plus'

// Loading state
const loading = ref(false)

// Stats
const statsCards = ref([
  { label: '总用户数', value: 0, icon: UserFilled, iconColor: '#409eff', bgColor: 'rgba(64,158,255,0.1)' },
  { label: '总电影数', value: 0, icon: VideoCameraFilled, iconColor: '#67c23a', bgColor: 'rgba(103,194,58,0.1)' },
  { label: '总影院数', value: 0, icon: OfficeBuilding, iconColor: '#e6a23c', bgColor: 'rgba(230,162,60,0.1)' },
  { label: '今日订单数', value: 0, icon: Tickets, iconColor: '#f56c6c', bgColor: 'rgba(245,108,108,0.1)' },
  { label: '今日销售额', value: '¥0', icon: Money, iconColor: '#909399', bgColor: 'rgba(144,147,153,0.1)' }
])

// Chart data
const genreData = ref<{ name: string; value: number }[]>([])
const salesTrendData = ref<{ date: string; amount: number }[]>([])
const topMoviesData = ref<{ name: string; boxOffice: number }[]>([])

// Chart refs
const pieChartRef = ref<HTMLDivElement | null>(null)
const lineChartRef = ref<HTMLDivElement | null>(null)
const barChartRef = ref<HTMLDivElement | null>(null)

// Chart instances
let pieChart: echarts.ECharts | null = null
let lineChart: echarts.ECharts | null = null
let barChart: echarts.ECharts | null = null

// Window resize handler
function handleResize() {
  pieChart?.resize()
  lineChart?.resize()
  barChart?.resize()
}

// Init pie chart
function initPieChart() {
  if (!pieChartRef.value || genreData.value.length === 0) return
  if (pieChart) {
    pieChart.dispose()
  }
  pieChart = echarts.init(pieChartRef.value)
  pieChart.setOption({
    tooltip: {
      trigger: 'item',
      formatter: '{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      right: '5%',
      top: 'center',
      textStyle: { fontSize: 12 }
    },
    series: [{
      type: 'pie',
      radius: ['45%', '70%'],
      center: ['40%', '50%'],
      avoidLabelOverlap: false,
      itemStyle: {
        borderRadius: 6,
        borderColor: '#fff',
        borderWidth: 2
      },
      label: {
        show: false
      },
      emphasis: {
        label: {
          show: true,
          fontSize: 14,
          fontWeight: 'bold'
        }
      },
      data: genreData.value
    }],
    color: ['#409eff', '#67c23a', '#e6a23c', '#f56c6c', '#909399', '#36cfc9', '#597ef7', '#9254de', '#ff85c0', '#ffc069']
  })
}

// Init line chart
function initLineChart() {
  if (!lineChartRef.value || salesTrendData.value.length === 0) return
  if (lineChart) {
    lineChart.dispose()
  }
  lineChart = echarts.init(lineChartRef.value)
  lineChart.setOption({
    tooltip: {
      trigger: 'axis'
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: salesTrendData.value.map(d => d.date),
      axisLabel: {
        rotate: 45,
        fontSize: 10
      }
    },
    yAxis: {
      type: 'value',
      axisLabel: {
        formatter: '¥{value}'
      }
    },
    series: [{
      type: 'line',
      data: salesTrendData.value.map(d => d.amount),
      smooth: true,
      symbol: 'circle',
      symbolSize: 6,
      lineStyle: { width: 3 },
      areaStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: 'rgba(64,158,255,0.3)' },
          { offset: 1, color: 'rgba(64,158,255,0.02)' }
        ])
      },
      itemStyle: {
        color: '#409eff'
      }
    }]
  })
}

// Init bar chart
function initBarChart() {
  if (!barChartRef.value || topMoviesData.value.length === 0) return
  if (barChart) {
    barChart.dispose()
  }
  barChart = echarts.init(barChartRef.value)

  // Rotate for horizontal bar chart effect (top 10 fits better vertically with long names)
  const names = topMoviesData.value.map(d => d.name)
  const values = topMoviesData.value.map(d => d.boxOffice)

  barChart.setOption({
    tooltip: {
      trigger: 'axis',
      axisPointer: { type: 'shadow' },
      formatter: (params: any) => {
        const p = Array.isArray(params) ? params[0] : params
        return `${p.name}<br/>票房: ¥${(p.value / 10000).toFixed(0)}万`
      }
    },
    grid: {
      left: '3%',
      right: '8%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'value',
      axisLabel: {
        formatter: (v: number) => v >= 10000 ? `${(v / 10000).toFixed(0)}万` : `¥${v}`
      }
    },
    yAxis: {
      type: 'category',
      data: names.reverse(),
      inverse: false,
      axisLabel: {
        width: 120,
        overflow: 'truncate',
        fontSize: 11
      }
    },
    series: [{
      type: 'bar',
      data: values.reverse().map((v, i) => ({
        value: v,
        itemStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
            { offset: 0, color: '#409eff' },
            { offset: 1, color: '#36cfc9' }
          ]),
          borderRadius: [0, 4, 4, 0]
        }
      })),
      barWidth: 20,
      label: {
        show: true,
        position: 'right',
        formatter: (p: any) => `¥${(p.value / 10000).toFixed(0)}万`,
        fontSize: 11
      }
    }]
  })
}

// Init all charts
function initAllCharts() {
  initPieChart()
  initLineChart()
  initBarChart()
}

// Fetch dashboard data
async function fetchDashboard() {
  loading.value = true
  try {
    const res = await adminApi.getDashboard()

    // Update stats cards
    if (res) {
      statsCards.value[0].value = res.totalUsers ?? 0
      statsCards.value[1].value = res.totalMovies ?? 0
      statsCards.value[2].value = res.totalCinemas ?? 0
      statsCards.value[3].value = res.todayOrders ?? 0
      statsCards.value[4].value = res.todaySales != null ? `¥${Number(res.todaySales).toLocaleString()}` : '¥0'
    }

    // Genre distribution
    if (res?.genreDistribution && Array.isArray(res.genreDistribution)) {
      genreData.value = res.genreDistribution.map((g: any) => ({
        name: g.name || g.genre || '未知',
        value: g.count || g.value || 0
      }))
    }

    // Sales trend (last 30 days)
    if (res?.salesTrend && Array.isArray(res.salesTrend)) {
      salesTrendData.value = res.salesTrend.map((s: any) => ({
        date: s.date || s.day || '',
        amount: s.amount || s.sales || 0
      }))
    }

    // Top movies
    if (res?.topMovies && Array.isArray(res.topMovies)) {
      topMoviesData.value = res.topMovies.map((m: any) => ({
        name: m.title || m.name || '未知',
        boxOffice: m.boxOffice || m.totalBoxOffice || 0
      }))
    }

    await nextTick()
    initAllCharts()
  } catch (err: any) {
    ElMessage.error(err?.message || '加载仪表盘数据失败')
  } finally {
    loading.value = false
  }
}

onMounted(async () => {
  await fetchDashboard()
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  pieChart?.dispose()
  lineChart?.dispose()
  barChart?.dispose()
})
</script>

<style lang="scss" scoped>
.admin-dashboard {
  padding: 0;
}

.stats-row {
  margin-bottom: 20px;
}

.stat-card {
  cursor: default;

  :deep(.el-card__body) {
    display: flex;
    align-items: center;
    gap: 16px;
  }

  .stat-icon {
    width: 48px;
    height: 48px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
  }

  .stat-content {
    flex: 1;
    min-width: 0;
  }

  .stat-label {
    font-size: 13px;
    color: #909399;
    margin-bottom: 4px;
  }

  .stat-value {
    font-size: 22px;
    font-weight: 700;
    color: #303133;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
}

.charts-row {
  margin-bottom: 20px;
}

.chart-card {
  .chart-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-size: 16px;
    font-weight: 600;
    color: #303133;
  }
}

.chart-container {
  position: relative;
  min-height: 200px;
}

.chart-box {
  width: 100%;
  height: 320px;
}

.chart-box-tall {
  height: 400px;
}

.chart-empty {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 320px;
}
</style>
