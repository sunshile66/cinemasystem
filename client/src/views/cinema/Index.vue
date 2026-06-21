<template>
  <div class="cinema-page">
    <div class="page-banner">
      <div class="banner-content">
        <h1>影院列表</h1>
        <p>发现你身边的影院，享受大银幕的震撼</p>
      </div>
    </div>

    <div class="page-content">
      <!-- Search & Filter -->
      <div class="filter-bar">
        <div class="search-area">
          <el-input
            v-model="keyword"
            placeholder="搜索影院名称..."
            :prefix-icon="Search"
            clearable
            size="default"
            style="width: 320px"
            @keyup.enter="handleSearch"
            @clear="handleSearch"
          />
        </div>
        <div class="filter-buttons">
          <el-select
            v-model="city"
            placeholder="选择城市"
            filterable
            style="width: 140px"
          >
            <el-option
              v-for="c in cities"
              :key="c"
              :label="c"
              :value="c"
            />
          </el-select>
          <el-select
            v-model="district"
            placeholder="区域"
            clearable
            style="width: 140px"
          >
            <el-option
              v-for="d in districts"
              :key="d"
              :label="d"
              :value="d"
            />
          </el-select>
          <el-button type="primary" :icon="Search" @click="handleSearch">
            搜索
          </el-button>
        </div>
      </div>

      <!-- Cinema List -->
      <div v-if="cinemas.length > 0" class="cinema-list">
        <el-card
          v-for="cinema in cinemas"
          :key="cinema.id"
          class="cinema-card"
          shadow="hover"
        >
          <div class="cinema-main">
            <div class="cinema-info">
              <h3 class="cinema-name">{{ cinema.name }}</h3>
              <p class="cinema-address">
                <el-icon><Location /></el-icon>
                {{ cinema.address }}
              </p>
              <div class="cinema-tags">
                <el-tag
                  v-for="tag in cinema.tags"
                  :key="tag"
                  size="small"
                  type="info"
                  effect="plain"
                >
                  {{ tag }}
                </el-tag>
              </div>
            </div>
            <div class="cinema-distance" v-if="cinema.distance">
              <span class="distance-value">{{ cinema.distance }}</span>
              <span class="distance-unit">km</span>
            </div>
          </div>
          <el-divider margin="12px 0" />
          <div class="cinema-shows">
            <div
              v-for="movie in ((cinema as any).showingMovies || [])"
              :key="movie.id"
              class="show-item"
              @click="$router.push(`/movies/${movie.id}`)"
            >
              <span class="show-movie">{{ movie.title }}</span>
              <div class="show-times">
                <el-tag
                  v-for="time in movie.times"
                  :key="time"
                  size="small"
                  effect="plain"
                  class="time-tag"
                >
                  {{ time }}
                </el-tag>
              </div>
              <span class="show-price">
                <span class="price-symbol">¥</span>
                {{ movie.minPrice }}
                <span class="price-label">起</span>
              </span>
            </div>
            <el-empty
              v-if="!(cinema as any).showingMovies?.length"
              description="暂无排片信息"
              :image-size="60"
            />
          </div>
        </el-card>
      </div>

      <el-empty
        v-else
        description="暂无影院数据"
        :image-size="160"
      />

      <!-- Pagination -->
      <div v-if="total > 0" class="pagination-wrapper">
        <el-pagination
          v-model:current-page="page"
          :total="total"
          :page-size="pageSize"
          layout="total, prev, pager, next"
          @current-change="loadCinemas"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { Search, Location } from '@element-plus/icons-vue'
import { cinemaApi, type Cinema } from '@/api/cinema'

const keyword = ref('')
const city = ref('北京')
const district = ref('')
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)
const cinemas = ref<Cinema[]>([])
const loading = ref(false)

const cities = [
  '北京', '上海', '广州', '深圳', '杭州', '成都', '武汉', '南京'
]

const districts = [
  '朝阳区', '海淀区', '西城区', '东城区', '丰台区', '大兴区',
  '浦东新区', '徐汇区', '静安区', '黄浦区'
]

function handleSearch() {
  page.value = 1
  loadCinemas()
}

async function loadCinemas() {
  loading.value = true
  try {
    const res = await cinemaApi.getCinemas({
      page: page.value,
      pageSize: pageSize.value,
      keyword: keyword.value || undefined,
      city: city.value || undefined,
      district: district.value || undefined
    })
    cinemas.value = res.records || []
    total.value = res.total || 0
  } catch {
    cinemas.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadCinemas()
})
</script>

<style lang="scss" scoped>
.cinema-page {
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
  max-width: 1200px;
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

  .filter-buttons {
    display: flex;
    gap: 12px;
  }
}

.cinema-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.cinema-card {
  border-radius: 8px;

  .cinema-main {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;

    .cinema-info {
      flex: 1;

      .cinema-name {
        font-size: 18px;
        font-weight: 600;
        margin: 0 0 6px;
      }

      .cinema-address {
        font-size: 13px;
        color: #909399;
        margin: 0 0 8px;
        display: flex;
        align-items: center;
        gap: 4px;
      }

      .cinema-tags {
        display: flex;
        gap: 6px;
        flex-wrap: wrap;
      }
    }

    .cinema-distance {
      text-align: right;
      flex-shrink: 0;
      margin-left: 16px;

      .distance-value {
        font-size: 24px;
        font-weight: 600;
        color: #409eff;
      }

      .distance-unit {
        font-size: 13px;
        color: #909399;
      }
    }
  }

  .cinema-shows {
    .show-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 8px 0;
      cursor: pointer;
      border-radius: 4px;
      transition: background 0.2s;

      &:hover {
        background: #f5f7fa;
      }

      .show-movie {
        font-size: 14px;
        font-weight: 500;
        width: 200px;
        flex-shrink: 0;
      }

      .show-times {
        flex: 1;
        display: flex;
        gap: 8px;
        justify-content: center;
        flex-wrap: wrap;

        .time-tag {
          cursor: pointer;

          &:hover {
            color: #409eff;
            border-color: #409eff;
          }
        }
      }

      .show-price {
        flex-shrink: 0;
        width: 80px;
        text-align: right;
        color: #f56c6c;
        font-size: 20px;
        font-weight: 600;

        .price-symbol {
          font-size: 14px;
        }

        .price-label {
          font-size: 12px;
          font-weight: 400;
          color: #909399;
        }
      }
    }
  }
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 32px;
}
</style>
