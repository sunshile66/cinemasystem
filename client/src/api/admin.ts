import request from './request'

export const adminApi = {
  // Dashboard
  getDashboard: () => request.get('/admin/dashboard'),

  // Users
  getUsers: (params: any) => request.get('/admin/users', { params }),
  updateUserStatus: (id: number, data: any) => request.put(`/admin/users/${id}/status`, data),

  // Movies admin
  getMovies: (params: any) => request.get('/admin/movies', { params }),
  auditMovie: (id: number, data: any) => request.put(`/admin/movies/${id}/audit`, data),
  deleteMovie: (id: number) => request.delete(`/admin/movies/${id}`),

  // Cinemas admin
  getCinemas: (params: any) => request.get('/admin/cinemas', { params }),
  auditCinema: (id: number, data: any) => request.put(`/admin/cinemas/${id}/audit`, data),

  // Orders admin
  getOrders: (params: any) => request.get('/admin/orders', { params }),
  refundOrder: (id: number, data: any) => request.put(`/admin/orders/${id}/refund`, data),

  // Genres admin
  getGenres: (params?: any) => request.get('/admin/genres', { params }),
  createGenre: (data: any) => request.post('/admin/genres', data),
  updateGenre: (id: number, data: any) => request.put(`/admin/genres/${id}`, data),
  deleteGenre: (id: number) => request.delete(`/admin/genres/${id}`),
}
