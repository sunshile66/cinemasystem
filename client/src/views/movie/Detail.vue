<template>
  <div class="movie-detail-page">
    <!-- Loading state -->
    <div v-if="loading" class="loading-wrapper">
      <el-skeleton animated>
        <template #template>
          <div class="skeleton-detail">
            <el-skeleton-item variant="image" style="width: 300px; height: 400px" />
            <div class="skeleton-info">
              <el-skeleton-item variant="text" style="width: 60%" />
              <el-skeleton-item variant="text" style="width: 40%" />
              <el-skeleton-item variant="text" style="width: 80%" />
              <el-skeleton-item variant="text" style="width: 100%" />
              <el-skeleton-item variant="text" style="width: 100%" />
            </div>
          </div>
        </template>
      </el-skeleton>
    </div>

    <template v-else-if="movie">
      <!-- Backdrop banner with blur overlay -->
      <div
        class="backdrop"
        :style="{ backgroundImage: `url(${movie.backdropUrl || movie.coverUrl})` }"
      >
        <div class="backdrop-overlay"></div>
      </div>

      <div class="detail-content">
        <!-- Basic Info -->
        <div class="basic-info">
          <div class="poster-wrap">
            <el-image
              :src="movie.coverUrl"
              fit="cover"
              class="detail-poster"
            >
              <template #error>
                <div class="image-slot">
                  <el-icon :size="64"><PictureFilled /></el-icon>
                </div>
              </template>
            </el-image>
            <el-tag
              :type="statusTagType"
              class="status-tag"
            >
              {{ statusLabel }}
            </el-tag>
          </div>

          <div class="info-body">
            <h1 class="movie-title">{{ movie.title }}</h1>
            <p v-if="movie.titleEn" class="original-title">
              {{ movie.titleEn }}
            </p>

            <div class="meta-list">
              <div class="meta-item">
                <span class="label">类型</span>
                <span>
                  <el-tag
                    v-for="g in movie.genre"
                    :key="g"
                    size="small"
                    type="info"
                    effect="plain"
                    class="genre-tag"
                  >
                    {{ g }}
                  </el-tag>
                  <span v-if="!movie.genre?.length">暂无</span>
                </span>
              </div>
              <div class="meta-item">
                <span class="label">导演</span>
                <span>{{ movie.director || '暂无' }}</span>
              </div>
              <div class="meta-item">
                <span class="label">主演</span>
                <span>{{ movie.cast?.slice(0, 4).join('、') || '暂无' }}</span>
              </div>
              <div class="meta-item">
                <span class="label">时长</span>
                <span>{{ movie.durationMinutes ? movie.durationMinutes + '分钟' : '暂无' }}</span>
              </div>
              <div class="meta-item">
                <span class="label">语言</span>
                <span>{{ movie.language || '暂无' }}</span>
              </div>
              <div class="meta-item">
                <span class="label">上映日期</span>
                <span>{{ movie.releaseDate || '暂无' }}</span>
              </div>
            </div>

            <!-- Rating section -->
            <div class="rating-section">
              <div class="rating-main">
                <span class="score-number">{{ movie.avgRating?.toFixed(1) || '-' }}</span>
                <span class="score-max">/ 10</span>
                <div class="rating-stars">
                  <el-rate
                    :model-value="displayRating"
                    disabled
                    show-score
                    text-color="#f7ba2a"
                  />
                </div>
                <span class="rating-count">
                  {{ stats.ratingCount || movie.ratingCount || 0 }} 人评价
                </span>
              </div>
              <div class="rating-extra">
                <div class="extra-item">
                  <span class="extra-value">{{ stats.wantToSeeCount || movie.wantCount || 0 }}</span>
                  <span class="extra-label">想看</span>
                </div>
                <div class="extra-item">
                  <span class="extra-value">{{ stats.reviewCount || 0 }}</span>
                  <span class="extra-label">评论</span>
                </div>
              </div>
            </div>

            <!-- Action buttons -->
            <div class="action-buttons">
              <el-button
                type="primary"
                size="large"
                round
                :disabled="movie.status !== 'now-showing'"
                @click="scrollToScreenings"
              >
                <el-icon><Tickets /></el-icon>
                {{ movie.status === 'now-showing' ? '选座购票' : movie.status === 'coming-soon' ? '暂未上映' : '已下映' }}
              </el-button>
              <el-button
                size="large"
                round
                :type="wantToSeeActive ? '' : 'default'"
                :class="{ 'want-active': wantToSeeActive }"
                :loading="wantToSeeLoading"
                @click="toggleWantToSee"
              >
                <el-icon><StarFilled v-if="wantToSeeActive" /><Star v-else /></el-icon>
                {{ wantToSeeActive ? '已想看' : '想看' }}
                <span v-if="stats.wantToSeeCount">({{ stats.wantToSeeCount }})</span>
              </el-button>
              <el-button size="large" round @click="handleRate">
                <el-icon><Edit /></el-icon>
                评分
              </el-button>
              <el-button size="large" round @click="handleShare">
                <el-icon><Share /></el-icon>
                分享
              </el-button>
            </div>
          </div>
        </div>

        <!-- Tab panel: Synopsis | Cast & Crew | Media | Reviews -->
        <div class="tab-section">
          <el-tabs v-model="activeTab" type="card" class="detail-tabs">
            <el-tab-pane label="剧情简介" name="synopsis">
              <div class="tab-content synopsis-content">
                <p class="synopsis-text">{{ movie.synopsis || '暂无剧情简介' }}</p>
              </div>
            </el-tab-pane>

            <el-tab-pane label="演职人员" name="cast">
              <div class="tab-content">
                <div v-if="castLoading" class="tab-loading">
                  <el-skeleton :rows="3" animated />
                </div>
                <div v-else-if="castMembers.length > 0" class="cast-grid">
                  <div v-for="member in castMembers" :key="member.id" class="cast-card">
                    <el-avatar :size="80" :src="member.avatar" class="cast-avatar">
                      <el-icon :size="40"><UserFilled /></el-icon>
                    </el-avatar>
                    <div class="cast-name">{{ member.name }}</div>
                    <div v-if="member.nameEn" class="cast-name-en">{{ member.nameEn }}</div>
                    <div class="cast-role">{{ member.roleName || member.role }}</div>
                  </div>
                </div>
                <el-empty v-else description="暂无演职人员信息" :image-size="80" />
              </div>
            </el-tab-pane>

            <el-tab-pane label="精彩剧照" name="media">
              <div class="tab-content">
                <div v-if="mediaLoading" class="tab-loading">
                  <el-skeleton :rows="2" animated />
                </div>
                <div v-else-if="mediaItems.length > 0">
                  <!-- Trailers -->
                  <div v-if="videoItems.length > 0" class="media-section">
                    <h3 class="media-section-title">
                      <el-icon><VideoCamera /></el-icon> 预告片
                    </h3>
                    <div class="video-grid">
                      <div
                        v-for="video in videoItems"
                        :key="video.id"
                        class="video-card"
                      >
                        <div class="video-thumb" @click="playVideo(video.url)">
                          <el-image
                            :src="video.thumbnail || movie.coverUrl"
                            fit="cover"
                            class="thumb-img"
                          >
                            <template #error>
                              <div class="thumb-placeholder">
                                <el-icon :size="48"><VideoCamera /></el-icon>
                              </div>
                            </template>
                          </el-image>
                          <div class="play-overlay">
                            <el-icon :size="40"><VideoPlay /></el-icon>
                          </div>
                        </div>
                        <span v-if="video.title" class="video-title">{{ video.title }}</span>
                      </div>
                    </div>
                  </div>

                  <!-- Stills -->
                  <div v-if="imageItems.length > 0" class="media-section">
                    <h3 class="media-section-title">
                      <el-icon><Picture /></el-icon> 剧照
                    </h3>
                    <div class="gallery-grid">
                      <el-image
                        v-for="img in imageItems"
                        :key="img.id"
                        :src="img.url"
                        fit="cover"
                        class="gallery-item"
                        :preview-src-list="imageUrls"
                        :initial-index="imageItems.indexOf(img)"
                      >
                        <template #error>
                          <div class="thumb-placeholder">
                            <el-icon :size="32"><PictureFilled /></el-icon>
                          </div>
                        </template>
                      </el-image>
                    </div>
                  </div>

                  <!-- Legacy gallery fallback -->
                  <div v-if="!mediaItems.length && movie.gallery?.length" class="media-section">
                    <h3 class="media-section-title">
                      <el-icon><Picture /></el-icon> 剧照
                    </h3>
                    <div class="gallery-grid">
                      <el-image
                        v-for="(img, idx) in movie.gallery"
                        :key="idx"
                        :src="img"
                        fit="cover"
                        class="gallery-item"
                        :preview-src-list="movie.gallery"
                        :initial-index="idx"
                      >
                        <template #error>
                          <div class="thumb-placeholder">
                            <el-icon :size="32"><PictureFilled /></el-icon>
                          </div>
                        </template>
                      </el-image>
                    </div>
                  </div>
                </div>
                <el-empty v-else-if="!movie.gallery?.length" description="暂无剧照" :image-size="80" />
              </div>
            </el-tab-pane>

            <el-tab-pane :label="`影评 (${reviewTotal})`" name="reviews">
              <div class="tab-content">
                <div v-if="reviewsLoading" class="tab-loading">
                  <el-skeleton :rows="4" animated />
                </div>
                <div v-else-if="reviews.length > 0" class="review-list">
                  <div v-for="review in reviews" :key="review.id" class="review-card">
                    <div class="review-header">
                      <div class="review-user">
                        <el-avatar :size="40" :src="review.avatar" class="review-avatar">
                          {{ review.username?.charAt(0) }}
                        </el-avatar>
                        <div class="review-user-info">
                          <span class="review-username">{{ review.username }}</span>
                          <el-rate
                            v-model="review.displayRating"
                            disabled
                            size="small"
                            show-score
                            text-color="#f7ba2a"
                          />
                        </div>
                      </div>
                      <span class="review-date">{{ formatDate(review.createdAt) }}</span>
                    </div>
                    <p class="review-content">{{ review.content }}</p>
                    <div class="review-footer">
                      <el-button text size="small" type="primary">
                        <el-icon><StarFilled /></el-icon> {{ review.likeCount || 0 }}
                      </el-button>
                    </div>
                  </div>
                  <el-pagination
                    v-if="reviewTotal > reviewPageSize"
                    v-model:current-page="reviewPage"
                    :page-size="reviewPageSize"
                    :total="reviewTotal"
                    layout="prev, pager, next"
                    small
                    class="review-pagination"
                    @current-change="loadReviews"
                  />
                </div>
                <el-empty v-else description="暂无影评，快来发表第一条吧" :image-size="80" />
              </div>
            </el-tab-pane>
          </el-tabs>
        </div>

        <!-- Screening times section -->
        <div ref="screeningsRef" class="section-card screening-section">
          <h2 class="section-title">
            <el-icon><Clock /></el-icon>
            放映场次
          </h2>

          <!-- Date picker -->
          <div class="date-picker-row">
            <div
              v-for="d in dateList"
              :key="d.value"
              class="date-item"
              :class="{ active: d.value === selectedDate }"
              @click="selectDate(d.value)"
            >
              <div class="date-day">{{ d.day }}</div>
              <div class="date-label">{{ d.label }}</div>
            </div>
          </div>

          <!-- Cinema list with showtimes -->
          <div v-if="screeningsLoading" class="tab-loading">
            <el-skeleton :rows="3" animated />
          </div>
          <div v-else-if="groupedScreenings.length > 0" class="cinema-showtime-list">
            <div
              v-for="group in groupedScreenings"
              :key="group.cinemaId"
              class="cinema-showtime-card"
            >
              <div class="cinema-header">
                <div class="cinema-info">
                  <h4 class="cinema-name">{{ group.cinemaName }}</h4>
                  <p class="cinema-addr">
                    <el-icon><Location /></el-icon>
                    {{ group.cinemaAddress || '' }}
                  </p>
                </div>
                <el-tag v-if="group.minPrice" type="danger" size="small" effect="dark">
                  {{ group.minPrice }} 元起
                </el-tag>
              </div>
              <div class="showtime-grid">
                <el-tag
                  v-for="s in group.screenings"
                  :key="s.id"
                  :type="s.status === 'ON_SALE' ? '' : 'info'"
                  effect="plain"
                  class="showtime-tag"
                  :class="{
                    'is-soldout': s.status === 'SOLD_OUT',
                    'is-ended': s.status === 'ENDED' || s.status === 'CANCELLED'
                  }"
                  @click="goToSeatSelect(s)"
                >
                  <div class="showtime-time">{{ formatTime(s.startTime) }}</div>
                  <div class="showtime-extra">
                    <span class="showtime-lang">{{ (s as any).languageVersion || s.language || '' }}</span>
                    <span class="showtime-hall">{{ s.hallName || (s as any).hallName }}</span>
                  </div>
                  <div class="showtime-price">
                    <span class="price-symbol">¥</span>{{ (s as any).baseTicketPrice || s.price }}
                  </div>
                  <div v-if="s.status === 'SOLD_OUT'" class="soldout-overlay">售罄</div>
                </el-tag>
              </div>
            </div>
          </div>
          <el-empty v-else description="该日期暂无场次" :image-size="80" />
        </div>

        <!-- Trailer section (fallback) -->
        <div v-if="movie.trailerUrl && !mediaItems.length" class="section-card">
          <h2 class="section-title">
            <el-icon><VideoCamera /></el-icon>
            预告片
          </h2>
          <div class="trailer-wrapper">
            <video
              :src="movie.trailerUrl"
              controls
              class="trailer-video"
            >
              您的浏览器不支持视频播放
            </video>
          </div>
        </div>
      </div>

      <!-- Video player dialog -->
      <el-dialog
        v-model="videoDialogVisible"
        title="预告片"
        width="800px"
        destroy-on-close
        :close-on-click-modal="false"
      >
        <div class="video-dialog-wrapper">
          <video
            v-if="videoDialogVisible"
            :src="currentVideoUrl"
            controls
            autoplay
            class="dialog-video"
          >
            您的浏览器不支持视频播放
          </video>
        </div>
      </el-dialog>
    </template>

    <el-empty v-else description="电影未找到" :image-size="160" />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, reactive, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  PictureFilled,
  Tickets,
  StarFilled,
  Star,
  Share,
  Document,
  Picture,
  VideoCamera,
  VideoPlay,
  Clock,
  Edit,
  Location,
  UserFilled
} from '@element-plus/icons-vue'
import { movieApi, type Movie, type MovieStats, type CastMember, type MediaItem, type MovieReview } from '@/api/movie'
import { screeningApi, type Screening } from '@/api/screening'
import { interactionApi } from '@/api/interaction'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const movieId = computed(() => route.params.id as string)

