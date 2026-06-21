import { defineStore } from 'pinia'
import { ref, computed } from 'vue'

export const useAppStore = defineStore(
  'app',
  () => {
    // ---- State ----
    const city = ref<string>('北京')
    const theme = ref<'light' | 'dark'>('light')
    const sidebarCollapsed = ref<boolean>(false)
    const searchKeyword = ref<string>('')

    // ---- Getters ----
    const isDark = computed(() => theme.value === 'dark')

    // ---- Actions ----
    function setCity(newCity: string) {
      city.value = newCity
    }

    function toggleTheme() {
      theme.value = theme.value === 'light' ? 'dark' : 'light'
    }

    function setTheme(newTheme: 'light' | 'dark') {
      theme.value = newTheme
    }

    function toggleSidebar() {
      sidebarCollapsed.value = !sidebarCollapsed.value
    }

    function setSearchKeyword(keyword: string) {
      searchKeyword.value = keyword
    }

    return {
      city,
      theme,
      sidebarCollapsed,
      searchKeyword,
      isDark,
      setCity,
      toggleTheme,
      setTheme,
      toggleSidebar,
      setSearchKeyword
    }
  },
  {
    persist: {
      key: 'cinevault-app',
      storage: localStorage,
      paths: ['city', 'theme']
    }
  }
)
