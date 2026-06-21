import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { authApi } from '@/api/auth'

export interface UserInfo {
  id: number
  username: string
  nickname: string
  email: string
  phone: string
  avatar: string
  role: 'USER' | 'ADMIN' | 'CINEMA_ADMIN'
  isVip: boolean
  vipLevel: number
  vipDiscount: number
  balance?: number
  points?: number
  createdAt: string
}

export const useUserStore = defineStore(
  'user',
  () => {
    // ---- State ----
    const token = ref<string>('')
    const refreshToken = ref<string>('')
    const userInfo = ref<UserInfo | null>(null)

    // ---- Getters ----
    const isLoggedIn = computed(() => !!token.value)
    const isAdmin = computed(() => userInfo.value?.role === 'ADMIN')
    const isCinemaAdmin = computed(() => userInfo.value?.role === 'CINEMA_ADMIN')
    const nickname = computed(() => userInfo.value?.nickname || userInfo.value?.username || '游客')
    const isVip = computed(() => userInfo.value?.isVip ?? false)
    const vipLevel = computed(() => userInfo.value?.vipLevel ?? 0)
    const vipDiscount = computed(() => userInfo.value?.vipDiscount ?? 0)
    const balance = computed(() => userInfo.value?.balance ?? 0)
    const points = computed(() => userInfo.value?.points ?? 0)

    // ---- Actions ----
    async function login(username: string, password: string) {
      const res = await authApi.login({ username, password })
      token.value = res.token
      refreshToken.value = res.refreshToken
      await fetchUserInfo()
    }

    async function register(data: { username: string; password: string; email: string; nickname?: string }) {
      const res = await authApi.register(data)
      token.value = res.token
      refreshToken.value = res.refreshToken
      await fetchUserInfo()
    }

    async function fetchUserInfo() {
      if (!token.value) return
      try {
        const res = await authApi.getUserInfo()
        userInfo.value = res
      } catch {
        // If fetching user info fails, clear auth state
        logout()
      }
    }

    async function refreshAccessToken() {
      if (!refreshToken.value) {
        logout()
        throw new Error('No refresh token')
      }
      try {
        const res = await authApi.refreshToken(refreshToken.value)
        token.value = res.token
        refreshToken.value = res.refreshToken || refreshToken.value
      } catch {
        logout()
        throw new Error('Token refresh failed')
      }
    }

    function logout() {
      token.value = ''
      refreshToken.value = ''
      userInfo.value = null
    }

    function setToken(newToken: string) {
      token.value = newToken
    }

    function setRefreshToken(newToken: string) {
      refreshToken.value = newToken
    }

    return {
      // state
      token,
      refreshToken,
      userInfo,
      // getters
      isLoggedIn,
      isAdmin,
      isCinemaAdmin,
      nickname,
      isVip,
      vipLevel,
      vipDiscount,
      balance,
      points,
      // actions
      login,
      register,
      fetchUserInfo,
      refreshAccessToken,
      logout,
      setToken,
      setRefreshToken
    }
  },
  {
    persist: {
      key: 'cinevault-user',
      storage: localStorage,
      paths: ['token', 'refreshToken', 'userInfo']
    }
  }
)