// ---- State ----
const loading = ref(true)
const movie = ref<Movie | null>(null)
const activeTab = ref('synopsis')
const screeningsRef = ref<HTMLElement>()

// Stats
const stats = reactive<MovieStats>({
  rating: 0,
  ratingCount: 0,
  wantToSeeCount: 0,
  reviewCount: 0
})
const wantToSeeActive = ref(false)
const wantToSeeLoading = ref(false)
const wantToSeeActionId = ref<number | null>(null)

// Cast
const castLoading = ref(false)
const castMembers = ref<CastMember[]>([])

// Media
const mediaLoading = ref(false)
const mediaItems = ref<MediaItem[]>([])
const videoDialogVisible = ref(false)
const currentVideoUrl = ref('')

// Reviews
const reviewsLoading = ref(false)
const reviews = ref<(MovieReview & { displayRating: number })[]>([])
const reviewPage = ref(1)
const reviewPageSize = ref(5)
const reviewTotal = ref(0)

// Screenings
const screeningsLoading = ref(false)
const selectedDate = ref('')
const dateList = ref<{ value: string; day: string; label: string }[]>([])
const allScreenings = ref<Screening[]>([])

// ---- Computed ----
const displayRating = computed(() => {
  if (movie.value?.rating) {
    return movie.value.rating / 2
  }
  return 0
})

