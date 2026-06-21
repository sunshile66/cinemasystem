<template>
  <div class="header-wrapper">
    <div class="header-inner">
      <!-- Logo -->
      <div class="logo" @click="$router.push('/')">
        <el-icon :size="28"><VideoPlay /></el-icon>
        <span class="logo-text">CineVault</span>
      </div>

      <!-- Navigation -->
      <el-menu
        mode="horizontal"
        :default-active="activeMenu"
        :ellipsis="false"
        class="header-nav"
        @select="handleMenuSelect"
      >
        <el-menu-item index="/">
          <el-icon><HomeFilled /></el-icon>
          <span>首页</span>
        </el-menu-item>
        <el-menu-item index="/movies">
          <el-icon><Film /></el-icon>
          <span>电影</span>
        </el-menu-item>
        <el-menu-item index="/cinemas">
          <el-icon><Location /></el-icon>
          <span>影院</span>
        </el-menu-item>
        <el-menu-item index="/ai">
          <el-icon><ChatDotRound /></el-icon>
          <span>AI 推荐</span>
        </el-menu-item>
        <el-menu-item index="/movies?status=now-showing">
          <el-icon><TrendCharts /></el-icon>
          <span>热映</span>
        </el-menu-item>
      </el-menu>

      <div class="header-actions">
        <!-- Search -->
        <div class="search-box">
          <el-input
            v-model="searchText"
            placeholder="搜索电影..."
            :prefix-icon="Search"
            size="default"
            clearable
            class="header-search-input"
            @keyup.enter="handleSearch"
          />
        </div>

        <!-- City Selector -->
        <el-dropdown trigger="click" @command="handleCityChange">
          <span class="city-selector">
            <el-icon><MapLocation /></el-icon>
            {{ appStore.city }}
            <el-icon class="el-icon--right"><ArrowDown /></el-icon>
          </span>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item
                v-for="city in cities"
                :key="city"
                :command="city"
                :class="{ 'is-active': city === appStore.city }"
              >
                {{ city }}
              </el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>

        <!-- Theme Toggle -->
        <el-button text circle @click="appStore.toggleTheme()" class="theme-btn">
          <el-icon :size="20">
            <Sunny v-if="!appStore.isDark" />
            <Moon v-else />
          </el-icon>
        </el-button>

        <!-- User Menu -->
        <template v-if="userStore.isLoggedIn">
          <el-dropdown trigger="click" @command="handleUserCommand">
            <span class="user-info">
              <el-avatar :size="32" :src="userStore.userInfo?.avatar" class="user-avatar">
                {{ userStore.nickname.charAt(0).toUpperCase() }}
              </el-avatar>
              <span class="username">{{ userStore.nickname }}</span>
              <el-icon class="el-icon--right"><ArrowDown /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">
                  <el-icon><User /></el-icon>
                  个人中心
                </el-dropdown-item>
                <el-dropdown-item command="orders">
                  <el-icon><Tickets /></el-icon>
                  我的订单
                </el-dropdown-item>
                <el-dropdown-item
                  v-if="userStore.isAdmin"
                  command="admin"
                  divided
                >
                  <el-icon><Setting /></el-icon>
                  管理后台
                </el-dropdown-item>
                <el-dropdown-item
                  v-if="userStore.isCinemaAdmin"
                  command="cinemaAdmin"
                >
                  <el-icon><OfficeBuilding /></el-icon>
                  影院管理
                </el-dropdown-item>
                <el-dropdown-item command="logout" divided>
                  <el-icon><SwitchButton /></el-icon>
                  退出登录
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </template>
        <template v-else>
          <div class="auth-buttons">
            <el-button type="primary" size="small" round @click="$router.push('/login')">
              登录
            </el-button>
            <el-button size="small" round @click="$router.push('/register')">
              注册
            </el-button>
          </div>
        </template>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import {
  Search,
  HomeFilled,
  Film,
  Location,
  TrendCharts,
  VideoPlay,
  MapLocation,
  ArrowDown,
  Sunny,
  Moon,
  User,
  Tickets,
  Setting,
  OfficeBuilding,
  SwitchButton,
  ChatDotRound
} from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { useAppStore } from '@/stores/app'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const appStore = useAppStore()

const searchText = ref('')

const cities = [
  '北京', '上海', '广州', '深圳', '杭州', '成都', '武汉', '南京',
  '重庆', '西安', '长沙', '苏州', '天津', '郑州', '青岛'
]

const activeMenu = computed(() => {
  const path = route.path
  if (path.startsWith('/movies')) return '/movies'
  if (path.startsWith('/cinemas')) return '/cinemas'
  if (path.startsWith('/ai')) return '/ai'
  if (path === '/') return '/'
  return ''
})

function handleMenuSelect(index: string) {
  router.push(index)
}

function handleSearch() {
  const keyword = searchText.value.trim()
  if (keyword) {
    appStore.setSearchKeyword(keyword)
    router.push({ path: '/movies', query: { keyword } })
  }
}

function handleCityChange(city: string) {
  appStore.setCity(city)
}

function handleUserCommand(command: string) {
  switch (command) {
    case 'profile':
      router.push('/user/profile')
      break
    case 'orders':
      router.push('/user/orders')
      break
    case 'admin':
      router.push('/admin')
      break
    case 'cinemaAdmin':
      router.push('/cinema-admin')
      break
    case 'logout':
      userStore.logout()
      router.push('/')
      break
  }
}
</script>

<style lang="scss" scoped>
.header-wrapper {
  width: 100%;
  background: #fff;
  border-bottom: 1px solid #e4e7ed;
}

.header-inner {
  max-width: 1400px;
  margin: 0 auto;
  height: 60px;
  display: flex;
  align-items: center;
  padding: 0 20px;
  gap: 20px;
}

.logo {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  flex-shrink: 0;
  color: #409eff;

  .logo-text {
    font-size: 20px;
    font-weight: 700;
    color: #303133;
    letter-spacing: 1px;
  }
}

.header-nav {
  flex: 1;
  border-bottom: none !important;

  :deep(.el-menu-item) {
    font-size: 15px;
  }
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-shrink: 0;
}

.search-box {
  width: 220px;

  .header-search-input {
    :deep(.el-input__wrapper) {
      border-radius: 20px;
      background: #f5f7fa;
      box-shadow: none;
      &:hover, &.is-focus {
        box-shadow: 0 0 0 1px #409eff inset;
      }
    }
  }
}

.city-selector {
  display: flex;
  align-items: center;
  gap: 4px;
  cursor: pointer;
  font-size: 14px;
  color: #606266;
  white-space: nowrap;

  &:hover {
    color: #409eff;
  }
}

.theme-btn {
  font-size: 20px;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  font-size: 14px;
  color: #606266;
  white-space: nowrap;

  &:hover {
    color: #409eff;
  }

  .user-avatar {
    background: #409eff;
  }
}

.auth-buttons {
  display: flex;
  gap: 8px;
  white-space: nowrap;
}
</style>
