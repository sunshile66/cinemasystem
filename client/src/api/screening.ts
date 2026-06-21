import request from './request'

export interface Screening {
  id: number
  movieId: number
  movieTitle?: string
  moviePoster?: string
  movieDuration?: number
  cinemaId: number
  cinemaName?: string
  cinemaAddress?: string
  hallId: number
  hallName?: string
  startTime: string
  endTime: string
  date: string
  language: string
  price: number
  vipPrice?: number
  status: 'ON_SALE' | 'SOLD_OUT' | 'CANCELLED' | 'ENDED'
  remainingSeats?: number
}

export interface Seat {
  id: number
  row: number
  col: number
  rowLabel: string
  colLabel: string
  type: number // 0-standard, 1-couple, 2-VIP, 3-accessible, 4-recliner
  status: number // 0-available, 1-locked, 2-sold
  price: number
}

export interface ScreeningQuery {
  page?: number
  pageSize?: number
  movieId?: number
  cinemaId?: number
  date?: string
  city?: string
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export const screeningApi = {
  /**
   * Get screening list (public)
   */
  getScreenings(query: ScreeningQuery = {}): Promise<PaginatedResult<Screening>> {
    return request.get('/public/screenings', { params: query })
  },

  /**
   * Get screening seats (public)
   */
  getScreeningSeats(id: number | string): Promise<{
    screening: Screening
    seats: Seat[]
    rows: number
    cols: number
  }> {
    return request.get(`/public/screenings/${id}/seats`)
  }
}
