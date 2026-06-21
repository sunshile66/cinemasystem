# CineVault 电影票务系统

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.0-blue.svg" alt="version">
  <img src="https://img.shields.io/badge/license-MIT-green.svg" alt="license">
  <img src="https://img.shields.io/badge/Java-17-orange.svg" alt="Java">
  <img src="https://img.shields.io/badge/Spring%20Boot-3.3.5-brightgreen.svg" alt="Spring Boot">
  <img src="https://img.shields.io/badge/Vue-3.4-4fc08d.svg" alt="Vue">
  <img src="https://img.shields.io/badge/TypeScript-5.5-blue.svg" alt="TypeScript">
  <img src="https://img.shields.io/badge/MySQL-8.0-4479A1.svg" alt="MySQL">
  <img src="https://img.shields.io/badge/Redis-7-red.svg" alt="Redis">
  <img src="https://img.shields.io/badge/RabbitMQ-3.12-FF6600.svg" alt="RabbitMQ">
</p>

<p align="center">
  <strong>基于 SpringBoot 3 + Vue 3 的全栈电影在线票务平台</strong>
</p>

<p align="center">
  <a href="#项目简介">项目简介</a> &bull;
  <a href="#功能概览">功能概览</a> &bull;
  <a href="#技术架构">技术架构</a> &bull;
  <a href="#快速开始">快速开始</a> &bull;
  <a href="#项目文档">项目文档</a>
</p>

---

## 项目简介

CineVault 是一个功能完备的电影在线票务系统，采用前后端分离架构，面向普通用户提供电影浏览、在线选座购票、订单管理、AI 智能推荐等核心功能，同时为影院运营人员和管理员提供完善的运营管理后台。

### 核心数据

- **64 张**数据库表，覆盖票务全业务流程
- **139 部**电影测试数据，含完整演职人员和评分
- **57 家**影院测试数据，分布全国主要城市
- **4 种**用户角色：普通用户、影院管理员、系统管理员、超级管理员

### 适用场景

- 电影票务平台的大学课程设计 / 毕业设计
- 全栈开发学习和 SpringBoot + Vue 技术栈实战
- 中小型影城在线售票系统基础框架

---

## 项目截图

<div align="center">
  <p><em>（截图占位区 —— 项目运行后替换为实际截图）</em></p>

| 首页 | 电影列表 | 电影详情 |
|:---:|:---:|:---:|
| ![首页](cinevault_home.png) | ![电影](cinevault_movies_final.png) | ![详情](cinevault_detail_v2.png) |

| 选座购票 | 用户中心 | 管理后台 |
|:---:|:---:|:---:|
| *选座页面* | *用户中心* | *管理仪表盘* |
</div>

---

## 功能概览

### 前台（普通用户）

- [x] 首页展示：Hero 大图轮播、热映影片、待映影片、票房排行、电影资讯
- [x] 电影浏览：列表筛选（类型/语言/地区/排序）、详情（演职人员/评分/排片/预告）
- [x] 影院浏览：列表展示、按城市/区域筛选、影院详情与排片
- [x] 在线选座：SVG 交互式座位图、WebSocket 实时座位状态同步、锁座倒计时
- [x] 订单管理：下单、支付、取消、退款、电子票 QR 码
- [x] 用户中心：个人资料编辑、我的优惠券、VIP 会员中心、消息通知
- [x] AI 推荐：基于 DeepSeek 的智能聊天推荐 + 协同过滤算法推荐

### 影城运营端

- [x] 影城仪表盘：经营数据概览
- [x] 排片管理：场次创建/编辑/下线
- [x] 影厅管理：影厅信息维护
- [x] 座位编辑：可视化座位布局配置
- [x] 验票功能：扫码验票 / 手动验票

### 管理员后台

- [x] 数据仪表盘：ECharts 可视化图表（售票趋势/类型分布/影院排行）
- [x] 电影管理：电影审核、上下架、信息编辑
- [x] 影院管理：影院审核、信息维护
- [x] 用户管理：用户列表、角色分配、状态管理
- [x] 订单管理：订单查询、异常处理
- [x] 类型管理：电影类型维护

### 权限系统

- [x] RBAC 权限模型：4 种角色（user / cinema_admin / admin / super_admin）
- [x] Spring Security + JWT 无状态认证：Access Token（15 分钟）+ Refresh Token（7 天）
- [x] 方法级权限注解：`@RequirePermission` 自定义注解 + AOP 切面
- [x] 接口限流保护：`@RateLimit` 注解
- [x] 操作审计日志：`@OperationLog` 注解自动记录

---

## 技术架构

