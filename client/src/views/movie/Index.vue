<template>
  <div class="movie-list-page">
    <div class="page-banner">
      <div class="banner-content">
        <h1>电影列表</h1>
        <p>探索最新上映的电影，选择你喜欢的影片</p>
      </div>
    </div>

    <div class="page-content">
      <!-- Filters -->
      <div class="filter-bar">
        <div class="filter-left">
          <el-radio-group v-model="filters.status" size="default" @change="handleFilterChange">
            <el-radio-button value="">全部</el-radio-button>
            <el-radio-button value="now-showing">正在热映</el-radio-button>
            <el-radio-button value="coming-soon">即将上映</el-radio-button>
            <el-radio-button value="ENDED">已下映</el-radio-button>
          </el-radio-group>
        </div>
        <div class="filter-right">
          <el-select
            v-model="filters.genreName"
            placeholder="全部类型"
            clearable
            style="width: 140px"
            @change="handleFilterChange"
          >
            <el-option
              v-for="g in genres"
              :key="g.id"
              :label="g.name"
              :value="g.name"
            />
          </el-select>
          <el-select
            v-model="filters.sortBy"
            style="width: 140px"
            @change="handleFilterChange"
          >
            <el-option label="按热度" value="rating" />
            <el-option label="最新上映" value="releaseDate" />
            <el-option label="评分最高" value="rating" />
          </el-select>
        </div>
      </div>

      <!-- Movie Grid -->
      <el-skeleton :loading="loading" animated :count="8">
        <template #default>
          <div v-if="movies.length > 0" class="movie-grid">
            <el-card
              v-for="movie in movies"
              :key="movie.id"
              class="movie-card"
              shadow="hover"
              :body-style="{ padding: '0' }"
              @click="$router.push(`/movies/${movie.id}`)"
            >
              <div class="movie-poster">
                <el-image :src="movie.coverUrl" fit="cover" class="poster-img">
                  <template #error>
                    <div class="image-slot">
                      <el-icon :size="48"><PictureFilled /></el-icon>
                    </div>
                  </template>
                </el-image>
                <div class="movie-rating">
                  <el-icon><StarFilled /></el-icon>
                  <span>{{ movie.avgRating?.toFixed(1) || '暂无' }}</span>
                </div>
                <div
                  v-if="movie.status === 'coming-soon'"
                  class="status-badge coming"
                >
                  即将上映
                </div>
                <div
                  v-else-if="movie.status === 'now-showing'"
                  class="status-badge showing"
                >
                  热映中
                </div>
              </div>
              <div class="movie-info">
                <h3 class="movie-name">{{ movie.title }}</h3>
                <p class="movie-genre">
                  {{ movie.genre?.slice(0, 2).join(' / ') }}
                  <span v-if="movie.durationMinutes"> | {{ movie.durationMinutes }}分钟</span>
                </p>
                <div class="movie-bottom">
                  <span class="movie-count">
                    {{ movie.ratingCount || 0 }}人评价
                  </span>
                  <el-button type="primary" size="small" round>
                    选座购票
                  </el-button>
                </div>
              </div>
            </el-card>
          </div>
          <el-empty v-else description="暂无电影数据" :image-size="120" />
        </template>
      </el-skeleton>

      <!-- Pagination -->
      <div v-if="total > 0" class="pagination-wrapper">
        <el-pagination
          v-model:current-page="pagination.page"
          v-model:page-size="pagination.pageSize"
          :total="total"
          :page-sizes="[12, 24, 36]"
          layout="total, sizes, prev, pager, next"
          @size-change="handlePageSizeChange"
          @current-change="handlePageChange"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { PictureFilled, StarFilled } from '@element-plus/icons-vue'
import { movieApi, type Movie } from '@/api/movie'

const route = useRoute()

const loading = ref(false)
const movies = ref<Movie[]>([])
const total = ref(0)

const genres = ref<{id:number, name:string}[]>([])

const filters = reactive({
  status: '',
  genreName: '',
  sortBy: 'releaseDate'
})

const pagination = reactive({
  page: 1,
  pageSize: 12
})

async function loadGenres() {
  try {
    const res = await movieApi.getGenres()
    genres.value = res || []
  } catch { genres.value = [] }
}

async function loadMovies() {
  loading.value = true
  try {
    const selectedGenre = genres.value.find(g => g.name === filters.genreName)
    const res = await movieApi.getMovies({
      page: pagination.page,
      pageSize: pagination.pageSize,
      keyword: (route.query.keyword as string) || undefined,
      genreId: selectedGenre?.id || undefined,
      status: filters.status || undefined,
      sortBy: filters.sortBy
    })
    movies.value = res.records || []
    total.value = res.total || 0
  } catch {
    movies.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

function handleFilterChange() {
  pagination.page = 1
  loadMovies()
}

function handlePageChange() {
  loadMovies()
}

function handlePageSizeChange() {
  pagination.page = 1
  loadMovies()
}

// Watch for query param changes from route
watch(
  () => route.query.keyword,
  () => {
    pagination.page = 1
    loadMovies()
  }
)

onMounted(async () => {
  await loadGenres()
  if (route.query.status) {
    filters.status = route.query.status as string
  }
  loadMovies()
})
</script>

<style lang="scss" scoped>
.movie-list-page {
  margin: -20px;
}

.page-banner {
  background: linear-gradient(135deg, #1a1a2e 0%, #0f3460 100%);
  padding: 48px 0;

  .banner-content {
    max-width: 1400px;
    margin: 0 auto;
    padding: 0 20px;

    h1 {
      font-size: 32px;
      font-weight: 700;
      color: #fff;
      margin: 0 0 8px;
    }

    p {
      font-size: 15px;
      color: rgba(255, 255, 255, 0.7);
      margin: 0;
    }
  }
}

.page-content {
  max-width: 1400px;
  margin: 0 auto;
  padding: 24px 20px 48px;
}

.filter-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24px;
  padding: 16px 20px;
  background: #fff;
  border-radius: 8px;
  flex-wrap: wrap;
  gap: 12px;

  .filter-left {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .filter-right {
    display: flex;
    align-items: center;
    gap: 12px;
  }
}

.movie-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;

  @media (max-width: 1200px) {
    grid-template-columns: repeat(3, 1fr);
  }
  @media (max-width: 768px) {
    grid-template-columns: repeat(2, 1fr);
  }
}

.movie-card {
  cursor: pointer;
  transition: transform 0.3s;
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

    .status-badge {
      position: absolute;
      top: 8px;
      left: 8px;
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 12px;
      color: #fff;

      &.showing {
        background: #67c23a;
      }
      &.coming {
        background: #e6a23c;
      }
    }
  }

  .movie-info {
    padding: 12px 14px 16px;

    .movie-name {
      font-size: 15px;
      font-weight: 600;
      margin: 0 0 4px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }

    .movie-genre {
      font-size: 12px;
      color: #909399;
      margin: 0 0 12px;
    }

    .movie-bottom {
      display: flex;
      align-items: center;
      justify-content: space-between;

      .movie-count {
        font-size: 12px;
        color: #c0c4cc;
      }
    }
  }
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 36px;
}
</style>
