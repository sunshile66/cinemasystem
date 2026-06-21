<template>
  <div class="home-page">
    <!-- Hero Section -->
    <section class="hero-section">
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <h1 class="hero-title">发现你的下一部电影</h1>
        <p class="hero-subtitle">数千部电影任你选择，随时随地在线选座购票</p>
        <div class="hero-search">
          <el-input
            v-model="keyword"
            size="large"
            placeholder="搜索电影名称、导演、演员..."
            :prefix-icon="Search"
            clearable
            class="hero-search-input"
            @keyup.enter="handleSearch"
          >
            <template #append>
              <el-button type="primary" :icon="Search" @click="handleSearch">
                搜索
              </el-button>
            </template>
          </el-input>
        </div>
        <div class="hero-tags">
          <el-tag
            v-for="tag in hotTags"
            :key="tag"
            size="large"
            effect="plain"
            round
            class="hero-tag"
            @click="searchTag(tag)"
          >
            {{ tag }}
          </el-tag>
        </div>
      </div>
    </section>

    <!-- Now Showing Section -->
    <section class="section">
      <div class="section-header">
        <h2 class="section-title">
          <el-icon><VideoPlay /></el-icon>
          正在热映
        </h2>
        <router-link to="/movies" class="section-more">
          查看全部 <el-icon><ArrowRight /></el-icon>
        </router-link>
      </div>
      <div class="movie-grid">
        <el-skeleton :loading="loading" animated :count="6">
          <template #default>
            <el-card
              v-for="movie in nowShowingMovies"
              :key="movie.id"
              class="movie-card"
              shadow="hover"
              :body-style="{ padding: '0' }"
              @click="$router.push(`/movies/${movie.id}`)"
            >
              <div class="movie-poster">
                <el-image
                  :src="movie.coverUrl"
                  fit="cover"
                  class="poster-img"
                >
                  <template #error>
                    <div class="image-slot">
                      <el-icon><PictureFilled /></el-icon>
                    </div>
                  </template>
                </el-image>
                <div class="movie-rating">
                  <el-icon><StarFilled /></el-icon>
                  <span>{{ movie.avgRating?.toFixed(1) }}</span>
                </div>
              </div>
              <div class="movie-info">
                <h3 class="movie-name">{{ movie.title }}</h3>
                <p class="movie-meta">
                  {{ movie.genre?.slice(0, 2).join(' / ') }}
                </p>
                <el-button type="primary" size="small" round class="buy-btn">
                  选座购票
                </el-button>
              </div>
            </el-card>
          </template>
        </el-skeleton>
      </div>
    </section>

    <!-- Coming Soon Section -->
    <section class="section section-alt">
      <div class="section-header">
        <h2 class="section-title">
          <el-icon><Clock /></el-icon>
          即将上映
        </h2>
        <router-link to="/movies?status=coming-soon" class="section-more">
          查看全部 <el-icon><ArrowRight /></el-icon>
        </router-link>
      </div>
      <div class="movie-grid">
        <el-skeleton :loading="loading" animated :count="6">
          <template #default>
            <el-card
              v-for="movie in comingSoonMovies"
              :key="movie.id"
              class="movie-card"
              shadow="hover"
              :body-style="{ padding: '0' }"
              @click="$router.push(`/movies/${movie.id}`)"
            >
              <div class="movie-poster">
                <el-image
                  :src="movie.coverUrl"
                  fit="cover"
                  class="poster-img"
                >
                  <template #error>
                    <div class="image-slot">
                      <el-icon><PictureFilled /></el-icon>
                    </div>
                  </template>
                </el-image>
                <div class="movie-badge coming-badge">即将上映</div>
              </div>
              <div class="movie-info">
                <h3 class="movie-name">{{ movie.title }}</h3>
                <p class="movie-meta">
                  {{ movie.releaseDate }}
                </p>
                <el-button plain size="small" round class="buy-btn">
                  想看
                </el-button>
              </div>
            </el-card>
          </template>
        </el-skeleton>
      </div>
    </section>

    <!-- Features Section -->
    <section class="section">
      <div class="section-header">
        <h2 class="section-title">为什么选择 CineVault</h2>
      </div>
      <el-row :gutter="24" class="features-row">
        <el-col :span="8" :xs="24">
          <div class="feature-card">
            <el-icon :size="40" color="#409eff"><Select /></el-icon>
            <h3>在线选座</h3>
            <p>实时查看影厅座位图，自由选择心仪座位，告别排队烦恼</p>
          </div>
        </el-col>
        <el-col :span="8" :xs="24">
          <div class="feature-card">
            <el-icon :size="40" color="#67c23a"><Discount /></el-icon>
            <h3>超值优惠</h3>
            <p>会员专享折扣、限时特惠活动，观影更实惠</p>
          </div>
        </el-col>
        <el-col :span="8" :xs="24">
          <div class="feature-card">
            <el-icon :size="40" color="#e6a23c"><Phone /></el-icon>
            <h3>便捷取票</h3>
            <p>支持二维码扫码取票，无需排队，快速入场观影</p>
          </div>
        </el-col>
      </el-row>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import {
  Search,
  VideoPlay,
  ArrowRight,
  PictureFilled,
  StarFilled,
  Clock,
  Select,
  Discount,
  Phone
} from '@element-plus/icons-vue'
import { movieApi, type Movie } from '@/api/movie'

const router = useRouter()
const keyword = ref('')
const loading = ref(false)
const nowShowingMovies = ref<Movie[]>([])
const comingSoonMovies = ref<Movie[]>([])