const statusLabel = computed(() => {
  switch (movie.value?.status) {
    case 'now-showing': return '热映中'
    case 'coming-soon': return '即将上映'
    case 'ENDED': return '已下映'
    default: return ''
  }
})

const statusTagType = computed(() => {
  switch (movie.value?.status) {
    case 'now-showing': return 'success'
    case 'coming-soon': return 'warning'
    default: return 'info'
  }
})

const videoItems = computed(() => mediaItems.value.filter(m => m.type === 'VIDEO'))
const imageItems = computed(() => mediaItems.value.filter(m => m.type === 'IMAGE'))
const imageUrls = computed(() => imageItems.value.map(i => i.url))

interface CinemaGroup {
  cinemaId: number
  cinemaName: string
  cinemaAddress: string
  minPrice: number
  screenings: Screening[]
}

const groupedScreenings = computed<CinemaGroup[]>(() => {
  const map = new Map<number, CinemaGroup>()
  for (const s of allScreenings.value) {
    const price = (s as any).baseTicketPrice || (s as any).price || 0
    if (!map.has(s.cinemaId)) {
      map.set(s.cinemaId, {
        cinemaId: s.cinemaId,
        cinemaName: (s as any).cinemaName || '未知影院',
        cinemaAddress: (s as any).cinemaAddress || '',
        minPrice: price,
        screenings: []
      })
    }
    const group = map.get(s.cinemaId)!
    if (price < group.minPrice) group.minPrice = price
    group.screenings.push(s)
  }
  return Array.from(map.values())
})