```
                                CineVault 技术架构

   ┌──────────────────────────────────────────────────────────────────────────┐
   │                              客户端层 (Client)                            │
   │                                                                          │
   │   ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐               │
   │   │   Vue 3   │  │  Pinia   │  │ Element  │  │ ECharts  │               │
   │   │ (Compos-  │  │ (状态管理) │  │   Plus   │  │ (图表)   │               │
   │   │  ition)  │  │          │  │ (UI组件) │  │          │               │
   │   └──────────┘  └──────────┘  └──────────┘  └──────────┘               │
   │                         TypeScript + Vite                               │
   └────────────────────────────────┬─────────────────────────────────────────┘
                                    │  HTTP / WebSocket / REST API
   ┌────────────────────────────────┴─────────────────────────────────────────┐
   │                          反向代理 + 静态服务 (Nginx)                       │
   └────────────────────────────────┬─────────────────────────────────────────┘
                                    │
   ┌────────────────────────────────┴─────────────────────────────────────────┐
   │                           应用服务层 (Server)                             │
   │                                                                          │
   │   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐                  │
   │   │ SpringBoot 3 │  │    Spring     │  │  SpringDoc   │                  │
   │   │   (MVC)      │  │   Security   │  │  OpenAPI     │                  │
   │   └──────────────┘  └──────────────┘  └──────────────┘                  │
   │                                                                          │
   │   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐                  │
   │   │  MyBatis     │  │    JWT       │  │  WebSocket   │                  │
   │   │  Plus 3.5    │  │  (JJWT 0.12) │  │  (STOMP)     │                  │
   │   └──────────────┘  └──────────────┘  └──────────────┘                  │
   │                                                                          │
   │   ┌──────────────────────────────────────────────────────┐              │
   │   │              业务模块 (Modules)                       │              │
   │   │  Auth | Movie | Cinema | Genre | Screening | Order  │              │
   │   │          Interaction | AI (DeepSeek)                 │              │
   │   └──────────────────────────────────────────────────────┘              │
   │                                                                          │
   │   ┌──────────────────────────────────────────────────────┐              │
   │   │              AOP 横切关注点                           │              │
   │   │  @OperationLog | @RateLimit | @RequirePermission     │              │
   │   └──────────────────────────────────────────────────────┘              │
   └──────┬───────────────┬──────────────────┬────────────────────────────────┘
          │               │                  │
   ┌──────┴──────┐ ┌──────┴──────┐ ┌────────┴────────┐
   │   MySQL 8    │ │   Redis 7   │ │  RabbitMQ 3.12  │
   │  (主数据库)   │ │  (缓存/Sess-│ │   (消息队列)    │
   │  64 张表     │ │   ion)      │ │  削峰/异步通知  │
   └─────────────┘ └─────────────┘ └─────────────────┘
```

### 项目目录结构

```
movie_system/
├── client/                          # 前端项目 (Vue 3 + TS)
│   ├── src/
│   │   ├── api/                     # API 接口层 (axios)
│   │   ├── components/layout/       # 布局组件 (Header, Footer)
│   │   ├── router/                  # Vue Router 路由
│   │   ├── stores/                  # Pinia 状态管理
│   │   ├── styles/                  # 全局样式
│   │   └── views/                   # 页面视图
│   │       ├── home/                # 首页
│   │       ├── movie/               # 电影浏览
│   │       ├── cinema/              # 影院浏览
│   │       ├── booking/             # 选座购票
│   │       ├── order/               # 订单管理
│   │       ├── user/                # 用户中心
│   │       ├── auth/                # 登录注册
│   │       ├── ai/                  # AI 推荐
│   │       ├── admin/               # 管理员后台
│   │       ├── cinema-admin/        # 影城管理后台
│   │       └── error/               # 错误页面
│   ├── package.json
│   └── vite.config.ts
│
├── server/                          # 后端项目 (SpringBoot 3 + Java 17)
│   ├── movie-server-common/         # 公共模块 (安全、配置、基础类)
│   ├── movie-server-service/        # 业务模块 (服务、控制器、实体)
│   │   └── src/main/
│   │       ├── java/com/cinevault/
│   │       │   ├── MovieApplication.java
│   │       │   ├── DatabaseInitializer.java
│   │       │   ├── common/          # 公共基础 (AOP、配置、安全、异常)
│   │       │   └── modules/         # 业务模块
│   │       │       ├── ai/          # AI 聊天与推荐
│   │       │       ├── auth/        # 认证授权
│   │       │       ├── cinema/      # 影院管理
│   │       │       ├── genre/       # 类型管理
│   │       │       ├── interaction/ # 用户行为
│   │       │       ├── movie/       # 电影管理
│   │       │       ├── order/       # 订单管理
│   │       │       └── screening/   # 排片场次
│   │       └── resources/
│   │           ├── application.yml
│   │           ├── cleanup.sql      # 清表脚本
│   │           ├── schema.sql       # DDL 建表脚本
│   │           └── seed*.sql        # 种子数据
│   │
│   └── sql/                         # 数据库脚本（另存副本）
│       ├── schema.sql
│       └── seed.sql
│
├── deploy/                          # 部署配置
│   ├── nginx.conf                   # Nginx 配置
│   ├── env.example                  # 环境变量模板
│   ├── start.sh / stop.sh           # 启停脚本
│   └── deploy.bat                   # Windows 部署脚本
│
├── docs/                            # 项目文档
│   ├── features.md                  # 功能详解
│   ├── development.md               # 开发指南
│   ├── data-guide.md                # 数据初始化指南
│   ├── usage.md                     # 使用手册
│   └── deployment.md                # 部署指南
│
├── database.md                      # 数据库设计文档
└── README.md                        # 本文件
```