const hotTags = ['动作片', '喜剧', '科幻', '动画', '悬疑', '爱情']

function handleSearch() {
  const kw = keyword.value.trim()
  if (kw) {
    router.push({ path: '/movies', query: { keyword: kw } })
  }
}

function searchTag(tag: string) {
  router.push({ path: '/movies', query: { keyword: tag } })
}

async function loadMovies() {
  loading.value = true
  try {
    const [nowShowing, comingSoon] = await Promise.allSettled([
      movieApi.getNowShowing({ page: 1, pageSize: 6 }),
      movieApi.getComingSoon({ page: 1, pageSize: 6 })
    ])

    if (nowShowing.status === 'fulfilled') {
      nowShowingMovies.value = nowShowing.value.records || []
    }
    if (comingSoon.status === 'fulfilled') {
      comingSoonMovies.value = comingSoon.value.records || []
    }
  } catch {
    // Silent fail - show empty state
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadMovies()
})
</script>

<style lang="scss" scoped>
.home-page {
  margin: -20px;
}

// ---- Hero ----
.hero-section {
  position: relative;
  height: 440px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #1a1a2e 0%, #16213e 40%, #0f3460 100%);
  overflow: hidden;

  .hero-overlay {
    position: absolute;
    inset: 0;
    background:
      radial-gradient(ellipse at 20% 50%, rgba(64, 158, 255, 0.15) 0%, transparent 50%),
      radial-gradient(ellipse at 80% 30%, rgba(103, 194, 58, 0.1) 0%, transparent 50%);
  }

  .hero-content {
    position: relative;
    z-index: 1;
    text-align: center;
    padding: 0 20px;
    max-width: 700px;
  }

  .hero-title {
    font-size: 42px;
    font-weight: 800;
    color: #fff;
    margin: 0 0 16px;
    letter-spacing: 2px;
  }

  .hero-subtitle {
    font-size: 18px;
    color: rgba(255, 255, 255, 0.75);
    margin: 0 0 36px;
  }

  .hero-search {
    margin-bottom: 24px;

    .hero-search-input {
      :deep(.el-input__wrapper) {
        border-radius: 28px;
        padding: 4px 8px;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3);
      }
      :deep(.el-input-group__append) {
        border-radius: 0 28px 28px 0;
        background: #409eff;
        border-color: #409eff;
      }
    }
  }

  .hero-tags {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 10px;

    .hero-tag {
      cursor: pointer;
      background: rgba(255, 255, 255, 0.12);
      border-color: rgba(255, 255, 255, 0.25);
      color: rgba(255, 255, 255, 0.85);
      font-size: 14px;
      padding: 6px 18px;

      &:hover {
        background: rgba(64, 158, 255, 0.3);
        border-color: #409eff;
      }
    }
  }
}

// ---- Section ----
.section {
  max-width: 1400px;
  margin: 0 auto;
  padding: 48px 20px;
}

.section-alt {
  background: #f5f7fa;
}

.section-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 28px;

  .section-title {
    font-size: 24px;
    font-weight: 700;
    color: #303133;
    margin: 0;
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .section-more {
    font-size: 14px;
    color: #409eff;
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 4px;

    &:hover {
      text-decoration: underline;
    }
  }
}

// ---- Movie Grid ----
.movie-grid {
  display: grid;
  grid-template-columns: repeat(6, 1fr);
  gap: 20px;

  @media (max-width: 1200px) {
    grid-template-columns: repeat(4, 1fr);
  }
  @media (max-width: 768px) {
    grid-template-columns: repeat(3, 1fr);
  }
  @media (max-width: 576px) {
    grid-template-columns: repeat(2, 1fr);
  }
}

.movie-card {
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
  border-radius: 8px;
  overflow: hidden;

  &:hover {
    transform: translateY(-6px);
  }

  .movie-poster {
    position: relative;
    width: 100%;
    aspect-ratio: 3 / 4;
    overflow: hidden;
    background: #f0f2f5;

    .poster-img {
      width: 100%;
      height: 100%;
    }

    .image-slot {
      width: 100%;
      height: 100%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      color: #c0c4cc;
    }

    .movie-rating {
      position: absolute;
      top: 8px;
      right: 8px;
      background: rgba(0, 0, 0, 0.7);
      color: #f7ba2a;
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 12px;
      display: flex;
      align-items: center;
      gap: 4px;
    }

    .movie-badge {
      position: absolute;
      top: 8px;
      left: 8px;
      background: #409eff;
      color: #fff;
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 12px;
    }

    .coming-badge {
      background: #e6a23c;
    }
  }

  .movie-info {
    padding: 12px 14px 16px;
    text-align: center;

    .movie-name {
      font-size: 15px;
      font-weight: 600;
      margin: 0 0 4px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }

    .movie-meta {
      font-size: 12px;
      color: #909399;
      margin: 0 0 12px;
    }

    .buy-btn {
      width: 100%;
    }
  }
}

// ---- Features ----
.features-row {
  margin: 0 20px;
}

.feature-card {
  text-align: center;
  padding: 40px 24px;
  background: #fff;
  border-radius: 12px;
  transition: transform 0.3s, box-shadow 0.3s;

  &:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
  }

  h3 {
    font-size: 18px;
    margin: 16px 0 8px;
    color: #303133;
  }

  p {
    font-size: 14px;
    color: #909399;
    line-height: 1.6;
    margin: 0;
  }
}
</style>