// ---- Methods ----
function formatTime(dateStr: string): string {
  if (!dateStr) return ''
  // Handle "HH:mm:ss" or "HH:mm" format directly
  if (/^\d{2}:\d{2}/.test(dateStr)) {
    return dateStr.substring(0, 5)
  }
  try {
    const date = new Date(dateStr)
    if (isNaN(date.getTime())) return dateStr
    return date.toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit' })
  } catch {
    return dateStr
  }
}

function formatDate(dateStr: string): string {
  if (!dateStr) return ''
  try {
    const date = new Date(dateStr)
    return date.toLocaleDateString('zh-CN', { year: 'numeric', month: '2-digit', day: '2-digit' })
  } catch {
    return dateStr
  }
}

function generateDateList() {
  const list: { value: string; day: string; label: string }[] = []
  const dayNames = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
  const today = new Date()
  for (let i = 0; i < 7; i++) {
    const d = new Date(today)
    d.setDate(today.getDate() + i)
    const value = d.toISOString().split('T')[0]
    const day = i === 0 ? '今天' : i === 1 ? '明天' : dayNames[d.getDay()]
    const label = `${d.getMonth() + 1}/${d.getDate()}`
    list.push({ value, day, label })
  }
  return list
}

async function loadMovie() {
  loading.value = true
  try {
    const data: any = await movieApi.getMovieDetail(movieId.value)
    movie.value = data
    // Use screenings from detail response
    if (data.screenings && data.screenings.length > 0) {
      allScreenings.value = data.screenings
    } else {
      loadScreenings()
    }
    await Promise.allSettled([
      loadStats(),
      loadCast(),
      loadMedia(),
      loadReviews()
    ])
  } catch {
    movie.value = null
  } finally {
    loading.value = false
  }
}

