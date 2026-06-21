<template>
  <el-container class="app-container" :class="{ 'dark-mode': appStore.isDark }">
    <el-header class="app-header" height="60px">
      <AppHeader />
    </el-header>
    <el-main class="app-main">
      <router-view v-slot="{ Component }">
        <transition name="fade" mode="out-in">
          <component :is="Component" />
        </transition>
      </router-view>
    </el-main>
    <el-footer class="app-footer" height="auto">
      <AppFooter />
    </el-footer>
  </el-container>
</template>

<script setup lang="ts">
import { watch } from 'vue'
import AppHeader from '@/components/layout/AppHeader.vue'
import AppFooter from '@/components/layout/AppFooter.vue'
import { useAppStore } from '@/stores/app'

const appStore = useAppStore()

// Apply dark mode to html element
watch(() => appStore.isDark, (dark) => {
  document.documentElement.classList.toggle('dark', dark)
}, { immediate: true })
</script>

<style lang="scss">
.app-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.app-header {
  padding: 0;
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  background: var(--el-bg-color);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
}

.app-main {
  margin-top: 60px;
  flex: 1;
  min-height: calc(100vh - 60px);
  background: var(--el-bg-color-page);
}

.app-footer { padding: 0; }

.fade-enter-active,
.fade-leave-active { transition: opacity 0.2s ease; }
.fade-enter-from,
.fade-leave-to { opacity: 0; }

/* Dark mode overrides */
.dark-mode {
  .app-header {
    background: var(--el-bg-color);
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
  }
  .app-main {
    background: var(--el-bg-color-page);
  }
}
</style>
