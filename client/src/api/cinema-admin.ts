import request from './request'

export interface ScreeningAdmin {
  id: number
  movieId: number
  movieTitle: string
  moviePoster?: string
  movieDuration?: number
  hallId: number
  hallName: string
  cinemaId: number
  startTime: string
  endTime: string
  date: string
  language: string
  price: number
  totalSeats: number
  availableSeats: number
  soldSeats: number
  status: string
}

export interface Hall {
  id: number
  name: string
  type: string // STANDARD, IMAX, 3D, 4DX, VIP
  rows: number
  cols: number
  totalSeats: number
  status: string
  cinemaId: number
}

export interface SeatAdmin {
  id: number
  row: number
  col: number
  rowLabel: string
  colLabel: string
  type: number // 0-standard, 1-couple, 2-VIP, 3-accessible, 4-recliner
  status: number // 0-available, 1-maintenance, 2-disabled
}

export interface DashboardData {
  todayOrderCount: number
  todayRevenue: number
  occupancyRate: number
  pendingVerifyCount: number
  todayScreenings: ScreeningAdmin[]
}

export interface VerifyOrderResult {
  id: number
  orderNo: string
  movieTitle: string
  moviePoster: string
  cinemaName: string
  hallName: string
  startTime: string
  seats: Array<{
    seatId: number
    rowLabel: string
    colLabel: string
    seatType: number
  }>
  totalPrice: number
  status: number
  statusLabel: string
}

export interface PaginatedResult<T> {
  records: T[]
  total: number
  page: number
  size: number
  pages: number
}

export const cinemaAdminApi = {
  getDashboard: () => request.get('/cinema-admin/dashboard'),
  getScreenings: (params: any) => request.get('/cinema-admin/screenings', { params }),
  createScreening: (data: any) => request.post('/cinema-admin/screenings', data),
  batchCreateScreenings: (data: any) => request.post('/cinema-admin/screenings/batch', data),
  deleteScreening: (id: number) => request.delete(`/cinema-admin/screenings/${id}`),
  getHalls: () => request.get('/cinema-admin/halls'),
  createHall: (data: any) => request.post('/cinema-admin/halls', data),
  updateHall: (id: number, data: any) => request.put(`/cinema-admin/halls/${id}`, data),
  deleteHall: (id: number) => request.delete(`/cinema-admin/halls/${id}`),
  getHallSeats: (hallId: number) => request.get(`/cinema-admin/halls/${hallId}/seats`),
  updateHallSeats: (hallId: number, data: any) => request.put(`/cinema-admin/halls/${hallId}/seats`, data),
  verifyTicket: (code: string) => request.get(`/cinema-admin/orders/${code}`),
  confirmVerify: (orderId: number) => request.put(`/cinema-admin/orders/${orderId}/verify`),
}
