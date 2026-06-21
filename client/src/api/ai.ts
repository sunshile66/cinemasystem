import request from './request'
import type { Movie } from './movie'

export interface ChatResponse {
  reply: string
  movies?: Movie[]
}

export const aiApi = {
  /**
   * Send a chat message to the AI assistant
   */
  chat(message: string): Promise<ChatResponse> {
    return request.post('/ai/chat', { message })
  },

  /**
   * Get popular movie recommendations (public)
   */
  getPopular(): Promise<Movie[]> {
    return request.get('/public/ai/popular')
  }
}