async function loadStats() {
  try {
    const s = await movieApi.getMovieStats(movieId.value)
    stats.rating = s.rating
    stats.ratingCount = s.ratingCount
    stats.wantToSeeCount = s.wantToSeeCount
    stats.reviewCount = s.reviewCount
  } catch {
    // Use movie data as fallback
  }
}

async function loadCast() {
  castLoading.value = true
  try {
    castMembers.value = await movieApi.getMovieCast(movieId.value)
  } catch {
    castMembers.value = []
  } finally {
    castLoading.value = false
  }
}

async function loadMedia() {
  mediaLoading.value = true
  try {
    mediaItems.value = await movieApi.getMovieMedia(movieId.value)
  } catch {
    mediaItems.value = []
  } finally {
    mediaLoading.value = false
  }
}

async function loadReviews() {
  reviewsLoading.value = true
  try {
    const res = await movieApi.getMovieReviews(movieId.value, {
      page: reviewPage.value,
      pageSize: reviewPageSize.value
    })
    reviews.value = (res.records || []).map(r => ({
      ...r,
      displayRating: r.rating / 2
    }))
    reviewTotal.value = res.total || 0
  } catch {
    reviews.value = []
    reviewTotal.value = 0
  } finally {
    reviewsLoading.value = false
  }
}

async function loadScreenings() {
  screeningsLoading.value = true
  try {
    const res = await screeningApi.getScreenings({
      movieId: Number(movieId.value),
      date: selectedDate.value
    })
    allScreenings.value = res.records || []
  } catch {
    allScreenings.value = []
  } finally {
    screeningsLoading.value = false
  }
}

async function toggleWantToSee() {
  if (!userStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }
  wantToSeeLoading.value = true
  try {
    if (wantToSeeActive.value && wantToSeeActionId.value) {
      await interactionApi.removeAction(wantToSeeActionId.value)
      wantToSeeActive.value = false
      wantToSeeActionId.value = null
      stats.wantToSeeCount = Math.max(0, stats.wantToSeeCount - 1)
      ElMessage.success('已取消想看')
    } else {
      const action = await interactionApi.addAction({
        targetType: 'MOVIE',
        targetId: Number(movieId.value),
        actionType: 'WANT_TO_SEE'
      })
      wantToSeeActive.value = true
      wantToSeeActionId.value = action.id
      stats.wantToSeeCount += 1
      ElMessage.success('已标记为想看')
    }
  } catch (err: any) {
    ElMessage.error(err?.message || '操作失败')
  } finally {
    wantToSeeLoading.value = false
  }
}

