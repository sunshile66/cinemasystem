import request from './request'

export interface Cinema {
  id: number
  name: string
  address: string
  city: string
  district?: string
  phone?: string
  latitude?: number
  longitude?: number
  tags: string[]
  rating?: number
  distance?: number
  hallCount?: number
  poster?: string
  createdAt: string
}

export interface CinemaQuery {
  page?: number
  pageSize?: number
  keyword?: string
  city?: string
  district?: string
  movieId?: number
  date?: string
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export const cinemaApi = {
  /**
   * Get cinema list (public)
   */
  getCinemas(query: CinemaQuery = {}): Promise<PaginatedResult<Cinema>> {
    return request.get('/public/cinemas', { params: query })
  },

  /**
   * Get cinema detail by ID (public)
   */
  getCinemaDetail(id: number | string): Promise<Cinema> {
    return request.get(`/public/cinemas/${id}`)
  },
  getCinemaDetail(id: number | string): Promise<Cinema> {
    return request.get(`/public/cinemas/${id}`)
  }
}
