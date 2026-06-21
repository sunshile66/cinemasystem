<template>
  <div class="user-layout">
    <div class="user-container">
      <!-- Sidebar -->
      <aside class="user-sidebar">
        <!-- User card -->
        <div class="sidebar-user-card">
          <div class="user-avatar-wrapper">
            <el-avatar :size="64" :src="userStore.userInfo?.avatar">
              <el-icon :size="32"><UserFilled /></el-icon>
            </el-avatar>
            <span v-if="userStore.isVip" class="vip-badge">VIP</span>
          </div>
          <div class="user-name">{{ userStore.nickname }}</div>
          <div class="user-email">{{ userStore.userInfo?.email || '' }}</div>
        </div>

        <!-- Navigation -->
        <el-menu
          :default-active="activeMenu"
          :router="true"
          class="sidebar-menu"
          :unique-opened="false"
        >
          <el-menu-item index="/user/profile">
            <el-icon><User /></el-icon>
            <span>个人信息</span>
          </el-menu-item>
          <el-menu-item index="/user/orders">
            <el-icon><Tickets /></el-icon>
            <span>我的订单</span>
          </el-menu-item>
          <el-menu-item index="/user/coupons">
            <el-icon><Present /></el-icon>
            <span>优惠券</span>
          </el-menu-item>
          <el-menu-item index="/user/vip">
            <el-icon><Medal /></el-icon>
            <span>VIP会员</span>
          </el-menu-item>
          <el-menu-item index="/user/messages">
            <el-icon><Bell /></el-icon>
            <span>消息中心</span>
          </el-menu-item>
        </el-menu>
      </aside>

      <!-- Main content -->
      <main class="user-main">
        <router-view />
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import {
  User,
  UserFilled,
  Tickets,
  Present,
  Medal,
  Bell
} from '@element-plus/icons-vue'

const route = useRoute()
const userStore = useUserStore()

const activeMenu = computed(() => {
  const path = route.path
  if (path.startsWith('/user/orders')) return '/user/orders'
  return path
})
</script>

<style lang="scss" scoped>
.user-layout {
  min-height: calc(100vh - 120px);
  background: #f5f7fa;
  padding: 24px 0;
}

.user-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  gap: 24px;
  align-items: flex-start;

  @media (max-width: 900px) {
    flex-direction: column;
  }
}

// ---- Sidebar ----
.user-sidebar {
  width: 240px;
  flex-shrink: 0;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
  overflow: hidden;

  @media (max-width: 900px) {
    width: 100%;
  }
}

.sidebar-user-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 28px 16px 20px;
  background: linear-gradient(135deg, #1a1a2e 0%, #0f3460 100%);
  color: #fff;

  .user-avatar-wrapper {
    position: relative;
    margin-bottom: 12px;

    .vip-badge {
      position: absolute;
      bottom: -2px;
      right: -4px;
      background: linear-gradient(135deg, #f5a623, #f76b1c);
      color: #fff;
      font-size: 10px;
      font-weight: 700;
      padding: 2px 6px;
      border-radius: 8px;
      line-height: 1.2;
    }
  }

  .user-name {
    font-size: 16px;
    font-weight: 600;
    margin-bottom: 4px;
  }

  .user-email {
    font-size: 12px;
    opacity: 0.7;
    max-width: 100%;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
}

.sidebar-menu {
  border-right: none;

  :deep(.el-menu-item) {
    font-size: 14px;
    height: 48px;
    line-height: 48px;

    .el-icon {
      font-size: 18px;
    }

    &.is-active {
      color: #409eff;
      background-color: #ecf5ff;
      font-weight: 600;
    }
  }
}

// ---- Main ----
.user-main {
  flex: 1;
  min-width: 0;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
  min-height: 500px;
  padding: 28px 32px;

  @media (max-width: 900px) {
    padding: 20px 16px;
  }
}
</style>