async function checkWantToSeeStatus() {
  if (!userStore.isLoggedIn) return
  try {
    const actions = await interactionApi.getUserActions({
      targetType: 'MOVIE',
      targetId: Number(movieId.value),
      actionType: 'WANT_TO_SEE'
    })
    if (actions.length > 0) {
      wantToSeeActive.value = true
      wantToSeeActionId.value = actions[0].id
    }
  } catch {
    // Ignore
  }
}

function handleRate() {
  if (!userStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }
  ElMessage.info('评分功能开发中')
}

function handleShare() {
  if (navigator.share) {
    navigator.share({
      title: movie.value?.title,
      url: window.location.href
    }).catch(() => {})
  } else {
    navigator.clipboard.writeText(window.location.href).then(() => {
      ElMessage.success('链接已复制到剪贴板')
    })
  }
}

function playVideo(url: string) {
  currentVideoUrl.value = url
  videoDialogVisible.value = true
}

function scrollToScreenings() {
  screeningsRef.value?.scrollIntoView({ behavior: 'smooth' })
  if (!allScreenings.value.length) {
    loadScreenings()
  }
}

function selectDate(date: string) {
  selectedDate.value = date
  loadScreenings()
}

function goToSeatSelect(screening: Screening) {
  if (screening.status === 'SOLD_OUT' || screening.status === 'ENDED' || screening.status === 'CANCELLED') {
    return
  }
  if (!userStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }
  router.push(`/booking/${screening.id}`)
}

// Lifecycle
onMounted(() => {
  dateList.value = generateDateList()
  selectedDate.value = dateList.value[0]?.value || ''
  loadMovie()
  loadScreenings()
  checkWantToSeeStatus()
})

watch(activeTab, (tab) => {
  if (tab === 'cast' && !castMembers.value.length && !castLoading.value) {
    loadCast()
  }
  if (tab === 'media' && !mediaItems.value.length && !mediaLoading.value) {
    loadMedia()
  }
  if (tab === 'reviews' && !reviews.value.length && !reviewsLoading.value) {
    loadReviews()
  }
})
</script>

<style lang="scss" scoped>
.movie-detail-page {
  margin: -20px;
}

.loading-wrapper {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;

  .skeleton-detail {
    display: flex;
    gap: 32px;
    .skeleton-info {
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 16px;
    }
  }
}

// Backdrop blur
.backdrop {
  position: relative;
  height: 360px;
  background-size: cover;
  background-position: center 20%;
  filter: blur(24px);
  transform: scale(1.1);

  .backdrop-overlay {
    position: absolute;
    inset: 0;
    background: linear-gradient(
      to bottom,
      rgba(0, 0, 0, 0.4) 0%,
      rgba(0, 0, 0, 0.55) 50%,
      rgba(0, 0, 0, 0.7) 100%
    );
  }
}

.detail-content {
  max-width: 1200px;
  margin: -180px auto 0;
  padding: 0 20px 48px;
  position: relative;
  z-index: 1;
}

