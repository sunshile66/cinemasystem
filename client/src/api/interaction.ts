import request from './request'

export interface ActionData {
  targetType: 'MOVIE' | 'REVIEW' | 'COMMENT'
  targetId: number
  actionType: 'WANT_TO_SEE' | 'LIKE' | 'RATE' | 'FAVORITE'
  value?: number
}

export interface UserAction {
  id: number
  targetType: string
  targetId: number
  actionType: string
  value?: number
  createdAt: string
}

export const interactionApi = {
  /**
   * Add a user action (e.g., want to see, like, rate)
   */
  addAction(data: ActionData): Promise<UserAction> {
    return request.post('/user/actions', data)
  },

  /**
   * Remove a user action by ID
   */
  removeAction(id: number | string): Promise<void> {
    return request.delete(`/user/actions/${id}`)
  },

  /**
   * Get user's actions for a specific target
   */
  getUserActions(params?: {
    targetType?: string
    targetId?: number
    actionType?: string
  }): Promise<UserAction[]> {
    return request.get('/user/actions', { params })
  }
}
