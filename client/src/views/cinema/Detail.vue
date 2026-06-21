<template>
  <div class="cinema-detail-page">
    <div v-if="loading" class="loading-wrap"><el-skeleton animated :rows="8" /></div>
    <template v-else-if="cinema">
      <div class="cinema-header">
        <div class="header-info">
          <h1>{{ cinema.name }}</h1>
          <p class="address"><el-icon><Location /></el-icon> {{ cinema.address }}</p>
          <p class="phone" v-if="cinema.phone"><el-icon><Phone /></el-icon> {{ cinema.phone }}</p>
          <div class="tags">
            <el-tag v-for="t in cinema.tags" :key="t" size="small" effect="plain">{{ t }}</el-tag>
          </div>
        </div>
        <div class="header-poster">
          <el-image :src="cinema.poster" fit="cover" class="cinema-img">
            <template #error><div class="img-placeholder"><el-icon :size="48"><PictureFilled /></el-icon></div></template>
          </el-image>
        </div>
      </div>

      <div class="screenings-section">
        <h2><el-icon><VideoPlay /></el-icon> 今日排片</h2>
        <div v-if="screenings.length > 0">
          <div v-for="group in screeningGroups" :key="group.movieId" class="movie-screening-card">
            <div class="ms-left" @click="$router.push(`/movies/${group.movieId}`)">
              <el-image :src="group.coverUrl" fit="cover" class="ms-poster">
                <template #error><div class="img-placeholder-sm"><el-icon><PictureFilled /></el-icon></div></template>
              </el-image>
              <div class="ms-info">
                <h3>{{ group.movieTitle }}</h3>
                <p class="ms-meta">{{ group.genre || '' }} | {{ group.durationMinutes }}分钟</p>
                <p class="ms-rating"><el-rate :model-value="group.avgRating / 2" disabled text-color="#f7ba2a" show-score /></p>
              </div>
            </div>
            <div class="ms-times">
              <el-tag v-for="s in group.screenings" :key="s.id" type="primary" effect="plain" class="time-tag"
                @click="$router.push(`/booking/${s.id}`)">
                <div>{{ s.startTime?.substring(0, 5) }}</div>
                <div class="time-price">¥{{ s.baseTicketPrice || s.price }}</div>
              </el-tag>
            </div>
          </div>
        </div>
        <el-empty v-else description="暂无今日排片" />
      </div>
    </template>
    <el-empty v-else description="影院未找到" />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { Location, Phone, PictureFilled, VideoPlay } from '@element-plus/icons-vue'
import { cinemaApi, type Cinema } from '@/api/cinema'
import request from '@/api/request'

const route = useRoute()
const loading = ref(true)
const cinema = ref<Cinema | null>(null)
const screenings = ref<any[]>([])
const moviesMap = ref<Record<number, any>>({})

onMounted(async () => {
  try {
    const id = Number(route.params.id)
    const res = await cinemaApi.getCinemaDetail(id)
    cinema.value = res as any
    // Load today's screenings via public API
    const today = new Date().toISOString().split('T')[0]
    const scrRes: any = await request.get('/public/screenings', { params: { date: today, size: 200 } })
    const all: any[] = scrRes.records || scrRes.list || []
    screenings.value = all.filter((s: any) => s.cinemaId === id)
    // Load movie info
    for (const s of screenings.value) {
      if (!moviesMap.value[s.movieId]) {
        try {
          const mRes: any = await request.get(`/public/movies/${s.movieId}`)
          moviesMap.value[s.movieId] = mRes
        } catch { moviesMap.value[s.movieId] = { title: '未知电影' } }
      }
    }
  } catch { cinema.value = null } finally { loading.value = false }
})

const screeningGroups = computed(() => {
  const map = new Map<number, any>()
  for (const s of screenings.value) {
    if (!map.has(s.movieId)) {
      const m = moviesMap.value[s.movieId] || {}
      map.set(s.movieId, {
        movieId: s.movieId,
        movieTitle: m.title || '未知电影',
        coverUrl: m.coverUrl || '',
        genre: (m.genre || []).join('/'),
        durationMinutes: m.durationMinutes || 0,
        avgRating: m.avgRating || 0,
        screenings: []
      })
    }
    map.get(s.movieId).screenings.push(s)
  }
  return [...map.values()]
})
</script>

<style lang="scss" scoped>
.cinema-detail-page { max-width: 1200px; margin: 0 auto; padding: 24px 20px; }
.loading-wrap { padding: 40px; }
.cinema-header { display: flex; gap: 24px; background: #fff; border-radius: 12px; padding: 24px; margin-bottom: 24px; }
.header-info { flex: 1; h1 { font-size: 24px; margin: 0 0 8px; } .address, .phone { color: #666; display: flex; align-items: center; gap: 4px; margin: 4px 0; } .tags { display: flex; gap: 8px; margin-top: 12px; flex-wrap: wrap; } }
.header-poster { width: 200px; height: 140px; border-radius: 8px; overflow: hidden; .cinema-img { width: 100%; height: 100%; } .img-placeholder { width: 100%; height: 100%; background: #f5f5f5; display: flex; align-items: center; justify-content: center; } }
.screenings-section { background: #fff; border-radius: 12px; padding: 24px; h2 { display: flex; align-items: center; gap: 8px; margin: 0 0 16px; } }
.movie-screening-card { display: flex; align-items: center; padding: 16px 0; border-bottom: 1px solid #f0f0f0; gap: 16px; }
.ms-left { display: flex; gap: 12px; cursor: pointer; flex: 1; min-width: 0; }
.ms-poster { width: 80px; height: 110px; border-radius: 6px; flex-shrink: 0; }
.ms-info { h3 { margin: 0 0 4px; font-size: 16px; } .ms-meta { color: #999; font-size: 13px; margin: 0 0 4px; } .ms-rating { :deep(.el-rate) { height: 20px; } } }
.ms-times { display: flex; gap: 8px; flex-wrap: wrap; align-items: flex-start; }
.time-tag { cursor: pointer; padding: 8px 12px; height: auto; .time-price { font-size: 12px; color: #e6a23c; margin-top: 2px; } }
.img-placeholder-sm { width: 80px; height: 110px; background: #f5f5f5; display: flex; align-items: center; justify-content: center; border-radius: 6px; }
</style>