// Basic Info
.basic-info {
  display: flex;
  gap: 36px;
  margin-bottom: 28px;

  @media (max-width: 768px) {
    flex-direction: column;
    align-items: center;
  }

  .poster-wrap {
    flex-shrink: 0;

    .detail-poster {
      width: 260px;
      height: 360px;
      border-radius: 8px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.35);
      display: block;
    }

    .image-slot {
      width: 260px;
      height: 360px;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #f0f2f5;
      border-radius: 8px;
      color: #c0c4cc;
    }

    .status-tag {
      margin-top: 12px;
      display: block;
      text-align: center;
      height: 28px;
      line-height: 28px;
      font-size: 14px;
    }
  }

  .info-body {
    flex: 1;
    color: #fff;

    .movie-title {
      font-size: 34px;
      font-weight: 700;
      margin: 0 0 4px;
      text-shadow: 0 2px 8px rgba(0, 0, 0, 0.4);
    }

    .original-title {
      font-size: 16px;
      color: rgba(255, 255, 255, 0.6);
      margin: 0 0 20px;
    }

    .meta-list {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-bottom: 20px;

      @media (max-width: 600px) {
        grid-template-columns: 1fr;
      }

      .meta-item {
        font-size: 14px;
        display: flex;
        align-items: flex-start;
        gap: 8px;

        .label {
          display: inline-block;
          min-width: 56px;
          color: rgba(255, 255, 255, 0.55);
          flex-shrink: 0;
        }

        .genre-tag {
          margin-right: 4px;
          margin-bottom: 4px;
        }
      }
    }

    .rating-section {
      display: flex;
      align-items: center;
      gap: 24px;
      margin-bottom: 20px;
      padding: 16px 0;
      border-top: 1px solid rgba(255, 255, 255, 0.1);

      .rating-main {
        display: flex;
        align-items: center;
        gap: 8px;

        .score-number {
          font-size: 42px;
          font-weight: 700;
          color: #f7ba2a;
          text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
        }

        .score-max {
          font-size: 14px;
          color: rgba(255, 255, 255, 0.5);
          margin-right: 8px;
        }

        .rating-stars {
          :deep(.el-rate__icon) {
            font-size: 16px;
          }
        }

        .rating-count {
          font-size: 13px;
          color: rgba(255, 255, 255, 0.45);
          white-space: nowrap;
        }
      }

      .rating-extra {
        display: flex;
        gap: 16px;

        .extra-item {
          text-align: center;
          padding: 8px 16px;
          background: rgba(255, 255, 255, 0.08);
          border-radius: 8px;

          .extra-value {
            display: block;
            font-size: 20px;
            font-weight: 600;
            color: #f7ba2a;
          }

          .extra-label {
            font-size: 12px;
            color: rgba(255, 255, 255, 0.5);
          }
        }
      }
    }

    .action-buttons {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;

      .want-active {
        background: rgba(247, 186, 42, 0.15);
        border-color: #f7ba2a;
        color: #f7ba2a;
      }
    }
  }
}

// Tab section
.tab-section {
  margin-bottom: 28px;

  .detail-tabs {
    background: #fff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

    :deep(.el-tabs__header) {
      margin: 0;
      background: #fafafa;
      border-bottom: 1px solid #ebeef5;
      padding: 0 16px;
    }

    :deep(.el-tabs__nav) {
      border: none;
    }

    :deep(.el-tabs__item) {
      height: 48px;
      line-height: 48px;
      font-size: 15px;
    }
  }

  .tab-content {
    padding: 24px;
    color: #303133;
    min-height: 120px;
  }

  .tab-loading {
    padding: 16px 0;
  }

  .synopsis-content .synopsis-text {
    font-size: 15px;
    line-height: 1.9;
    color: #4a4a4a;
    margin: 0;
    text-indent: 2em;
  }
}

// Cast grid
.cast-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(120px, 1fr));
  gap: 16px;

  .cast-card {
    text-align: center;

    .cast-avatar {
      margin-bottom: 8px;
      background: #f0f2f5;
    }

    .cast-name {
      font-size: 14px;
      font-weight: 500;
      color: #303133;
    }

    .cast-name-en {
      font-size: 12px;
      color: #909399;
      margin-bottom: 2px;
    }

    .cast-role {
      font-size: 12px;
      color: #409eff;
    }
  }
}

// Media
.media-section {
  margin-bottom: 24px;

  &:last-child {
    margin-bottom: 0;
  }

  .media-section-title {
    font-size: 16px;
    font-weight: 600;
    margin: 0 0 16px;
    display: flex;
    align-items: center;
    gap: 8px;
  }
}

.video-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 16px;

  .video-card {
    cursor: pointer;

    .video-thumb {
      position: relative;
      width: 100%;
      aspect-ratio: 16 / 9;
      border-radius: 8px;
      overflow: hidden;
      margin-bottom: 8px;

      .thumb-img {
        width: 100%;
        height: 100%;
      }

      .thumb-placeholder {
        width: 100%;
        height: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #2c3e50;
        color: rgba(255, 255, 255, 0.6);
      }

      .play-overlay {
        position: absolute;
        inset: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        background: rgba(0, 0, 0, 0.3);
        color: #fff;
        transition: background 0.3s;
      }

      &:hover .play-overlay {
        background: rgba(0, 0, 0, 0.5);
      }
    }

    .video-title {
      font-size: 13px;
      color: #606266;
    }
  }
}

