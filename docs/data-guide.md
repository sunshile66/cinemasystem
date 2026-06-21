# CineVault 数据初始化指南

> 本文档详细介绍 CineVault 系统的测试数据初始化机制，包括自动初始化原理、种子数据说明、自定义测试数据的方法。

---

## 目录

- [1. 数据初始化机制](#1-数据初始化机制)
- [2. 数据库连接信息](#2-数据库连接信息)
- [3. 种子数据文件说明](#3-种子数据文件说明)
- [4. 测试数据统计](#4-测试数据统计)
- [5. 自定义测试数据](#5-自定义测试数据)
- [6. 数据重置方法](#6-数据重置方法)
- [7. 测试账号与密码](#7-测试账号与密码)

---

## 1. 数据初始化机制

### 1.1 自动初始化

CineVault 后端在启动时通过 `DatabaseInitializer`（位于 `com.cinevault.DatabaseInitializer`）自动完成数据库初始化。该类实现了 `CommandLineRunner` 接口，在 Spring Boot 启动后自动执行。

**执行顺序**：

```
Step 1: 清表      → cleanup.sql       (删除所有旧表，容错执行)
Step 2: 建表      → schema.sql        (创建 64 张表)
Step 3: 基础种子   → seed.sql          (角色、权限、示例用户等)
Step 4: 扩展种子   → seed-extra.sql    (扩展数据)
Step 5: 大量电影   → seed-massive.sql  (批量电影数据)
Step 6: 演职人员   → seed-massive-cast.sql
Step 7: 额外数据   → seed-massive-extra.sql
Step 8: 补全数据   → seed-massive-final.sql
Step 9: 影厅数据   → seed-massive-halls.sql
Step 10: 排片数据  → seed-massive-screenings.sql
Step 11: AI 数据   → seed-ai.sql
Step 12: 密码修正  → 将种子用户 BCrypt 密码统一设置为 123456
```

**容错设计**：每一步都使用 `setContinueOnError(true)`，即使某一步因数据已存在而失败，后续步骤仍会继续执行。这意味着：
- 首次启动：完整执行所有初始化步骤
- 后续启动：SQL 执行可能因表已存在而报错，但会被忽略，不会覆盖已有数据

**关键源码**（`DatabaseInitializer.run()`）：

```java
ResourceDatabasePopulator populator = new ResourceDatabasePopulator();
populator.addScript(new ClassPathResource("schema.sql"));
populator.setContinueOnError(true);       // 容错执行
populator.setIgnoreFailedDrops(true);     // 忽略 DROP 失败
populator.execute(dataSource);
```

### 1.2 初始化触发条件

只要有数据库连接，`DatabaseInitializer` 就会在每次应用启动时执行。如果想跳过初始化（例如保留已有数据），可以：

1. **临时禁用**：在 `application.yml` 中修改数据库 URL 指向一个空数据库
2. **手动启动**：注释掉 `DatabaseInitializer` 类的 `@Component` 注解
3. **生产模式**：生产配置文件 `application-prod.yml` 不包含 `DatabaseInitializer` 的执行逻辑（需手动执行 SQL 脚本）

---

## 2. 数据库连接信息

### 2.1 开发环境默认配置

| 配置项        | 默认值                                                   |
|-------------|--------------------------------------------------------|
| 数据库类型     | MySQL 8.0                                               |
| 数据库名       | `cinevault`                                             |
| 主机          | `localhost`                                             |
| 端口          | `3306`                                                  |
| 用户名        | `root`                                                  |
| 密码          | `123456`                                                |
| 字符集        | `utf8mb4_unicode_ci`                                    |
| 引擎          | InnoDB                                                  |

### 2.2 连接字符串

```
jdbc:mysql://localhost:3306/cinevault?createDatabaseIfNotExist=true&useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
```

### 2.3 修改数据库连接

编辑文件：`server/movie-server-service/src/main/resources/application.yml`

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/cinevault?...    # 修改主机/端口/库名
    username: root                                    # 修改用户名
    password: your_password_here                      # 修改密码
```

### 2.4 远程/自定义数据库

如果你的数据库不在本地：

```yaml
spring:
  datasource:
    url: jdbc:mysql://192.168.1.100:3306/cinevault?createDatabaseIfNotExist=true&useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
    username: cinevault_user
    password: StrongPassword123
```

---

## 3. 种子数据文件说明

### 3.1 种子文件位置

种子数据文件存放在两个位置（内容相同）：

1. **运行时使用**：`server/movie-server-service/src/main/resources/` — 打包在 JAR 中的 classpath 资源
2. **手动使用副本**：`server/sql/` — 可直接用 MySQL 客户端执行的副本

### 3.2 各文件详细说明

#### cleanup.sql — 清表脚本

```
作用：删除所有已存在的表，为全新建表做准备
执行时机：每次启动最先执行
容错：表不存在时不会报错（DROP TABLE IF EXISTS）
```

#### schema.sql — 建表脚本（1133 行）

```
作用：创建全部 64 张数据库表
内容：每张表包含完整的字段定义、类型、注释、默认值、索引
设计原则：
  - 表名统一使用 mv_ 前缀
  - 所有表包含 create_time、update_time 时间戳字段
  - 关键表包含 deleted_at 逻辑删除字段
  - 不建立物理外键，关联关系由应用层维护
  - 根据查询模式建立合适的索引
```

**表分类**：

| 分类            | 表数量 | 示例                                   |
|----------------|-------|---------------------------------------|
| 权限体系         | 3     | `mv_roles`, `mv_permissions`, `mv_role_permissions` |
| 用户体系         | 5     | `mv_users`, `mv_user_kyc`, `mv_user_watchlists` 等  |
| 影院管理         | 5     | `mv_cinemas`, `mv_cinema_documents` 等            |
| 影厅座位         | 3     | `mv_halls`, `mv_hall_seats`, `mv_seat_pricing_zones` |
| 电影内容         | 9     | `mv_movies`, `mv_cast_crew`, `mv_movie_ratings` 等  |
| 排片定价         | 4     | `mv_screenings`, `mv_screening_seats` 等           |
| 订单支付         | 4     | `mv_orders`, `mv_order_items` 等                  |
| 优惠兑换         | 4     | `mv_coupon_templates`, `mv_user_coupons` 等        |
| VIP 订阅        | 4     | `mv_vip_tiers`, `mv_user_vip`, `mv_subscription_plans` 等 |
| 互动成就         | 3     | `mv_user_actions`, `mv_badges`, `mv_user_badge_awards` |
| 客服帮助         | 4     | `mv_support_tickets`, `mv_help_articles` 等        |
| 营销反馈         | 3     | `mv_promotions`, `mv_user_feedback` 等            |
| 通知系统         | 3     | `mv_notify_templates`, `mv_notifications` 等       |
| 卖品商城         | 4     | `mv_concessions`, `mv_concession_orders` 等        |
| 系统日志         | 2     | `mv_audit_logs`, `mv_screening_reminders`           |
| **合计**        | **64** |                                                  |

#### seed.sql — 基础种子数据

```
作用：填充系统运行必需的基础数据
内容：
  - 角色数据（user, cinema_admin, admin, super_admin）
  - 权限数据（各模块的增删改查权限）
  - 角色-权限关联
  - 示例用户（admin@cinevault.com, testuser@cinevault.com 等）
  - 电影类型（动作、喜剧、科幻、爱情、恐怖等约 15 种类型）
  - 基础电影数据
  - 基础影院数据
  - 基础排片数据
```

#### seed-extra.sql — 扩展种子数据

```
作用：补充基础种子未覆盖的数据
内容：额外电影、影院、排片及用户数据
```

#### seed-massive.sql — 大量电影数据（12 条 INSERT）

```
作用：批量填充电影数据，使测试数据更接近真实场景
内容：139 部电影的基本信息
字段：电影名称、导演、简介、时长、上映日期、海报 URL、状态等
每行约 50 列数据
```

#### seed-massive-cast.sql — 大量演职人员数据

```
作用：为每部电影填充演职人员
内容：导演、编剧、主要演员的姓名和角色
关联：通过 movie_id 关联到 seed-massive.sql 中的电影
```

#### seed-massive-extra.sql — 额外大规模数据

```
作用：填充电影额外属性
内容：电影语言、无障碍支持信息等
```

#### seed-massive-final.sql — 最终补全数据

```
作用：补全电影的其他关联数据
内容：电影评分、电影媒体素材等
```

#### seed-massive-halls.sql — 影厅数据

```
作用：为影院创建影厅和座位
内容：
  - 影厅信息（名称、类型、容量）
  - 座位布局（行列、价格分区）
  - 57 家影院平均每家 4-6 个影厅
```

#### seed-massive-screenings.sql — 排片场次数据

```
作用：生成近期的排片场次
内容：
  - 每天多时段的排片
  - 关联电影、影院、影厅
  - 初始价格设置
  - 场次座位初始状态
```

#### seed-ai.sql — AI 推荐数据

```
作用：为 AI 推荐模块生成测试数据
内容：
  - 用户行为数据（收藏、点赞、想看、已看）
  - 电影评分数据
  - 用于协同过滤算法的训练数据
```

---

## 4. 测试数据统计

### 4.1 数据规模概览

| 数据类别          | 数量      | 说明                         |
|-----------------|----------|------------------------------|
| 数据库表          | 64 张     | 覆盖票务全业务场景               |
| 电影             | 139 部    | 包含热映、待映、历史电影          |
| 演职人员          | 500+      | 每部电影约 3-8 名演职人员        |
| 电影类型          | 15+       | 动作、科幻、爱情、喜剧、恐怖等     |
| 影院             | 57 家     | 分布在全国 20+ 城市            |
| 影厅             | 300+     | 每影院 4-6 个影厅              |
| 座位             | 30000+   | 每影厅 60-150 个座位           |
| 排片场次          | 1000+    | 覆盖近期每天多个时段              |
| 测试用户          | 3 个      | admin、testuser、testcinema   |
| 用户角色          | 4 种      | user, cinema_admin, admin, super_admin |
| 优惠券模板        | 10+      | 不同面额和条件的优惠券             |
| VIP 等级         | 4 级      | 银卡/金卡/铂金/钻石               |
| 用户行为数据       | 1000+    | 收藏、评分、点赞等用于 AI 推荐      |

### 4.2 电影数据覆盖

| 分类          | 示例电影                                            |
|--------------|----------------------------------------------------|
| 科幻大片       | 流浪地球 3、星际穿越、阿凡达                           |
| 动作冒险       | 速度与激情 11、碟中谍 9、疾速追杀 5                     |
| 动画           | 哪吒之魔童闹海、头脑特工队 3                             |
| 悬疑惊悚       | 消失的她 2、悬疑 X                                    |
| 喜剧爱情       | 热辣滚烫、年会不能停                                   |
| 文艺剧情       | 第二十条、三大队                                      |

### 4.3 影院数据覆盖

影院分布覆盖全国主要城市：

| 城市   | 影院数量（约） | 示例影院                        |
|-------|-------------|--------------------------------|
| 北京    | 8           | 首都电影院、万达影城 CBD           |
| 上海    | 7           | 大光明电影院、百丽宫影城             |
| 广州    | 5           | 飞扬影城、金逸国际                 |
| 深圳    | 5           | 博纳国际、CGV 星聚汇               |
| 成都    | 4           | 太平洋影城、UA 国际                |
| 杭州    | 4           | 杭州光影国际、卢米埃影城           |
| 其他    | 24          | 南京、武汉、重庆、西安等            |

---

## 5. 自定义测试数据

### 5.1 添加测试电影

编辑 `seed-massive.sql` 或在 `seed-massive-final.sql` 中追加：

```sql
INSERT IGNORE INTO mv_movies
(id, title, title_en, year, director, description, duration, language, country,
 release_date, poster_url, status, rating, rating_count, box_office, sort_order,
 create_time, update_time, deleted_at)
VALUES
(200, '你的电影名称', 'Movie English Name', 2026, '导演名',
 '电影简介描述...', 120, '汉语普通话', '中国大陆',
 '2026-07-01', '/images/movies/your_movie.jpg', 'released',
 0, 0, 0, 0,
 NOW(), NOW(), NULL);

-- 添加电影类型关联
INSERT IGNORE INTO mv_movie_genres (movie_id, genre_id) VALUES (200, 1);

-- 添加演职人员
INSERT IGNORE INTO mv_cast_crew (movie_id, name, role, photo_url, sort_order)
VALUES
(200, '主演名', '男主角', '/images/cast/actor.jpg', 1),
(200, '导演名', '导演', '/images/cast/director.jpg', 0);
```

### 5.2 添加测试影院

```sql
INSERT IGNORE INTO mv_cinemas
(id, name, city, district, address, phone, latitude, longitude,
 facilities, description, status, rating, rating_count,
 create_time, update_time, deleted_at)
VALUES
(100, '你的影院名称', '北京', '朝阳区',
 '北京市朝阳区XX路XX号', '010-12345678',
 39.9042, 116.4074,
 '{"parking":true,"food":true,"wheelchair":true}',
 '影院描述...', 'active', 4.5, 0,
 NOW(), NOW(), NULL);
```

### 5.3 添加测试排片

```sql
-- 先确保有影厅
INSERT IGNORE INTO mv_halls
(id, cinema_id, name, type, capacity, status, create_time, update_time)
VALUES
(500, 100, '1号厅', '标准2D', 100, 'active', NOW(), NOW());

-- 添加场次
INSERT IGNORE INTO mv_screenings
(id, movie_id, cinema_id, hall_id, screening_time, end_time,
 price, vip_price, status, create_time, update_time)
VALUES
(1000, 200, 100, 500,
 '2026-07-01 19:30:00', '2026-07-01 21:30:00',
 49.90, 39.90, 'scheduled', NOW(), NOW());
```

### 5.4 添加测试用户

```sql
-- 密码为 BCrypt 加密后的 "123456"
-- 可以通过运行 DatabaseInitializer 来生成正确的 BCrypt 密码
INSERT IGNORE INTO mv_users
(email, nickname, password_hash, role, status, create_time, update_time)
VALUES
('newuser@test.com', '新用户', '$2a$10$...', 'user', 'active', NOW(), NOW());
```

> **注意**：密码使用 BCrypt 加密。最简单的方法是通过注册接口创建用户，密码会自动加密。如果直接 SQL 插入，可以启动一次后端让 `DatabaseInitializer` 执行密码修正，或使用在线 BCrypt 工具生成哈希。

---

## 6. 数据重置方法

### 6.1 方法一：重启后端（推荐）

最简单的方法是重启后端。`cleanup.sql` 会在启动时删除所有表，然后重新建表并填充种子数据。

```bash
# 停止后端（Ctrl+C）
# 重新启动
cd server
./mvnw spring-boot:run -pl movie-server-service
```

### 6.2 方法二：手动清库重建

```bash
# 登录 MySQL
mysql -u root -p

# 删除数据库
DROP DATABASE IF EXISTS cinevault;

# 重新创建
CREATE DATABASE cinevault DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
EXIT;

# 重启后端即可自动初始化
```

### 6.3 方法三：手动执行 SQL 脚本

```bash
cd server/sql

# 重新导入
mysql -u root -p cinevault < schema.sql
mysql -u root -p cinevault < seed.sql
```

### 6.4 仅重置部分数据

如果只想重置某些表而不影响其他数据：

```sql
-- 例如：只清空并重新填充电影相关数据
TRUNCATE TABLE mv_movies;
TRUNCATE TABLE mv_movie_genres;
TRUNCATE TABLE mv_cast_crew;
TRUNCATE TABLE mv_movie_media;
TRUNCATE TABLE mv_movie_ratings;

-- 然后手动执行需要的 seed 文件
SOURCE /path/to/server/sql/seed.sql;
```

---

## 7. 测试账号与密码

### 7.1 预置测试账号

系统启动时会自动创建以下测试账号，密码统一为 `123456`：

| 邮箱                        | 角色          | 说明                              |
|----------------------------|--------------|----------------------------------|
| `admin@cinevault.com`      | `admin`      | 系统管理员，可访问管理后台             |
| `testuser@cinevault.com`   | `user`       | 普通用户，可使用全部前台功能           |
| `testcinema@cinevault.com` | `cinema_admin` | 影院管理员，可访问影城运营端         |

### 7.2 注册新用户

通过注册页面（`/register`）或 API 创建新用户：

```bash
curl -X POST http://localhost:8080/api/v1/auth/register \
  -H 'Content-Type: application/json' \
  -d '{
    "email": "newuser@example.com",
    "password": "123456",
    "nickname": "新用户"
  }'
```

新注册用户默认为 `user` 角色，密码由后端使用 BCrypt 自动加密存储。

### 7.3 修改用户角色

如果需要将某个用户升级为管理员，可以在数据库中修改：

```sql
-- 查看当前用户
SELECT id, email, nickname, role FROM mv_users;

-- 修改角色
UPDATE mv_users SET role = 'admin' WHERE email = 'newuser@example.com';
```

或通过管理后台的用户管理功能进行角色分配。

---

> 本文档最后更新：2026 年 6 月。