---

## 快速开始

### 前置条件

请确保本地已安装以下软件：

| 软件       | 最低版本 | 说明                   |
|-----------|---------|----------------------|
| Java JDK  | 17      | 后端运行环境             |
| Node.js   | 18      | 前端运行环境             |
| MySQL     | 8.0     | 数据库，端口 3306        |
| Redis     | 7.0     | 缓存，端口 6379          |
| RabbitMQ  | 3.12    | 消息队列，端口 5672      |
| Maven     | 3.9     | 后端构建（也可用 mvnw）   |
| pnpm      | 9.0     | 前端包管理               |

### 三步启动

#### 第一步：启动基础服务

确保 MySQL、Redis、RabbitMQ 服务均已启动。MySQL 中需要创建一个名为 `cinevault` 的数据库（应用程序也会在启动时自动创建）。

```bash
# MySQL 创建数据库（可选，应用程序会自动创建）
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS cinevault DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 检查 Redis
redis-cli ping   # 应返回 PONG

# 检查 RabbitMQ
rabbitmqctl status
```

#### 第二步：启动后端

```bash
cd server
./mvnw spring-boot:run -pl movie-server-service
```

后端启动时 `DatabaseInitializer` 会自动执行建表和数据填充。启动完成后：
- API 地址：`http://localhost:8080`
- Swagger 文档：`http://localhost:8080/swagger-ui.html`

#### 第三步：启动前端

```bash
cd client
pnpm install
pnpm run dev
```

前端启动后访问：`http://localhost:3000`

### 测试账号

| 角色       | 邮箱                       | 密码     |
|-----------|---------------------------|----------|
| 普通用户    | testuser@cinevault.com    | 123456   |
| 影院管理员  | testcinema@cinevault.com  | 123456   |
| 系统管理员  | admin@cinevault.com       | 123456   |

---

## 项目文档

| 文档                                    | 说明               |
|----------------------------------------|-------------------|
| [功能列表](docs/features.md)            | 完整功能清单与说明    |
| [开发指南](docs/development.md)         | 开发环境搭建与规范    |
| [数据初始化指南](docs/data-guide.md)     | 测试数据填充说明      |
| [使用手册](docs/usage.md)               | 各角色用户操作指南    |
| [部署指南](docs/deployment.md)          | 生产环境部署流程      |
| [数据库设计](database.md)               | 64 张表完整设计文档   |

---

## 技术栈明细

### 后端

| 技术           | 版本    | 用途                |
|---------------|--------|--------------------|
| Spring Boot   | 3.3.5  | 应用框架             |
| MyBatis Plus  | 3.5.7  | ORM / 数据库访问     |
| Spring Security | -     | 认证与授权           |
| JJWT          | 0.12.6 | JWT 令牌            |
| SpringDoc     | 2.6.0  | Swagger API 文档    |
| Hutool        | 5.8.29 | Java 工具库          |
| MySQL         | 8.0    | 关系型数据库          |
| Redis         | 7.0    | 缓存与分布式锁        |
| RabbitMQ      | 3.12   | 消息队列             |
| WebSocket     | -      | 实时座位状态推送       |
| DeepSeek API  | -      | AI 智能推荐          |
| Lombok        | -      | 代码简化             |

### 前端

| 技术                        | 版本    | 用途             |
|---------------------------|--------|------------------|
| Vue                       | 3.4    | UI 框架           |
| TypeScript                | 5.5    | 类型安全           |
| Vite                      | 5.3    | 构建工具           |
| Element Plus              | 2.7    | UI 组件库          |
| Pinia                     | 2.1    | 状态管理           |
| pinia-plugin-persistedstate | 3.2  | 状态持久化         |
| Vue Router                | 4.4    | 前端路由           |
| Axios                     | 1.7    | HTTP 客户端        |
| ECharts                   | 5.5    | 数据图表           |
| Sass                      | 1.77   | CSS 预处理         |

---

## License

MIT License. 本项目仅用于学习交流，请勿用于商业用途。
