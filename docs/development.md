# CineVault 开发指南

> 本文档面向开发者，介绍 CineVault 项目的开发环境搭建、项目结构、运行方式和开发规范。

---

## 目录

- [1. 环境要求](#1-环境要求)
- [2. 项目结构详解](#2-项目结构详解)
- [3. 搭建开发环境](#3-搭建开发环境)
- [4. 数据库初始化](#4-数据库初始化)
- [5. 运行项目](#5-运行项目)
- [6. API 文档](#6-api-文档)
- [7. 代码规范](#7-代码规范)
- [8. Git 工作流](#8-git-工作流)

---

## 1. 环境要求

### 1.1 必需软件

| 软件        | 最低版本    | 推荐版本      | 说明                       |
|------------|-----------|-------------|--------------------------|
| Java JDK   | 17        | 17.0.x LTS  | Spring Boot 3.3 要求 Java 17+ |
| Node.js    | 18        | 20 LTS      | Vue 3 + Vite 构建运行环境     |
| MySQL      | 8.0       | 8.0.33+     | 主数据库，需开启 InnoDB        |
| Redis      | 6.0       | 7.0+        | 缓存与分布式锁                 |
| RabbitMQ   | 3.9       | 3.12+       | 消息队列                     |
| Maven      | 3.8       | 3.9+        | 后端项目构建（也可使用内置 mvnw） |
| pnpm       | 8.0       | 9.0+        | 前端包管理器                   |

### 1.2 推荐开发工具

| 工具                 | 用途                  |
|---------------------|----------------------|
| IntelliJ IDEA       | 后端 Java 开发          |
| VS Code             | 前端 Vue / TS 开发      |
| Navicat / DBeaver   | 数据库管理              |
| RedisInsight        | Redis 可视化管理        |
| Postman / Apifox    | API 调试               |
| RabbitMQ Management | 消息队列管理（端口 15672） |

### 1.3 快速安装（Windows）

```powershell
# Java 17
winget install EclipseAdoptium.Temurin.17.JDK

# Node.js 20
winget install OpenJS.NodeJS.LTS
npm install -g pnpm

# MySQL 8.0
winget install Oracle.MySQL

# Redis (Windows 可下载 Windows 版或使用 WSL)
# 推荐使用 WSL2 安装 Redis

# RabbitMQ (需先安装 Erlang)
winget install Erlang.Erlang
winget install RabbitMQ.RabbitMQServer
```

### 1.4 快速安装（macOS）

```bash
# Java 17
brew install openjdk@17

# Node.js 20
brew install node@20
npm install -g pnpm

# MySQL
brew install mysql@8.0

# Redis
brew install redis

# RabbitMQ
brew install rabbitmq

# Maven
brew install maven
```

---

## 2. 项目结构详解

### 2.1 总体结构

```
movie_system/
├── server/                    # 后端项目（Maven 多模块）
│   ├── pom.xml                # 父 POM，Spring Boot 3.3.5
│   ├── movie-server-common/   # 公共模块
│   └── movie-server-service/  # 业务模块（启动入口）
│
├── client/                    # 前端项目（Vite + Vue 3）
│
├── deploy/                    # 部署配置
│
├── docs/                      # 项目文档
│
├── sql/                       # SQL 脚本（另存副本）
│   ├── schema.sql             # DDL 建表
│   └── seed.sql               # 种子数据
│
└── database.md                # 数据库设计文档
```

### 2.2 后端模块详解

#### movie-server-common（公共模块）

```
movie-server-common/src/main/java/com/cinevault/
├── common/
│   ├── annotation/            # 自定义注解
│   │   ├── OperationLog.java      # 操作日志注解
│   │   ├── RateLimit.java         # 限流注解
│   │   └── RequirePermission.java # 权限校验注解
│   ├── aspect/                # AOP 切面
│   │   ├── OperationLogAspect.java
│   │   ├── PermissionAspect.java
│   │   └── RateLimitAspect.java
│   ├── base/                  # 基础类
│   │   ├── BaseController.java    # 控制器基类
│   │   └── BaseEntity.java        # 实体基类（id, createTime, updateTime, deletedAt）
│   ├── config/                # 配置类
│   │   ├── MyBatisPlusConfig.java     # MP 分页/乐观锁/自动填充
│   │   ├── RedisConfig.java           # Redis 序列化配置
│   │   ├── SecurityConfig.java        # Spring Security + JWT 无状态认证
│   │   ├── WebMvcConfig.java          # CORS + 静态资源
│   │   └── WebSocketConfig.java       # STOMP WebSocket
│   ├── exception/             # 异常处理
│   │   ├── BusinessException.java     # 业务异常
│   │   └── GlobalExceptionHandler.java # 全局异常处理器
│   ├── response/              # 统一响应
│   │   ├── ApiResponse.java          # 通用响应体
│   │   └── PageResponse.java         # 分页响应体
│   └── security/              # 安全组件
│       ├── JwtAuthFilter.java        # JWT 认证过滤器
│       ├── JwtTokenProvider.java     # JWT 令牌生成/解析
│       ├── SecurityUtils.java        # 安全工具类
│       └── UserDetailsServiceImpl.java # 用户详情加载
```

**关键设计模式**：

- **AOP 横切关注点**：权限校验、限流、审计日志均通过注解 + 切面实现，业务代码无侵入
- **统一响应格式**：`ApiResponse<T>` 封装所有 API 返回，`PageResponse<T>` 处理分页
- **BaseEntity 软删除**：MyBatis Plus 逻辑删除自动在 `deletedAt` 写入时间戳

#### movie-server-service（业务模块）

```
movie-server-service/src/main/java/com/cinevault/
├── MovieApplication.java         # SpringBoot 启动类（@SpringBootApplication + @EnableAsync）
├── DatabaseInitializer.java      # 数据库初始化器（CommandLineRunner）
│
└── modules/                      # 按领域划分的业务模块
    ├── ai/                       # AI 推荐模块
    │   ├── config/DeepSeekConfig.java       # DeepSeek API 配置
    │   ├── controller/AiController.java     # AI 接口控制器
    │   ├── service/AiService.java           # AI 聊天 + 协同过滤
    │   └── dto/                             # 请求/响应 DTO
    │
    ├── auth/                     # 认证模块
    │   ├── controller/AuthController.java   # 登录/注册/刷新令牌/登出
    │   ├── service/AuthService.java         # 认证业务逻辑
    │   ├── entity/User.java                 # 用户实体 (mv_users)
    │   └── dto/                             # LoginDTO, RegisterDTO 等
    │
    ├── movie/                    # 电影模块
    │   ├── controller/MovieController.java  # 电影 CRUD
    │   ├── service/MovieService.java        # 电影业务逻辑
    │   ├── entity/                          # Movie, CastCrew, MovieMedia, MovieRating
    │   ├── mapper/                          # MyBatis Mapper 接口
    │   └── dto/                             # MovieQueryDTO 等
    │
    ├── cinema/                   # 影院模块
    │   ├── controller/CinemaController.java
    │   ├── service/CinemaService.java
    │   ├── entity/Cinema.java
    │   └── mapper/
    │
    ├── genre/                    # 类型模块
    │   ├── controller/GenreController.java
    │   ├── service/GenreService.java
    │   └── entity/Genre.java, MovieGenre.java
    │
    ├── screening/                # 排片/场次模块
    │   ├── controller/ScreeningController.java
    │   ├── service/ScreeningService.java
    │   ├── entity/Screening.java, Hall.java, HallSeat.java, ScreeningSeat.java
    │   └── dto/                             # ScreeningBatchDTO 等
    │
    ├── order/                    # 订单模块
    │   ├── controller/OrderController.java
    │   ├── service/OrderService.java
    │   ├── entity/Order.java, OrderItem.java
    │   └── dto/                             # CreateOrderDTO 等
    │
    └── interaction/              # 用户行为模块
        ├── controller/InteractionController.java
        ├── service/InteractionService.java
        ├── entity/UserAction.java
        └── mapper/
```

**资源文件**：

```
movie-server-service/src/main/resources/
├── application.yml          # 开发环境配置
├── application-prod.yml     # 生产环境配置（通过环境变量注入敏感值）
├── cleanup.sql              # 清表脚本（DatabaseInitializer 最先执行）
├── schema.sql               # 完整 DDL（64 张表）
├── seed.sql                 # 基础种子数据
├── seed-extra.sql           # 额外种子数据
├── seed-massive.sql         # 大量电影数据 (12 条 INSERT)
├── seed-massive-cast.sql    # 大量演职人员数据
├── seed-massive-extra.sql   # 额外大量数据
├── seed-massive-final.sql   # 最终补全数据
├── seed-massive-halls.sql   # 影厅数据
├── seed-massive-screenings.sql # 排片场次数据
└── seed-ai.sql              # AI 推荐相关数据
```

### 2.3 前端项目详解

```
client/
├── package.json              # 依赖配置 (Vue 3.4, Element Plus 2.7, ECharts 5.5, etc.)
├── tsconfig.json             # TypeScript 配置
├── vite.config.ts            # Vite 配置 (端口 3000, API 代理到 8080)
├── index.html                # HTML 入口
│
└── src/
    ├── main.ts               # 应用入口（创建 App, 注册 Pinia/Router/ElementPlus）
    ├── App.vue               # 根组件（Header + Footer + RouterView）
    ├── vite-env.d.ts         # Vite 类型声明
    │
    ├── styles/
    │   └── global.scss       # 全局样式文件
    │
    ├── router/
    │   └── index.ts          # 路由配置（~30 条路由 + 导航守卫）
    │
    ├── stores/               # Pinia 状态管理
    │   ├── app.ts            # 应用状态（城市、主题、侧边栏、搜索）
    │   └── user.ts           # 用户状态（Token、角色、VIP、余额等）
    │
    ├── api/                  # API 接口层
    │   ├── request.ts        # Axios 实例 + 拦截器（Token 注入 + 401 自动刷新）
    │   ├── auth.ts           # 认证接口
    │   ├── movie.ts          # 电影接口
    │   ├── cinema.ts         # 影院接口
    │   ├── screening.ts      # 排片/座位接口
    │   ├── order.ts          # 订单接口
    │   ├── user.ts           # 用户中心接口
    │   ├── interaction.ts    # 用户行为接口
    │   ├── admin.ts          # 管理员接口
    │   ├── cinema-admin.ts   # 影院管理员接口
    │   └── ai.ts             # AI 聊天接口
    │
    ├── components/           # 公共组件
    │   └── layout/
    │       ├── AppHeader.vue # 顶部导航栏（菜单、搜素、城市切换、用户头像下拉）
    │       └── AppFooter.vue # 页脚
    │
    └── views/                # 页面视图（按功能分组）
        ├── home/Index.vue            # 首页
        ├── movie/Index.vue           # 电影列表
        ├── movie/Detail.vue          # 电影详情
        ├── cinema/Index.vue          # 影院列表
        ├── cinema/Detail.vue         # 影院详情
        ├── booking/SeatSelect.vue    # 选座页面
        ├── booking/OrderConfirm.vue  # 订单确认
        ├── order/Index.vue           # 用户订单列表
        ├── order/Detail.vue          # 订单详情
        ├── auth/Login.vue            # 登录
        ├── auth/Register.vue         # 注册
        ├── ai/Chat.vue               # AI 聊天
        ├── user/Layout.vue           # 用户中心布局（侧边栏）
        ├── user/Profile.vue          # 个人信息
        ├── user/Coupons.vue          # 优惠券
        ├── user/Vip.vue              # VIP 会员
        ├── user/Messages.vue         # 消息通知
        ├── admin/Dashboard.vue       # 管理仪表盘
        ├── admin/Movies.vue          # 电影管理
        ├── admin/Cinemas.vue         # 影院管理
        ├── admin/Users.vue           # 用户管理
        ├── admin/Orders.vue          # 订单管理
        ├── admin/Genres.vue          # 类型管理
        ├── cinema-admin/Dashboard.vue    # 影城仪表盘
        ├── cinema-admin/Screenings.vue   # 排片管理
        ├── cinema-admin/Halls.vue        # 影厅管理
        ├── cinema-admin/Seats.vue        # 座位管理
        ├── cinema-admin/Verify.vue       # 验票
        └── error/404.vue                 # 404 页面
```

**关键设计模式**：

- **Pinia 状态持久化**：`pinia-plugin-persistedstate` 将关键状态（城市、Token、用户信息）自动持久化到 localStorage
- **请求拦截器自动化**：`request.ts` 自动在请求头注入 `Authorization: Bearer`，收到 401 自动用 Refresh Token 刷新，失败则跳转登录
- **路由懒加载**：所有视图组件使用 `() => import(...)` 动态导入，按需加载
- **导航守卫**：`router.beforeEach` 检查 `requiresAuth` 元信息，未登录用户重定向到登录页

### 2.4 前后端交互接口

所有 API 接口统一以 `/api/v1/` 为前缀，按模块分组：

| 模块             | 路径前缀                 | 说明           |
|-----------------|------------------------|---------------|
| 认证             | `/api/v1/auth/`        | 公开接口        |
| 公开资源          | `/api/v1/public/`      | 无需认证可访问   |
| 用户端           | `/api/v1/user/`        | 需认证          |
| 购票             | `/api/v1/booking/`     | 需认证          |
| 管理员           | `/api/v1/admin/`       | 需 admin 角色   |
| 影院管理         | `/api/v1/cinema-admin/` | 需 cinema_admin |
| AI 推荐          | `/api/v1/ai/`          | 需认证          |
| WebSocket        | `/ws/`                  | STOMP 协议     |

**Vite 代理配置** (`vite.config.ts`)：

```typescript
server: {
  port: 3000,
  proxy: {
    '/api': {
      target: 'http://localhost:8080',
      changeOrigin: true
    }
  }
}
```

---

## 3. 搭建开发环境

### 3.1 克隆项目

```bash
# 如果是 Git 管理
git clone <your-repo-url> movie_system
cd movie_system
```

### 3.2 启动基础服务

#### MySQL

```bash
# Windows: 确保 MySQL 服务已启动
net start MySQL80

# macOS
brew services start mysql@8.0

# Linux
sudo systemctl start mysql
```

创建数据库（应用程序 `DatabaseInitializer` 也会自动创建）：

```sql
CREATE DATABASE IF NOT EXISTS cinevault
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
```

#### Redis

```bash
# Windows: 下载 Windows 版 Redis 并启动
redis-server.exe

# macOS
brew services start redis

# Linux
sudo systemctl start redis
```

验证：`redis-cli ping` 应返回 `PONG`。

#### RabbitMQ

```bash
# macOS
brew services start rabbitmq

# Linux
sudo systemctl start rabbitmq-server
```

默认管理界面：`http://localhost:15672`（用户名/密码：guest/guest）

### 3.3 配置环境变量（可选）

AI 功能需要 DeepSeek API 密钥。如果暂时不需要 AI 功能，可以跳过此步骤。

```bash
# 设置 DeepSeek API Key
export DEEPSEEK_API_KEY=sk-your-deepseek-api-key
```

或在 `application.yml` 中直接修改（仅开发环境）：

```yaml
deepseek:
  api-key: sk-your-deepseek-api-key
```

---

## 4. 数据库初始化

### 4.1 自动初始化（推荐）

后端启动时，`DatabaseInitializer`（实现 `CommandLineRunner`）会自动执行以下步骤：

1. **清理**：执行 `cleanup.sql` 删除所有旧表
2. **建表**：执行 `schema.sql` 创建全部 64 张表
3. **基础种子**：执行 `seed.sql` 填充基础数据（角色、权限、示例用户）
4. **扩展种子**：执行 `seed-extra.sql` 填充额外数据
5. **海量数据**：依次执行 `seed-massive*.sql` 文件填充 139 部电影、影院、影厅、排片等
6. **密码修正**：将种子用户的 BCrypt 密码统一设置为 `123456`

> **注意**：首次启动或需要重置数据时，确保 MySQL 服务已运行。`DatabaseInitializer` 中 `setContinueOnError(true)` 确保即使某些 SQL 已执行过也不会中断。

### 4.2 手动初始化

如果需要手动初始化数据，根据你的 MySQL 用户密码修改连接信息：

```bash
# 进入 server/sql 目录
cd server/sql

# 执行建表
mysql -u root -p cinevault < schema.sql

# 执行种子数据
mysql -u root -p cinevault < seed.sql
```

### 4.3 数据库连接配置

开发环境连接信息（`application.yml`）：

```yaml
datasource:
  url: jdbc:mysql://localhost:3306/cinevault?createDatabaseIfNotExist=true&useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
  username: root
  password: 123456
```

如果你的 MySQL 密码不同，请修改 `application.yml` 或通过环境变量覆盖。

---

## 5. 运行项目

### 5.1 启动后端

**方式一：使用 Maven Wrapper（推荐，无需安装 Maven）**

```bash
cd server

# 编译并运行
./mvnw spring-boot:run -pl movie-server-service

# 或者先打包再运行
./mvnw package -DskipTests -pl movie-server-service
java -jar movie-server-service/target/movie-server-service-1.0.0-SNAPSHOT.jar
```

**方式二：使用系统 Maven**

```bash
cd server
mvn spring-boot:run -pl movie-server-service
```

**方式三：在 IntelliJ IDEA 中运行**

1. 打开 `server` 目录作为 Maven 项目
2. 找到 `com.cinevault.MovieApplication` 主类
3. 右键运行或 Debug

**启动成功标志**：

```
INFO  ... : Started MovieApplication in 12.345 seconds
INFO  ... : Initializing database schema...
INFO  ... : Database schema initialization completed.
INFO  ... : Loading seed data...
INFO  ... : Seed data loaded successfully.
```

### 5.2 启动前端

```bash
cd client

# 安装依赖（仅首次）
pnpm install

# 启动开发服务器
pnpm run dev
```

启动后访问：`http://localhost:3000`

**Vite 开发服务器特性**：
- 热模块替换（HMR）：修改代码无需刷新浏览器
- API 代理：`/api` 请求自动代理到 `http://localhost:8080`
- TypeScript 错误即时反馈

### 5.3 验证项目运行

1. 访问 `http://localhost:3000` —— 应看到首页，展示热映影片、待映影片等
2. 访问 `http://localhost:8080/swagger-ui.html` —— 应看到 Swagger API 文档
3. 使用测试账号 `admin@cinevault.com` / `123456` 登录
4. 访问 `http://localhost:3000/admin/dashboard` —— 应看到管理仪表盘

### 5.4 构建生产版本

**后端**：

```bash
cd server
./mvnw package -DskipTests
# JAR 位于: movie-server-service/target/movie-server-service-1.0.0-SNAPSHOT.jar
```

**前端**：

```bash
cd client
pnpm run build
# 产物位于: dist/
```

---

## 6. API 文档

### 6.1 Swagger UI

启动后端后，访问 `http://localhost:8080/swagger-ui.html` 即可查看完整的 API 接口文档。

**配置**（`application.yml`）：

```yaml
springdoc:
  api-docs:
    path: /v3/api-docs
  swagger-ui:
    path: /swagger-ui.html
    tags-sorter: alpha       # 按字母排序
    operations-sorter: alpha
  packages-to-scan: com.cinevault.modules  # 扫描的包
```

### 6.2 API 响应格式

所有接口统一响应格式：

```json
{
  "code": 200,
  "message": "操作成功",
  "data": { ... }
}
```

分页接口额外包含分页信息：

```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "records": [ ... ],
    "total": 100,
    "size": 20,
    "current": 1
  }
}
```

### 6.3 认证请求示例

```bash
# 登录获取 Access Token
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"email":"admin@cinevault.com","password":"123456"}'

# 返回
{
  "code": 200,
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiJ9...",
    "refreshToken": "eyJhbGciOiJIUzI1NiJ9...",
    "userInfo": { "id": 1, "email": "...", "role": "admin" }
  }
}

# 携带 Token 访问需要认证的接口
curl http://localhost:8080/api/v1/user/profile \
  -H 'Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...'
```

---

## 7. 代码规范

### 7.1 后端 Java 规范

#### 命名规范

| 类型        | 规范                          | 示例                                  |
|------------|------------------------------|--------------------------------------|
| 包名        | 全小写，点分隔                   | `com.cinevault.modules.movie`         |
| 类名        | 大驼峰 (PascalCase)            | `MovieController`, `CinemaService`    |
| 方法名       | 小驼峰 (camelCase)             | `findById()`, `createOrder()`         |
| 变量名       | 小驼峰                          | `movieName`, `totalAmount`            |
| 常量        | 全大写，下划线分隔                | `MAX_RECOMMENDATIONS`, `POSITIVE_ACTIONS` |
| 实体类       | 与表名对应，大驼峰               | `User` → `mv_users`                  |
| 数据库字段    | 下划线 (snake_case)            | `password_hash`, `create_time`        |

#### 包结构规范

```
com.cinevault
├── common                      # 公共模块
│   ├── annotation/             # 注解
│   ├── aspect/                 # 切面
│   ├── base/                   # 基类
│   ├── config/                 # 配置类
│   ├── exception/              # 异常
│   ├── response/               # 响应体
│   └── security/               # 安全
└── modules                     # 业务模块
    └── {domain}/               # 领域（如 movie, cinema）
        ├── controller/         # 控制器
        ├── service/            # 服务
        ├── mapper/             # 数据访问
        ├── entity/             # 实体
        └── dto/                # 数据传输对象
```

#### 编码规范

- **Lombok**：使用 `@Data`、`@Slf4j`、`@RequiredArgsConstructor` 简化代码
- **构造注入**：使用 `@RequiredArgsConstructor` 代替 `@Autowired`
- **MyBatis Plus**：使用 `LambdaQueryWrapper` 避免字符串字段名
- **异常处理**：业务异常抛出 `BusinessException`，由 `GlobalExceptionHandler` 统一处理
- **返回值**：Controller 方法返回 `ApiResponse<T>` 统一封装

#### 日志规范

```java
@Slf4j
public class SomeService {
    public void doSomething() {
        log.info("Processing order: {}", orderId);
        log.warn("Low seat availability: screening={}", screeningId);
        log.error("Payment failed: order={}", orderId, exception);
    }
}
```

### 7.2 前端 Vue/TypeScript 规范

#### 目录规范

| 目录           | 用途                      |
|---------------|--------------------------|
| `api/`        | API 接口函数（按模块分文件）   |
| `components/` | 可复用组件                  |
| `views/`      | 页面级组件（按功能分组）       |
| `stores/`     | Pinia 状态管理             |
| `router/`     | 路由配置                   |
| `styles/`     | 全局样式                   |

#### 命名规范

| 类型        | 规范               | 示例                              |
|------------|-------------------|-----------------------------------|
| 组件文件     | PascalCase        | `SeatSelect.vue`, `AppHeader.vue` |
| API 文件    | kebab-case        | `cinema-admin.ts`, `auth.ts`      |
| Store 文件  | kebab-case        | `app.ts`, `user.ts`              |
| 组合式函数    | `use` 前缀         | `useUserStore()`, `useAppStore()`  |
| 事件处理     | `handle` 前缀       | `handleLogin()`, `handleSelect()`  |
| CSS 类      | BEM 命名法         | `.hero-banner__slide--active`      |

#### UI 组件

- 使用 **Element Plus** 组件库，避免自定义原生组件
- 表单验证使用 Element Plus 的 `el-form` 规则
- 响应式布局使用 Element Plus 的 `el-row` / `el-col` 栅格系统

#### 样式

- 全局样式写在 `styles/global.scss`
- 组件样式使用 `<style scoped lang="scss">`
- 主题色彩变量定义在全局 SCSS 中

### 7.3 Git 提交规范

提交信息遵循 `type(scope): description` 格式：

| Type       | 说明                          |
|------------|------------------------------|
| `feat`     | 新功能                        |
| `fix`      | Bug 修复                      |
| `docs`     | 文档更新                       |
| `style`    | 代码格式（不影响功能）            |
| `refactor` | 重构（既非新功能也非 Bug 修复）   |
| `perf`     | 性能优化                       |
| `test`     | 测试相关                       |
| `chore`    | 构建过程或辅助工具变动            |

示例：

```
feat(order): 添加订单退款功能
fix(auth): 修复 JWT 过期时未正确刷新的问题
docs(readme): 更新项目架构图
refactor(movie): 优化电影列表查询性能
```

---

## 8. Git 工作流

### 8.1 分支策略

```
main          # 主分支，保护分支，只允许通过 PR 合并
├── dev       # 开发分支，日常开发汇总
├── feature/* # 功能分支，从 dev 切出，完成后 PR 到 dev
├── fix/*     # Bug 修复分支，从 dev 切出
└── release/* # 发布分支，从 dev 切出
```

### 8.2 开发流程

1. **创建功能分支**：
   ```bash
   git checkout dev
   git pull origin dev
   git checkout -b feature/my-feature
   ```

2. **日常开发**：
   ```bash
   # 开发代码...
   git add .
   git commit -m "feat(module): 功能描述"
   git push origin feature/my-feature
   ```

3. **提交 Pull Request**：
   - 目标分支：`dev`
   - PR 标题遵循 Commit 规范
   - PR 描述包含：变更内容、测试说明、关联 Issue

4. **合并后清理**：
   ```bash
   git checkout dev
   git pull origin dev
   git branch -d feature/my-feature
   ```

### 8.3 代码审查要点

- 检查业务逻辑是否正确
- 检查异常处理是否完善
- 检查数据库操作是否考虑性能（索引、N+1 查询）
- 检查前端交互是否符合 UI 设计
- 检查是否遵循代码规范

---

## 附录：常见问题

### A. 端口被占用

```bash
# Windows 查看端口占用
netstat -ano | findstr :8080
# macOS/Linux
lsof -i :8080
```

修改后端端口可在 `application.yml` 中设置 `server.port`；前端端口在 `vite.config.ts` 中设置。

### B. MySQL 连接失败

检查：
1. MySQL 服务是否启动
2. `application.yml` 中用户名密码是否正确
3. 数据库 `cinevault` 是否存在（应用程序会自动创建）
4. MySQL 是否允许密码认证（`mysql_native_password`）

### C. 前端启动后 API 请求 404

确保后端已启动，`vite.config.ts` 中的代理配置正确：

```typescript
proxy: {
  '/api': {
    target: 'http://localhost:8080',
    changeOrigin: true
  }
}
```

### D. AI 功能不可用

AI 功能需要初始化 `seed-ai.sql` 中的种子数据。检查 `application.yml` 中的 DeepSeek API Key 配置。如果没有 API Key，可以设置占位值（该功能将不可用但不影响其他功能）。

---

> 本文档面向开发者，最后更新：2026 年 6 月。