.gallery-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 12px;

  @media (max-width: 768px) {
    grid-template-columns: repeat(2, 1fr);
  }

  .gallery-item {
    width: 100%;
    aspect-ratio: 16 / 9;
    border-radius: 6px;
    cursor: pointer;
    transition: transform 0.2s;

    &:hover {
      transform: scale(1.02);
    }
  }

  .thumb-placeholder {
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f0f2f5;
    color: #c0c4cc;
  }
}

// Reviews
.review-list {
  .review-card {
    padding: 16px 0;
    border-bottom: 1px solid #f0f0f0;

    &:last-child {
      border-bottom: none;
    }

    .review-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 12px;

      .review-user {
        display: flex;
        align-items: center;
        gap: 12px;

        .review-avatar {
          background: #409eff;
        }

        .review-user-info {
          .review-username {
            display: block;
            font-size: 14px;
            font-weight: 500;
            color: #303133;
            margin-bottom: 4px;
          }
        }
      }

      .review-date {
        font-size: 12px;
        color: #c0c4cc;
        white-space: nowrap;
      }
    }

    .review-content {
      font-size: 14px;
      line-height: 1.7;
      color: #606266;
      margin: 0 0 8px;
    }
  }

  .review-pagination {
    margin-top: 16px;
    justify-content: center;
  }
}

// Section Card
.section-card {
  background: #fff;
  border-radius: 8px;
  padding: 24px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

  .section-title {
    font-size: 20px;
    font-weight: 600;
    margin: 0 0 20px;
    display: flex;
    align-items: center;
    gap: 8px;
    color: #303133;
  }
}

// Date picker
.date-picker-row {
  display: flex;
  gap: 8px;
  margin-bottom: 24px;
  overflow-x: auto;
  padding-bottom: 8px;

  .date-item {
    flex-shrink: 0;
    width: 72px;
    padding: 10px 4px;
    text-align: center;
    border-radius: 8px;
    cursor: pointer;
    border: 1px solid #e4e7ed;
    transition: all 0.3s;
    background: #fafafa;

    &:hover {
      border-color: #409eff;
      background: #ecf5ff;
    }

    &.active {
      background: #409eff;
      border-color: #409eff;

      .date-day, .date-label {
        color: #fff;
      }
    }

    .date-day {
      font-size: 14px;
      font-weight: 500;
      color: #303133;
      display: block;
    }

    .date-label {
      font-size: 12px;
      color: #909399;
      display: block;
      margin-top: 2px;
    }
  }
}

// Cinema showtime list
.cinema-showtime-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.cinema-showtime-card {
  padding: 16px 20px;
  background: #fafafa;
  border-radius: 8px;
  border: 1px solid #ebeef5;

  .cinema-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 12px;

    .cinema-info {
      .cinema-name {
        font-size: 16px;
        font-weight: 600;
        color: #303133;
        margin: 0 0 4px;
      }

      .cinema-addr {
        font-size: 12px;
        color: #909399;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 4px;
      }
    }
  }

  .showtime-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
  }
}

.showtime-tag {
  cursor: pointer;
  padding: 8px 14px;
  height: auto;
  border-radius: 8px;
  min-width: 90px;
  text-align: center;
  position: relative;
  transition: all 0.2s;

  &:hover:not(.is-soldout):not(.is-ended) {
    border-color: #409eff;
    color: #409eff;
    background: #ecf5ff;
  }

  &.is-soldout {
    cursor: not-allowed;
    opacity: 0.5;
  }

  &.is-ended {
    cursor: not-allowed;
    opacity: 0.4;
  }

  .showtime-time {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
    line-height: 1;
    margin-bottom: 4px;
  }

  .showtime-extra {
    font-size: 11px;
    color: #909399;
    display: flex;
    gap: 6px;
    justify-content: center;
  }

  .showtime-price {
    font-size: 14px;
    color: #f56c6c;
    font-weight: 600;
    margin-top: 2px;

    .price-symbol {
      font-size: 12px;
    }
  }

  .soldout-overlay {
    position: absolute;
    inset: 0;
    background: rgba(255, 255, 255, 0.7);
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    color: #f56c6c;
  }
}

// Trailer
.trailer-wrapper {
  .trailer-video {
    width: 100%;
    max-height: 480px;
    border-radius: 8px;
    background: #000;
  }
}

// Video dialog
.video-dialog-wrapper {
  .dialog-video {
    width: 100%;
    max-height: 70vh;
    border-radius: 4px;
    background: #000;
  }
}
</style>
