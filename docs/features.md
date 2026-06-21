# CineVault 功能清单

> 本文档基于系统实际实现的代码和路由，列出 CineVault 电影票务系统的所有功能模块及其详细说明。

---

## 目录

- [1. 首页展示](#1-首页展示)
- [2. 电影浏览](#2-电影浏览)
- [3. 影院浏览](#3-影院浏览)
- [4. 选座购票](#4-选座购票)
- [5. 订单管理](#5-订单管理)
- [6. 用户中心](#6-用户中心)
- [7. 影城运营端](#7-影城运营端)
- [8. 管理员后台](#8-管理员后台)
- [9. AI 智能推荐](#9-ai-智能推荐)
- [10. 权限与安全](#10-权限与安全)
- [11. 系统基础设施](#11-系统基础设施)

---

## 1. 首页展示

**路由**: `/` | **视图文件**: `src/views/home/Index.vue`

首页是用户进入系统的入口，承载内容发现和引流功能。

| 功能模块       | 说明                                                              | 实现状态 |
|---------------|------------------------------------------------------------------|---------|
| Hero 轮播     | 大图轮播展示热门推荐影片，支持自动播放和手动切换                        | 已实现    |
| 热映影片       | 展示当前正在上映的电影列表，包含海报、片名、评分、购票入口                | 已实现    |
| 待映影片       | 展示即将上映的电影，支持想看预约                                       | 已实现    |
| 票房排行       | 展示当前周期票房排名 Top N                                           | 已实现    |
| 电影资讯       | 展示电影相关新闻和动态，关联 `mv_movie_news` 表                       | 已实现    |
| 城市切换       | 顶部导航栏城市选择，影响影院和排片数据（默认北京）                        | 已实现    |
| 全局搜索       | 顶部导航栏搜索框，支持电影名称搜索                                     | 已实现    |

**数据来源 API**：

- `GET /api/v1/public/movies/now-playing` — 热映影片
- `GET /api/v1/public/movies/coming-soon` — 待映影片
- `GET /api/v1/public/movies/box-office` — 票房排行
- `GET /api/v1/public/movies/news` — 电影资讯

---

## 2. 电影浏览

**路由**: `/movies` 列表页 | `/movies/:id` 详情页
**视图文件**: `src/views/movie/Index.vue` / `Detail.vue`

### 2.1 电影列表

| 功能       | 说明                                                        |
|-----------|------------------------------------------------------------|
| 分类筛选    | 按电影类型（动作/喜剧/科幻等）筛选，数据来自 `mv_genres`             |
| 语言筛选    | 按语言筛选，数据来自 `mv_movie_languages`                        |
| 地区筛选    | 按制片地区筛选                                                  |
| 多维度排序   | 支持按热度、评分、上映时间、票房等排序                               |
| 分页加载    | 分页展示电影列表，支持滚动加载                                    |
| 搜索       | 支持电影名称关键词搜索                                           |

**API**：`GET /api/v1/public/movies?page=1&size=20&genre=1&sort=rating`

### 2.2 电影详情

| 功能         | 说明                                                           | 关联表               |
|-------------|---------------------------------------------------------------|---------------------|
| 基本信息      | 片名、海报、简介、时长、语言、上映日期、制片地区                          | `mv_movies`          |
| 演职人员      | 导演、编剧、主演等，含角色名和照片                                   | `mv_cast_crew`       |
| 电影评分      | 平均评分、评分人数、评分分布                                       | `mv_movie_ratings`   |
| 电影媒体      | 剧照、海报、预告片等素材                                          | `mv_movie_media`     |
| 排片信息      | 当前可购票的场次列表，按日期和影院排列                                | `mv_screenings`      |
| 用户交互      | 想看、已看、收藏、点赞                                            | `mv_user_actions`    |
| 用户评分      | 用户对电影的评分和评论                                            | `mv_movie_ratings`   |
| 相关推荐      | 同类型相关电影推荐                                                | —                    |

**API**：
- `GET /api/v1/public/movies/{id}` — 电影详情
- `GET /api/v1/public/movies/{id}/cast` — 演职人员
- `GET /api/v1/public/movies/{id}/ratings` — 评分列表
- `GET /api/v1/public/movies/{id}/screenings` — 排片列表

---

## 3. 影院浏览

**路由**: `/cinemas` 列表页 | `/cinemas/:id` 详情页
**视图文件**: `src/views/cinema/Index.vue` / `Detail.vue`

### 3.1 影院列表

| 功能       | 说明                                                 | 关联表             |
|-----------|-----------------------------------------------------|-------------------|
| 城市筛选    | 按城市筛选影院，与首页城市切换联动                        | `mv_cinemas`      |
| 区域筛选    | 在城市下按行政区筛选                                    | `mv_cinemas`      |
| 品牌筛选    | 按影院品牌筛选                                        | `mv_cinema_brands` |
| 距离排序    | 按用户位置距离排序（需授权位置）                          | —                 |
| 评分排序    | 按影院评分排序                                         | —                 |

**API**：`GET /api/v1/public/cinemas?city=北京&district=朝阳区&page=1&size=20`

### 3.2 影院详情

| 功能         | 说明                                                 | 关联表               |
|-------------|-----------------------------------------------------|---------------------|
| 基本信息      | 影院名称、地址、电话、营业时间、设施列表                   | `mv_cinemas`         |
| 今日排片      | 当天所有场次，含时间、影厅、电影、价格、剩余座位              | `mv_screenings`      |
| 影厅列表      | 各影厅基本信息和设施                                    | `mv_halls`           |
| 地图位置      | 影院位置地图展示                                       | —                   |
| 用户评价      | 用户对该影院的评分和评价                                 | —                   |

**API**：`GET /api/v1/public/cinemas/{id}` — 影院详情含排片

---

## 4. 选座购票

**路由**: `/booking/:screeningId` 选座 | `/booking/:screeningId/confirm` 确认订单
**视图文件**: `src/views/booking/SeatSelect.vue` / `OrderConfirm.vue`

选座购票是系统的核心业务流程，采用 SVG 交互式座位图和 WebSocket 实时通信。

### 4.1 座位选择

| 功能             | 说明                                                              | 技术实现                    |
|-----------------|------------------------------------------------------------------|---------------------------|
| SVG 座位图       | 可视化影厅座位布局，按行列排列，不同区域颜色区分                        | SVG + Vue 动态渲染          |
| 实时座位状态      | 显示可选(绿)、已售(红)、锁定中(黄)等状态                              | `mv_screening_seats`       |
| 锁座机制         | 用户点击座位后 15 分钟锁定，超时自动释放                               | Redis + 定时任务           |
| 倒计时           | 选座页面显示剩余锁定时间，倒计时结束前需完成支付                         | 前端 setInterval + 后端校验  |
| 实时状态同步      | 多个用户同时选座时，座位状态实时更新，避免冲突                           | WebSocket (STOMP)          |
| 价格分区         | 不同区域不同价格（前排/中间/后排），基于 `mv_seat_pricing_zones`       | 价格标签 SVG 渲染           |
| 座位偏好         | 记录用户座位偏好，下次选座时优先推荐                                   | `mv_user_seat_prefs`       |
| 座位限制         | 单次最多选 6 个座位的限制                                            | 前端校验 + 后端校验          |

**API**：
- `GET /api/v1/public/screenings/{id}/seats` — 获取座位布局和状态
- `POST /api/v1/booking/lock-seat` — 锁定座位
- WebSocket `/ws/screening/{id}` — 实时座位状态推送

### 4.2 订单确认

| 功能           | 说明                                                        |
|---------------|------------------------------------------------------------|
| 订单摘要        | 展示选中的座位、电影信息、影院、场次时间、单价、总价               |
| 优惠券选择      | 展示可用优惠券列表，选择后自动计算优惠金额                         |
| 最终确认        | 确认后生成订单，进入支付流程                                     |
| 价格明细        | 票价 + 服务费 - 优惠券折扣 = 实付金额                           |

**API**：
- `GET /api/v1/user/coupons/available` — 获取可用优惠券
- `POST /api/v1/booking/create-order` — 创建订单

---

## 5. 订单管理

**路由**: `/user/orders` 列表 | `/user/orders/:id` 详情
**视图文件**: `src/views/order/Index.vue` / `Detail.vue`

### 5.1 订单列表

| 功能         | 说明                                                | 关联表         |
|-------------|----------------------------------------------------|---------------|
| 订单列表      | 展示用户全部订单，按时间倒序                            | `mv_orders`    |
| 状态筛选      | 按状态筛选：全部/待支付/已支付/已完成/已取消/已退款         | —             |
| 分页加载      | 分页展示历史订单                                       | —             |
| 快捷操作      | 待支付订单可直接支付或取消                               | —             |

### 5.2 订单详情

| 功能         | 说明                                                | 关联表           |
|-------------|----------------------------------------------------|-----------------|
| 订单信息      | 订单号、下单时间、支付时间、状态                        | `mv_orders`      |
| 票务信息      | 电影、影院、影厅、场次时间、座位号                      | `mv_order_items` |
| 金额明细      | 票价、服务费、优惠券、实付金额                          | `mv_orders`      |
| 电子票 QR    | 生成电子票二维码，电影院凭此验票                        | 前端 QR 生成      |
| 支付操作      | 待支付订单可跳转支付                                   | —               |
| 取消操作      | 待支付订单可取消，已支付订单在开场前可申请退款             | —               |
| 退款          | 已支付订单在开场前支持退款，退款至账户余额                 | —               |

**API**：
- `GET /api/v1/user/orders` — 订单列表
- `GET /api/v1/user/orders/{id}` — 订单详情
- `POST /api/v1/booking/pay/{orderId}` — 支付订单
- `POST /api/v1/booking/cancel/{orderId}` — 取消订单
- `POST /api/v1/user/orders/{id}/refund` — 申请退款

---

## 6. 用户中心

**路由**: `/user/*` 系列 | **布局视图**: `src/views/user/Layout.vue`

用户中心采用侧边栏布局，包含以下子页面：

### 6.1 个人信息

**路由**: `/user/profile` | **视图**: `src/views/user/Profile.vue`

| 功能       | 说明                                                 |
|-----------|-----------------------------------------------------|
| 基本资料    | 昵称、邮箱、手机号、头像编辑                              |
| 实名认证    | 姓名和身份证号认证（`mv_user_kyc`）                      |
| 账户余额    | 展示余额和积分                                        |
| 修改密码    | 修改登录密码                                          |
| 观影统计    | 累计观影次数、消费金额统计                                |

### 6.2 我的优惠券

**路由**: `/user/coupons` | **视图**: `src/views/user/Coupons.vue`

| 功能         | 说明                                               | 关联表               |
|-------------|---------------------------------------------------|---------------------|
| 优惠券列表    | 展示已领取的优惠券，含面额、有效期、使用条件              | `mv_user_coupons`    |
| 状态筛选      | 可用/已使用/已过期                                   | —                   |
| 优惠券详情    | 使用条件、适用范围、有效期                             | `mv_coupon_templates` |

### 6.3 VIP 会员中心

**路由**: `/user/vip` | **视图**: `src/views/user/Vip.vue`

| 功能         | 说明                                               | 关联表               |
|-------------|---------------------------------------------------|---------------------|
| 会员等级      | 展示当前 VIP 等级和权益                              | `mv_user_vip`        |
| 等级对比      | 各等级权益对比表                                     | `mv_vip_tiers`       |
| 升级进度      | 距离下一级的消费差距                                  | —                   |
| 订阅管理      | 管理订阅计划                                        | `mv_user_subscriptions` |

### 6.4 消息通知

**路由**: `/user/messages` | **视图**: `src/views/user/Messages.vue`

| 功能       | 说明                                               | 关联表               |
|-----------|---------------------------------------------------|---------------------|
| 消息列表    | 系统通知、订单通知、促销通知                           | `mv_notifications`   |
| 已读/未读   | 消息阅读状态切换                                     | —                   |
| 消息详情    | 查看消息完整内容                                     | —                   |
| 批量操作    | 全部标为已读、删除                                    | —                   |

### 6.5 我的片单

| 功能       | 说明                                               | 关联表                |
|-----------|---------------------------------------------------|----------------------|
| 创建片单    | 创建自定义片单（如"必看清单"）                          | `mv_user_watchlists`  |
| 管理片单    | 添加/移除电影                                       | `mv_watchlist_movies` |
| 片单分享    | 生成片单分享链接                                     | —                    |

---

## 7. 影城运营端

**路由前缀**: `/cinema-admin/*` | **角色**: `cinema_admin`

影城运营端供影院工作人员使用，管理排片、影厅、座位和验票等日常业务。

### 7.1 运营仪表盘

**路由**: `/cinema-admin/dashboard` | **视图**: `src/views/cinema-admin/Dashboard.vue`

| 功能         | 说明                                   |
|-------------|---------------------------------------|
| 今日概览      | 今日场次数、销量、上座率、收入              |
| 场次统计      | 各场次售票进度                          |
| 近期趋势      | 近 7 天/30 天售票趋势图                  |

### 7.2 排片管理

**路由**: `/cinema-admin/screenings` | **视图**: `src/views/cinema-admin/Screenings.vue`

| 功能         | 说明                                   | 关联表            |
|-------------|---------------------------------------|------------------|
| 排片列表      | 查看当前已排场次，按日期筛选             | `mv_screenings`   |
| 新增排片      | 选择电影、影厅、时间段，创建新场次        | `mv_screenings`   |
| 编辑排片      | 修改场次时间、价格                      | `mv_screenings`   |
| 下线场次      | 取消未开场的场次，自动处理已购票退款       | `mv_screenings`   |
| 批量排片      | 批量创建多天排片                        | `ScreeningBatchDTO` |
| 动态定价      | 根据时段、日期设置不同价格               | `mv_pricing_rules`  |

### 7.3 影厅管理

**路由**: `/cinema-admin/halls` | **视图**: `src/views/cinema-admin/Halls.vue`

| 功能       | 说明                                   | 关联表       |
|-----------|---------------------------------------|------------|
| 影厅列表    | 影院下所有影厅列表                       | `mv_halls`  |
| 新增影厅    | 创建新影厅，含名称、类型（IMAX/3D/普通等）  | `mv_halls`  |
| 编辑影厅    | 修改影厅信息                            | `mv_halls`  |

### 7.4 座位管理

**路由**: `/cinema-admin/halls/:id/seats` | **视图**: `src/views/cinema-admin/Seats.vue`

| 功能         | 说明                                             | 关联表            |
|-------------|-------------------------------------------------|------------------|
| 可视化编辑器  | 网格化座位编辑界面，拖拽式管理                       | `mv_hall_seats`   |
| 添加行列      | 动态增删座位行列                                    | `mv_hall_seats`   |
| 座位类型      | 标记座位类型（普通/情侣座/残疾人座）                   | `mv_hall_seats`   |
| 价格分区      | 为不同区域座位设置不同价格                            | `mv_seat_pricing_zones` |
| 禁用座位      | 标记不可用座位（维护/损坏）                           | `mv_hall_seats`   |

### 7.5 验票

**路由**: `/cinema-admin/verify` | **视图**: `src/views/cinema-admin/Verify.vue`

| 功能       | 说明                                           |
|-----------|-----------------------------------------------|
| 扫码验票    | 扫描用户电子票 QR 码，验证订单有效性                |
| 手动验票    | 输入订单号或票号手动验证                            |
| 验票记录    | 查看验票历史记录                                   |
| 防重复验票  | 同一张票不可重复验证                               |

**API**：
- `GET /api/v1/cinema-admin/dashboard` — 仪表盘数据
- `GET/POST /api/v1/cinema-admin/screenings` — 排片管理
- `GET/POST/PUT /api/v1/cinema-admin/halls` — 影厅管理
- `GET/PUT /api/v1/cinema-admin/halls/{id}/seats` — 座位管理
- `POST /api/v1/cinema-admin/verify-ticket` — 验票

---

## 8. 管理员后台

**路由前缀**: `/admin/*` | **角色**: `admin` / `super_admin`

系统管理员后台提供全局数据管理和业务审核功能。

### 8.1 数据仪表盘

**路由**: `/admin/dashboard` | **视图**: `src/views/admin/Dashboard.vue`

使用 ECharts 实现丰富的数据可视化：

| 图表             | 说明                                   | 数据来源                  |
|-----------------|---------------------------------------|-------------------------|
| 售票趋势图        | 近 30 天每日售票数量折线图                | `mv_orders`             |
| 电影类型分布       | 上映电影的类型占比饼图                    | `mv_movie_genres`       |
| 影院销售排行       | 各影院销售额柱状图                       | `mv_orders`             |
| 上座率统计        | 各影厅平均上座率                         | `mv_screenings`         |
| 收入统计          | 总收入、日均收入、环比增长                 | `mv_orders`             |
| 用户增长趋势       | 新注册用户数趋势                         | `mv_users`              |

### 8.2 电影管理

**路由**: `/admin/movies` | **视图**: `src/views/admin/Movies.vue`

| 功能         | 说明                                           |
|-------------|-----------------------------------------------|
| 电影列表      | 所有电影列表，支持搜索和筛选                        |
| 电影审核      | 审核新添加的电影信息，通过后上架                     |
| 编辑电影      | 修改电影信息（名称、描述、海报、演职人员等）            |
| 上下架       | 控制电影的上架/下架状态                            |
| 删除电影      | 软删除（逻辑删除）                                 |
| 添加电影      | 手动添加新电影                                    |

### 8.3 影院管理

**路由**: `/admin/cinemas` | **视图**: `src/views/admin/Cinemas.vue`

| 功能         | 说明                                           | 关联表                |
|-------------|-----------------------------------------------|----------------------|
| 影院列表      | 所有影院列表，支持城市筛选                          | `mv_cinemas`         |
| 影院审核      | 审核新增影院，包括证照审核                          | `mv_cinema_documents` |
| 编辑影院      | 修改影院基本信息                                  | `mv_cinemas`         |
| 状态管理      | 启用/停用影院                                    | `mv_cinemas`         |
| 品牌管理      | 影院品牌维护                                     | `mv_cinema_brands`   |

### 8.4 用户管理

**路由**: `/admin/users` | **视图**: `src/views/admin/Users.vue`

| 功能         | 说明                                           | 关联表        |
|-------------|-----------------------------------------------|-------------|
| 用户列表      | 所有用户列表，支持搜索（邮箱/昵称）                   | `mv_users`   |
| 角色分配      | 为用户分配角色（user / cinema_admin / admin）     | `mv_roles`   |
| 状态管理      | 启用/禁用用户账号                                 | `mv_users`   |
| 用户详情      | 查看用户详细信息和消费记录                          | —           |

### 8.5 订单管理

**路由**: `/admin/orders` | **视图**: `src/views/admin/Orders.vue`

| 功能         | 说明                                           | 关联表        |
|-------------|-----------------------------------------------|-------------|
| 订单列表      | 全局订单列表，支持按状态/时间/影院等搜索              | `mv_orders`  |
| 订单详情      | 查看订单完整信息                                  | `mv_orders`  |
| 异常处理      | 人工处理异常订单（支付异常、退款异常等）               | —           |
| 退款审核      | 审核用户退款申请                                   | `mv_orders`  |

### 8.6 类型管理

**路由**: `/admin/genres` | **视图**: `src/views/admin/Genres.vue`

| 功能       | 说明                                           | 关联表       |
|-----------|-----------------------------------------------|------------|
| 类型列表    | 所有电影类型列表                                  | `mv_genres` |
| 新增类型    | 添加新电影类型                                    | `mv_genres` |
| 编辑类型    | 修改类型名称和描述                                | `mv_genres` |
| 删除类型    | 删除未使用的类型                                  | `mv_genres` |

**API**：
- `GET /api/v1/admin/dashboard` — 仪表盘统计数据
- `GET/POST/PUT/DELETE /api/v1/admin/movies` — 电影管理
- `GET/POST/PUT /api/v1/admin/cinemas` — 影院管理
- `GET/PUT /api/v1/admin/users` — 用户管理
- `GET /api/v1/admin/orders` — 订单管理
- `GET/POST/PUT/DELETE /api/v1/admin/genres` — 类型管理

---

## 9. AI 智能推荐

**路由**: `/ai` | **视图**: `src/views/ai/Chat.vue`
**后端**: `com.cinevault.modules.ai`

### 9.1 DeepSeek AI 聊天

| 功能           | 说明                                                      |
|---------------|----------------------------------------------------------|
| 智能对话        | 用户可以通过对话获取电影推荐、影讯查询等帮助                      |
| 上下文理解      | DeepSeek 大语言模型提供自然语言理解                            |
| 电影推荐        | 根据用户描述偏好，AI 推荐合适的电影                              |
| 流式响应        | 支持流式返回（Server-Sent Events），实时显示 AI 回复            |

**配置** (`application.yml`)：
```yaml
deepseek:
  api-key: ${DEEPSEEK_API_KEY:sk-placeholder}
  base-url: https://api.deepseek.com
  model: deepseek-chat
```

### 9.2 协同过滤推荐

| 功能           | 说明                                                      |
|---------------|----------------------------------------------------------|
| 用户相似度计算   | 基于用户行为（收藏、点赞、想看、已看）计算用户间相似度             |
| 协同过滤        | 找到相似用户群体，提取他们共同喜欢的电影作为推荐                   |
| 个性化推荐      | 为用户生成个性化电影推荐列表，最大 10 部                         |
| 最小行为门槛    | 用户至少 2 次行为记录才启动协同过滤推荐                          |
| 正面行为权重    | 收藏(1)、点赞(3)、想看(4)、已看(5) 视为正面行为                  |

**算法流程**（实现于 `AiService.recommendMovies()`）：
1. 获取当前用户的交互电影 ID 集合
2. 找出对这些电影有过正面行为的其他用户（最多 20 个相似用户）
3. 计算相似用户的电影偏好权重
4. 过滤当前用户已交互的电影，按推荐分数排序
5. 返回 Top 10 推荐结果

### 9.3 热门推荐

| 功能       | 说明                                           |
|-----------|-----------------------------------------------|
| 热门推荐    | 基于全站评分和热度，为未登录用户提供热门电影推荐         |
| 数据来源    | `mv_movie_ratings` + 电影热度得分                |

**API**：
- `POST /api/v1/ai/chat` — AI 聊天
- `GET /api/v1/ai/recommend` — 个性化推荐 (需登录)
- `GET /api/v1/public/ai/popular` — 热门推荐 (公开)

---

## 10. 权限与安全

### 10.1 角色体系 (RBAC)

| 角色              | 角色码            | 权限范围                           |
|------------------|------------------|-----------------------------------|
| 普通用户 (User)    | `user`           | 电影浏览、购票、个人中心              |
| 影院管理员         | `cinema_admin`   | 所属影院排片、影厅、座位管理、验票      |
| 系统管理员 (Admin) | `admin`          | 全局管理：电影/影院/用户/订单/类型     |
| 超级管理员         | `super_admin`    | 全部权限 + 角色权限分配               |

**关联表**：`mv_roles` → `mv_permissions` → `mv_role_permissions`

### 10.2 认证机制

| 功能             | 说明                                              | 实现                            |
|-----------------|--------------------------------------------------|--------------------------------|
| JWT 令牌认证      | 无状态认证，登录后获取 Access + Refresh Token         | `JwtTokenProvider`             |
| Access Token    | 15 分钟有效，用于 API 请求                           | `jwt.access-expiration: 900000` |
| Refresh Token   | 7 天有效，用于刷新 Access Token                      | `jwt.refresh-expiration: 604800000` |
| 自动刷新         | 前端 Axios 拦截器检测 401 后自动刷新 Token            | `src/api/request.ts`            |
| 密码加密         | BCrypt 加密存储                                    | `BCryptPasswordEncoder`         |
| 登出            | 清除 Token，使 Refresh Token 失效                   | —                              |

### 10.3 安全防护

| 功能           | 说明                                              | 实现                              |
|---------------|--------------------------------------------------|----------------------------------|
| 权限注解        | `@RequirePermission` 自定义注解 + AOP 方法级鉴权     | `PermissionAspect`               |
| 接口限流        | `@RateLimit` 注解实现接口级别限流                     | `RateLimitAspect`                |
| 操作审计        | `@OperationLog` 注解自动记录操作日志                  | `OperationLogAspect`             |
| CORS 跨域      | Spring Security 配置允许跨域                        | `SecurityConfig.corsConfigurationSource()` |
| 无状态会话      | `SessionCreationPolicy.STATELESS`                  | `SecurityConfig`                 |
| CSRF 禁用      | REST API 无状态，禁用 CSRF                          | `SecurityConfig`                 |

### 10.4 公开接口

以下接口路径无需认证即可访问：
- `/api/v1/auth/**` — 登录、注册、令牌刷新
- `/api/v1/public/**` — 电影列表、影院列表、排片查询等公开数据
- `/swagger-ui/**`, `/v3/api-docs/**` — API 文档
- `/ws/**` — WebSocket
- `/actuator/health` — 健康检查

---

## 11. 系统基础设施

### 11.1 数据库

- **引擎**: MySQL 8.0 InnoDB
- **字符集**: utf8mb4_unicode_ci
- **总表数**: 64 张（核心业务 44 张 + 高级功能 20 张）
- **设计模式**: 应用层维护关联关系（不使用物理外键），逻辑删除 + 审计日志

详细设计见 [database.md](../database.md)。

### 11.2 缓存 (Redis)

| 用途         | 说明                                   |
|-------------|---------------------------------------|
| 座位锁       | 选座时 Redis 分布式锁，15 分钟自动过期     |
| 热门数据      | 电影列表、影院列表等高频数据缓存            |
| Token 黑名单 | 登出后的令牌失效管理                      |

### 11.3 消息队列 (RabbitMQ)

| 用途         | 说明                                   |
|-------------|---------------------------------------|
| 订单通知      | 下单成功/支付成功 异步通知用户             |
| 退款处理      | 退款异步处理，削峰填谷                      |
| 邮件/短信    | 异步发送通知                             |

### 11.4 WebSocket

| 用途           | 说明                                               |
|---------------|---------------------------------------------------|
| 座位状态同步    | STOMP 协议，`/ws/screening/{id}` 频道广播座位变化      |
| 协议           | STOMP over WebSocket                              |

### 11.5 API 文档 (Swagger)

- **地址**: `http://localhost:8080/swagger-ui.html`
- **规范**: OpenAPI 3.0 (SpringDoc 2.6.0)
- **扫描包**: `com.cinevault.modules`

### 11.6 文件上传

- **最大文件**: 100MB
- **最大请求**: 200MB
- **用途**: 海报上传、用户头像、影院证照

---

## 附录：数据库表清单

| 分类         | 数量 | 表名示例                                                                     |
|-------------|-----|-----------------------------------------------------------------------------|
| 基础架构      | 3   | `mv_roles`, `mv_permissions`, `mv_role_permissions`                          |
| 用户与认证    | 5   | `mv_users`, `mv_user_kyc`, `mv_user_seat_prefs`, `mv_user_watchlists`, `mv_watchlist_movies` |
| 影城管理      | 5   | `mv_cinemas`, `mv_cinema_documents`, `mv_cinema_brands`, `mv_cinema_brand_maps`, `mv_cinema_loyalty` |
| 影厅与座位    | 3   | `mv_halls`, `mv_hall_seats`, `mv_seat_pricing_zones`                         |
| 电影内容      | 9   | `mv_movies`, `mv_genres`, `mv_movie_genres`, `mv_cast_crew`, `mv_movie_media`, `mv_movie_ratings`, `mv_movie_news`, 等 |
| 排片与定价    | 4   | `mv_screenings`, `mv_screening_seats`, `mv_pricing_rules`, `mv_price_alerts`  |
| 订单与支付    | 4   | `mv_orders`, `mv_order_items`, `mv_group_purchases`, `mv_group_purchase_members` |
| 优惠与兑换    | 4   | `mv_coupon_templates`, `mv_user_coupons`, `mv_redeem_batches`, `mv_redeem_codes` |
| 会员与订阅    | 4   | `mv_vip_tiers`, `mv_user_vip`, `mv_subscription_plans`, `mv_user_subscriptions` |
| 互动与成就    | 3   | `mv_user_actions`, `mv_badges`, `mv_user_badge_awards`                        |
| 客服与帮助    | 4   | `mv_support_tickets`, `mv_support_messages`, `mv_help_categories`, `mv_help_articles` |
| 营销与反馈    | 3   | `mv_promotions`, `mv_promotion_movies`, `mv_user_feedback`                    |
| 通知系统      | 3   | `mv_notify_templates`, `mv_notify_logs`, `mv_notifications`                   |
| 卖品商城      | 4   | `mv_concessions`, `mv_concession_products`, `mv_concession_orders`, `mv_concession_order_items` |
| 系统日志      | 2   | `mv_audit_logs`, `mv_screening_reminders`                                     |

---

> 本文档根据系统实际实现整理，最后更新：2026 年 6 月。
