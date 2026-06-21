import axios, { type AxiosInstance, type InternalAxiosRequestConfig, type AxiosResponse } from 'axios'
import { useUserStore } from '@/stores/user'
import router from '@/router'
import { ElMessage } from 'element-plus'

// Create Axios instance
const request: AxiosInstance = axios.create({
  baseURL: '/api/v1',
  timeout: 15000,
  headers: {
    'Content-Type': 'application/json'
  }
})

// Flag to prevent multiple refresh token requests
let isRefreshing = false
let refreshSubscribers: Array<(token: string) => void> = []

function onRefreshed(token: string) {
  refreshSubscribers.forEach((callback) => callback(token))
  refreshSubscribers = []
}

function addRefreshSubscriber(callback: (token: string) => void) {
  refreshSubscribers.push(callback)
}

// Request interceptor
request.interceptors.request.use(
  (config: InternalAxiosRequestConfig) => {
    const userStore = useUserStore()
    if (userStore.token) {
      config.headers.Authorization = `Bearer ${userStore.token}`
    }
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

// Response interceptor
request.interceptors.response.use(
  (response: AxiosResponse) => {
    // Transform response to return the data directly
    const res = response.data
    return res.data
  },
  async (error) => {
    const originalRequest = error.config

    // Handle 401 Unauthorized
    if (error.response?.status === 401 && !originalRequest._retry) {
      // If the failed request is the refresh token endpoint itself, do not retry
      if (originalRequest.url?.includes('/auth/refresh')) {
        const userStore = useUserStore()
        userStore.logout()
        router.push('/login')
        return Promise.reject(error)
      }

      if (!isRefreshing) {
        originalRequest._retry = true
        isRefreshing = true

        try {
          const userStore = useUserStore()
          await userStore.refreshAccessToken()
          isRefreshing = false
          onRefreshed(userStore.token)

          // Retry the original request with the new token
          originalRequest.headers.Authorization = `Bearer ${userStore.token}`
          return request(originalRequest)
        } catch (refreshError) {
          isRefreshing = false
          refreshSubscribers = []
          const userStore = useUserStore()
          userStore.logout()
          router.push('/login')
          return Promise.reject(refreshError)
        }
      } else {
        // Another request is already refreshing the token
        // Queue this request until the token is refreshed
        return new Promise((resolve) => {
          addRefreshSubscriber((token: string) => {
            originalRequest.headers.Authorization = `Bearer ${token}`
            resolve(request(originalRequest))
          })
        })
      }
    }

    // Handle other errors
    const message = error.response?.data?.message || error.message || '请求失败，请稍后再试'
    ElMessage.error(message)

    return Promise.reject(error)
  }
)

export default request
