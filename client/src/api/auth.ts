import request from './request'
import type { UserInfo } from '@/stores/user'

export interface LoginParams {
  username: string
  password: string
}

export interface RegisterParams {
  username: string
  password: string
  email: string
  nickname?: string
}

export interface AuthResult {
  token: string
  refreshToken: string
  userInfo: UserInfo
}

export interface RefreshResult {
  token: string
  refreshToken: string
}

export const authApi = {
  /**
   * User login
   */
  login(params: LoginParams): Promise<AuthResult> {
    return request.post('/auth/login', params)
  },

  /**
   * User registration
   */
  register(params: RegisterParams): Promise<AuthResult> {
    return request.post('/auth/register', params)
  },

  /**
   * Refresh access token
   */
  refreshToken(refreshToken: string): Promise<RefreshResult> {
    return request.post('/auth/refresh', { refreshToken })
  },

  /**
   * Get current user info
   */
  getUserInfo(): Promise<UserInfo> {
    return request.get('/auth/me')
  },

  /**
   * Logout (invalidate refresh token on server)
   */
  logout(): Promise<void> {
    return request.post('/auth/logout')
  }
}
