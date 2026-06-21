import request from './request'

export interface Movie {
  id: number
  title: string
  titleEn?: string
  coverUrl: string
  backdropUrl?: string
  director: string
  cast: string[]
  genre: string[]
  durationMinutes: number
  language: string
  releaseDate: string
  synopsis: string
  avgRating: number
  ratingCount: number
  wantCount?: number
  status: 'coming-soon' | 'now-showing' | 'ENDED'
  trailerUrl?: string
  gallery: string[]
  createdAt: string
  updatedAt: string
}

export interface MovieQuery {
  page?: number
  pageSize?: number
  keyword?: string
  genreId?: number
  status?: string
  sortBy?: string
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export interface CastMember {
  id: number
  name: string
  nameEn?: string
  role: string
  roleName?: string
  avatar?: string
  order: number
}

export interface MediaItem {
  id: number
  type: 'IMAGE' | 'VIDEO'
  url: string
  thumbnail?: string
  title?: string
  order: number
}

export interface MovieStats {
  rating: number
  ratingCount: number
  wantToSeeCount: number
  reviewCount: number
  boxOffice?: number
  dailyBoxOffice?: number
  ranking?: number
}

export interface MovieReview {
  id: number
  userId: number
  username: string
  avatar?: string
  rating: number
  content: string
  likeCount: number
  createdAt: string
}

export interface Genre {
  id: number
  name: string
}

export const movieApi = {
  /**
   * Get movie list with pagination and filters (public)
   */
  getMovies(query: MovieQuery = {}): Promise<PaginatedResult<Movie>> {
    return request.get('/public/movies', { params: query })
  },

  /**
   * Get movie detail by ID (public)
   */
  getMovieDetail(id: number | string): Promise<Movie> {
    return request.get(`/public/movies/${id}`)
  },

  /**
   * Get movie cast & crew (public)
   */
  getMovieCast(id: number | string): Promise<CastMember[]> {
    return request.get(`/public/movies/${id}/cast`)
  },

  /**
   * Get movie media - posters & stills (public)
   */
  getMovieMedia(id: number | string): Promise<MediaItem[]> {
    return request.get(`/public/movies/${id}/media`)
  },

  /**
   * Get movie statistics (public)
   */
  getMovieStats(id: number | string): Promise<MovieStats> {
    return request.get(`/public/movies/${id}/stats`)
  },

  /**
   * Get all genres (public)
   */
  getGenres(): Promise<Genre[]> {
    return request.get('/public/genres')
  },

  /**
   * Get movie reviews (public)
   */
  getMovieReviews(id: number | string, params?: { page?: number; pageSize?: number }): Promise<PaginatedResult<MovieReview>> {
    return request.get(`/public/movies/${id}/reviews`, { params })
  },

  /**
   * Get currently showing movies
   */
  getNowShowing(query: MovieQuery = {}): Promise<PaginatedResult<Movie>> {
    return request.get('/public/movies', { params: { ...query, status: 'now-showing' } })
  },

  /**
   * Get coming soon movies
   */
  getComingSoon(query: MovieQuery = {}): Promise<PaginatedResult<Movie>> {
    return request.get('/public/movies', { params: { ...query, status: 'coming-soon' } })
  },

  /**
   * Get top rated movies
   */
  getTopRated(limit: number = 10): Promise<Movie[]> {
    return request.get('/public/movies', { params: { sortBy: 'rating', pageSize: limit } }).then((res: any) => res.data?.records || res.records || [])
  }
}
