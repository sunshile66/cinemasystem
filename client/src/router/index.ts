import { createRouter, createWebHistory, type RouteRecordRaw } from 'vue-router'

const routes: RouteRecordRaw[] = [
  {
    path: '/',
    name: 'home',
    component: () => import('@/views/home/Index.vue'),
    meta: { title: 'CineVault - 首页' }
  },
  {
    path: '/movies',
    name: 'movies',
    component: () => import('@/views/movie/Index.vue'),
    meta: { title: '电影列表' }
  },
  {
    path: '/movies/:id',
    name: 'movieDetail',
    component: () => import('@/views/movie/Detail.vue'),
    meta: { title: '电影详情' }
  },
  {
    path: '/cinemas',
    name: 'cinemas',
    component: () => import('@/views/cinema/Index.vue'),
    meta: { title: '影院列表' }
  },
  {
    path: '/cinemas/:id',
    name: 'cinema-detail',
    component: () => import('@/views/cinema/Detail.vue'),
    meta: { title: '影院详情' }
  },
  {
    path: '/login',
    name: 'login',
    component: () => import('@/views/auth/Login.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'register',
    component: () => import('@/views/auth/Register.vue'),
    meta: { title: '注册' }
  },
  // AI Chat
  {
    path: '/ai',
    name: 'aiChat',
    component: () => import('@/views/ai/Chat.vue'),
    meta: { title: 'AI 推荐' }
  },
  // Booking routes
  {
    path: '/booking/:screeningId',
    name: 'SeatSelect',
    component: () => import('@/views/booking/SeatSelect.vue'),
    meta: { title: '选择座位', requiresAuth: true }
  },
  {
    path: '/booking/:screeningId/confirm',
    name: 'OrderConfirm',
    component: () => import('@/views/booking/OrderConfirm.vue'),
    meta: { title: '确认订单', requiresAuth: true }
  },
  // User routes (wrapped in Layout with sidebar)
  {
    path: '/user',
    name: 'user',
    component: () => import('@/views/user/Layout.vue'),
    redirect: '/user/profile',
    meta: { title: '用户中心', requiresAuth: true },
    children: [
      {
        path: 'profile',
        name: 'userProfile',
        component: () => import('@/views/user/Profile.vue'),
        meta: { title: '个人信息', requiresAuth: true }
      },
      {
        path: 'orders',
        name: 'userOrders',
        component: () => import('@/views/order/Index.vue'),
        meta: { title: '我的订单', requiresAuth: true }
      },
      {
        path: 'orders/:id',
        name: 'orderDetail',
        component: () => import('@/views/order/Detail.vue'),
        meta: { title: '订单详情', requiresAuth: true }
      },
      {
        path: 'coupons',
        name: 'userCoupons',
        component: () => import('@/views/user/Coupons.vue'),
        meta: { title: '我的优惠券', requiresAuth: true }
      },
      {
        path: 'vip',
        name: 'userVip',
        component: () => import('@/views/user/Vip.vue'),
        meta: { title: 'VIP会员', requiresAuth: true }
      },
      {
        path: 'messages',
        name: 'userMessages',
        component: () => import('@/views/user/Messages.vue'),
        meta: { title: '消息中心', requiresAuth: true }
      }
    ]
  },
  // Admin routes
  {
    path: '/admin',
    name: 'admin',
    redirect: '/admin/dashboard',
    meta: { title: '管理员后台' },
    children: [
      {
        path: 'dashboard',
        name: 'adminDashboard',
        component: () => import('@/views/admin/Dashboard.vue'),
        meta: { title: '管理仪表盘' }
      },
      {
        path: 'movies',
        name: 'adminMovies',
        component: () => import('@/views/admin/Movies.vue'),
        meta: { title: '电影管理' }
      },
      {
        path: 'cinemas',
        name: 'adminCinemas',
        component: () => import('@/views/admin/Cinemas.vue'),
        meta: { title: '影院管理' }
      },
      {
        path: 'users',
        name: 'adminUsers',
        component: () => import('@/views/admin/Users.vue'),
        meta: { title: '用户管理' }
      },
      {
        path: 'orders',
        name: 'adminOrders',
        component: () => import('@/views/admin/Orders.vue'),
        meta: { title: '订单管理' }
      },
      {
        path: 'genres',
        name: 'adminGenres',
        component: () => import('@/views/admin/Genres.vue'),
        meta: { title: '类型管理' }
      }
    ]
  },
  {
    path: '/cinema-admin',
    name: 'cinemaAdmin',
    redirect: '/cinema-admin/dashboard',
    meta: { title: '影院管理后台' },
    children: [
      {
        path: 'dashboard',
        name: 'cinemaAdminDashboard',
        component: () => import('@/views/cinema-admin/Dashboard.vue'),
        meta: { title: '影院仪表盘' }
      },
      {
        path: 'screenings',
        name: 'cinemaAdminScreenings',
        component: () => import('@/views/cinema-admin/Screenings.vue'),
        meta: { title: '排片管理' }
      },
      {
        path: 'halls',
        name: 'cinemaAdminHalls',
        component: () => import('@/views/cinema-admin/Halls.vue'),
        meta: { title: '影厅管理' }
      },
      {
        path: 'halls/:id/seats',
        name: 'cinemaAdminSeats',
        component: () => import('@/views/cinema-admin/Seats.vue'),
        meta: { title: '座位管理' }
      },
      {
        path: 'verify',
        name: 'cinemaAdminVerify',
        component: () => import('@/views/cinema-admin/Verify.vue'),
        meta: { title: '验票' }
      }
    ]
  },
  // 404 catch-all
  {
    path: '/:pathMatch(.*)*',
    name: 'notFound',
    component: () => import('@/views/error/404.vue'),
    meta: { title: '页面未找到' }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

// Auth guard - redirect to login if route requires auth
router.beforeEach((to, _from, next) => {
  if (to.meta.requiresAuth) {
    // Lazy-load store to avoid circular dependency at module init time
    import('@/stores/user').then(({ useUserStore }) => {
      const userStore = useUserStore()
      if (!userStore.isLoggedIn) {
        next({ path: '/login', query: { redirect: to.fullPath } })
      } else {
        next()
      }
    }).catch(() => {
      next('/login')
    })
    return
  }
  next()
})

// Dynamic document title
router.afterEach((to) => {
  const title = (to.meta.title as string) || 'CineVault'
  document.title = title
})

export default router
