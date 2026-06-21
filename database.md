# CineVault 电影票务平台 — 数据库设计文档

> **数据库**: `cinevault` | **引擎**: InnoDB | **字符集**: utf8mb4_unicode_ci  
> **连接**: Host: localhost:3306 | User: root | Password: 123456  
> **设计原则**: 应用层维护关联关系（不使用物理外键），逻辑删除 + 审计日志  
> **总表数**: 64 张（核心 44 张 + 差异化高级功能 20 张）

---

## 目录

- [基础架构](#基础架构)
  - [1. mv_roles 角色表](#1-mv_roles-角色表)
  - [2. mv_permissions 权限表](#2-mv_permissions-权限表)
  - [3. mv_role_permissions 角色权限关联表](#3-mv_role_permissions-角色权限关联表)
- [用户与认证](#用户与认证)
  - [4. mv_users 用户表](#4-mv_users-用户表)
  - [5. mv_user_kyc 实名认证表](#5-mv_user_kyc-实名认证表)
  - [6. mv_user_seat_prefs 座位偏好表](#6-mv_user_seat_prefs-座位偏好表)
  - [7. mv_user_watchlists 用户片单表](#7-mv_user_watchlists-用户片单表)
  - [8. mv_watchlist_movies 片单电影表](#8-mv_watchlist_movies-片单电影表)
- [影城管理](#影城管理)
  - [9. mv_cinemas 影城表](#9-mv_cinemas-影城表)
  - [10. mv_cinema_documents 影城证照表](#10-mv_cinema_documents-影城证照表)
  - [11. mv_cinema_brands 影城品牌表](#11-mv_cinema_brands-影城品牌表)
  - [12. mv_cinema_brand_maps 品牌关联表](#12-mv_cinema_brand_maps-品牌关联表)
  - [13. mv_cinema_loyalty 影城忠诚度计划表](#13-mv_cinema_loyalty-影城忠诚度计划表)
- [影厅与座位](#影厅与座位)
  - [14. mv_halls 影厅表](#14-mv_halls-影厅表)
  - [15. mv_hall_seats 座位模板表](#15-mv_hall_seats-座位模板表)
  - [16. mv_seat_pricing_zones 动态定价区域表](#16-mv_seat_pricing_zones-动态定价区域表)
- [电影内容](#电影内容)
  - [17. mv_movies 电影表](#17-mv_movies-电影表)
  - [18. mv_franchises 电影宇宙/系列表](#18-mv_franchises-电影宇宙系列表)
  - [19. mv_movie_franchises 电影系列关联表](#19-mv_movie_franchises-电影系列关联表)
  - [20. mv_genres 类型表](#20-mv_genres-类型表)
  - [21. mv_movie_genres 电影类型关联表](#21-mv_movie_genres-电影类型关联表)
  - [22. mv_movie_languages 电影语言表](#22-mv_movie_languages-电影语言表)
  - [23. mv_movie_accessibility 无障碍支持表](#23-mv_movie_accessibility-无障碍支持表)
  - [24. mv_cast_crew 演职人员表](#24-mv_cast_crew-演职人员表)
  - [25. mv_movie_media 电影素材表](#25-mv_movie_media-电影素材表)
  - [26. mv_movie_ratings 电影评分表](#26-mv_movie_ratings-电影评分表)
  - [27. mv_movie_news 电影资讯表](#27-mv_movie_news-电影资讯表)
  - [28. mv_curated_lists 精选片单表](#28-mv_curated_lists-精选片单表)
  - [29. mv_curated_list_movies 精选片单关联表](#29-mv_curated_list_movies-精选片单关联表)
- [排片与定价](#排片与定价)
  - [30. mv_screenings 排片场次表](#30-mv_screenings-排片场次表)
  - [31. mv_screening_seats 场次座位状态表](#31-mv_screening_seats-场次座位状态表)
  - [32. mv_pricing_rules 动态定价规则表](#32-mv_pricing_rules-动态定价规则表)
  - [33. mv_price_alerts 降价提醒表](#33-mv_price_alerts-降价提醒表)
- [订单与支付](#订单与支付)
  - [34. mv_orders 订单表](#34-mv_orders-订单表)
  - [35. mv_order_items 订单项表](#35-mv_order_items-订单项表)
  - [36. mv_group_purchases 拼团购票表](#36-mv_group_purchases-拼团购票表)
  - [37. mv_group_purchase_members 拼团成员表](#37-mv_group_purchase_members-拼团成员表)
- [优惠与兑换](#优惠与兑换)
  - [38. mv_coupon_templates 优惠券模板表](#38-mv_coupon_templates-优惠券模板表)
  - [39. mv_user_coupons 用户优惠券表](#39-mv_user_coupons-用户优惠券表)
  - [40. mv_redeem_batches 兑换批次表](#40-mv_redeem_batches-兑换批次表)
  - [41. mv_redeem_codes 兑换码表](#41-mv_redeem_codes-兑换码表)
- [会员与订阅](#会员与订阅)
  - [42. mv_vip_tiers VIP等级表](#42-mv_vip_tiers-vip等级表)
  - [43. mv_user_vip 用户VIP表](#43-mv_user_vip-用户vip表)
  - [44. mv_subscription_plans 订阅套餐表](#44-mv_subscription_plans-订阅套餐表)
  - [45. mv_user_subscriptions 用户订阅表](#45-mv_user_subscriptions-用户订阅表)
- [互动与成就](#互动与成就)
  - [46. mv_user_actions 用户行为表](#46-mv_user_actions-用户行为表)
  - [47. mv_badges 成就徽章表](#47-mv_badges-成就徽章表)
  - [48. mv_user_badge_awards 用户徽章表](#48-mv_user_badge_awards-用户徽章表)
- [客服与帮助](#客服与帮助)
  - [49. mv_support_tickets 客服工单表](#49-mv_support_tickets-客服工单表)
  - [50. mv_support_messages 客服消息表](#50-mv_support_messages-客服消息表)
  - [51. mv_help_categories 帮助分类表](#51-mv_help_categories-帮助分类表)
  - [52. mv_help_articles 帮助文章表](#52-mv_help_articles-帮助文章表)
- [营销与反馈](#营销与反馈)
  - [53. mv_promotions 营销活动表](#53-mv_promotions-营销活动表)
  - [54. mv_promotion_movies 活动电影表](#54-mv_promotion_movies-活动电影表)
  - [55. mv_user_feedback 用户反馈表](#55-mv_user_feedback-用户反馈表)
- [通知系统](#通知系统)
  - [56. mv_notify_templates 通知模板表](#56-mv_notify_templates-通知模板表)
  - [57. mv_notify_logs 通知日志表](#57-mv_notify_logs-通知日志表)
  - [58. mv_notifications 站内通知表](#58-mv_notifications-站内通知表)
- [卖品商城](#卖品商城)
  - [59. mv_concessions 卖品分类表](#59-mv_concessions-卖品分类表)
  - [60. mv_concession_products 卖品商品表](#60-mv_concession_products-卖品商品表)
  - [61. mv_concession_orders 卖品订单表](#61-mv_concession_orders-卖品订单表)
  - [62. mv_concession_order_items 卖品订单项表](#62-mv_concession_order_items-卖品订单项表)
- [系统日志](#系统日志)
  - [63. mv_audit_logs 审计日志表](#63-mv_audit_logs-审计日志表)
  - [64. mv_screening_reminders 开场提醒表](#64-mv_screening_reminders-开场提醒表)
- [全局ER图](#全局er图)
- [索引策略](#索引策略)

---

## 基础架构

### 1. mv_roles 角色表

**职责**: RBAC 权限模型的角色定义，支持动态扩展角色类型。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(50) | 角色名称 |
| `slug` | VARCHAR(50) UK | 角色标识（customer/cinema_operator/admin/super_admin） |
| `description` | VARCHAR(255) | 描述 |
| `is_system` | TINYINT(1) | 是否系统内置角色（不可删除） |
| `status` | TINYINT UNSIGNED | 1-启用 2-禁用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 2. mv_permissions 权限表

**职责**: 细粒度权限点定义，支持模块+操作二级编码。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(50) | 权限名称 |
| `code` | VARCHAR(100) UK | 权限码（`movie.publish`, `order.refund`） |
| `group_name` | VARCHAR(50) | 权限分组（movies, orders, users, system） |
| `description` | VARCHAR(255) | 描述 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 3. mv_role_permissions 角色权限关联表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `role_id` | BIGINT UNSIGNED | → `mv_roles.id` |
| `permission_id` | BIGINT UNSIGNED | → `mv_permissions.id` |

**约束**: `UNIQUE(role_id, permission_id)`

---

## 用户与认证

### 4. mv_users 用户表

**职责**: 平台统一用户账户，支持多渠道注册和第三方登录。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `role_id` | BIGINT UNSIGNED | → `mv_roles.id` |
| `nickname` | VARCHAR(50) | 显示昵称 |
| `avatar_url` | VARCHAR(255) | 头像地址 |
| `email` | VARCHAR(100) UK | 邮箱（可空） |
| `phone` | VARCHAR(20) | 手机号 |
| `country_code` | VARCHAR(10) | 国际区号，默认 +86 |
| `password_hash` | CHAR(60) | bcrypt |
| `gender` | TINYINT UNSIGNED | 0-保密 1-女 2-男 |
| `birth_date` | DATE | 生日 |
| `reg_source` | VARCHAR(20) | 注册来源（web / wechat / app / admin） |
| `wechat_unionid` | VARCHAR(64) | 微信 UnionID |
| `account_status` | TINYINT UNSIGNED | 0-正常 1-冻结 2-注销 |
| `mute_until` | DATETIME | 禁言截止时间（NULL=未禁言） |
| `last_login_at` | DATETIME | 最后登录 |
| `last_login_ip` | VARCHAR(45) | IPv6 兼容 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | 软删除时间 |

**索引**: `idx_phone` (`country_code`, `phone`), `idx_wechat` (`wechat_unionid`)

---

### 5. mv_user_kyc 实名认证表

**职责**: 用户实名认证，购票和退款的前置条件。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED UK | → `mv_users.id` |
| `real_name` | VARCHAR(50) | 真实姓名（AES-256 加密存储） |
| `id_card_hash` | CHAR(64) | 身份证号 SHA-256 |
| `id_card_front` | VARCHAR(255) | 正面照片 OSS URL |
| `id_card_back` | VARCHAR(255) | 背面照片 OSS URL |
| `verify_status` | TINYINT UNSIGNED | 0-待审 1-通过 2-驳回 |
| `reject_reason` | VARCHAR(255) | 驳回原因 |
| `verified_at` | DATETIME | 审核时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 6. mv_user_seat_prefs 座位偏好表 🆕

**职责**: 通过用户历史选座行为学习偏好，用于智能座位推荐。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED UK | → `mv_users.id` |
| `pref_zone` | JSON | 偏好区域统计 `{"front":5,"middle":23,"back":8}` |
| `pref_row_range` | JSON | 偏好行范围 `{"min":3,"max":10}` |
| `pref_seat_types` | JSON | 偏好座位类型 `{"vip":12,"couple":3,"normal":45}` |
| `total_bookings` | INT UNSIGNED | 总购票次数 |
| `last_updated_at` | DATETIME | — |

---

### 7. mv_user_watchlists 用户片单表 🆕

**职责**: 用户自建片单（"想看的科幻片"、"约女朋友看的"），支持公开分享。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `title` | VARCHAR(100) | 片单标题 |
| `description` | VARCHAR(500) | 描述 |
| `cover_url` | VARCHAR(255) | 封面图 |
| `is_public` | TINYINT(1) | 是否公开 |
| `view_count` | INT UNSIGNED | 浏览次数 |
| `like_count` | INT UNSIGNED | 点赞数 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 8. mv_watchlist_movies 片单电影表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `watchlist_id` | BIGINT UNSIGNED | → `mv_user_watchlists.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `sort_order` | INT UNSIGNED | 排序 |
| `note` | VARCHAR(255) | 备注 |
| `added_at` | DATETIME | 添加时间 |

**约束**: `UNIQUE(watchlist_id, movie_id)`

---

## 影城管理

### 9. mv_cinemas 影城表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `account_name` | VARCHAR(50) UK | 运营账号 |
| `password_hash` | CHAR(60) | bcrypt |
| `display_name` | VARCHAR(100) | 对外展示名称 |
| `slug` | VARCHAR(100) UK | URL 友好标识 |
| `cover_url` | VARCHAR(255) | 封面图 |
| `address_line` | VARCHAR(255) | 详细地址 |
| `contact_phone` | VARCHAR(20) | 联系电话 |
| `geo_lng` | DECIMAL(10,7) | 经度（高德 GCJ-02） |
| `geo_lat` | DECIMAL(10,7) | 纬度 |
| `area_code` | INT UNSIGNED | 行政区划代码 |
| `business_hours_start` | TIME | 营业开始 |
| `business_hours_end` | TIME | 营业结束 |
| `features` | JSON | 设施标签 `["IMAX","杜比","4K","停车","无障碍"]` |
| `audit_status` | TINYINT UNSIGNED | 0-待审 1-通过 2-驳回 |
| `audit_note` | VARCHAR(255) | 审核备注 |
| `audit_count` | INT UNSIGNED | 审核次数 |
| `operation_status` | TINYINT UNSIGNED | 1-营业 2-歇业 3-永久关闭 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**索引**: `idx_geo` (`geo_lng`, `geo_lat`), `idx_area` (`area_code`)

---

### 10. mv_cinema_documents 影城证照表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `doc_type` | TINYINT UNSIGNED | 1-营业执照 2-放映许可证 3-消防许可 4-卫生许可 5-其他 |
| `file_url` | VARCHAR(255) | 文件地址 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 11. mv_cinema_brands 影城品牌表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(100) UK | 品牌名（万达/金逸/CGV/百老汇） |
| `slug` | VARCHAR(100) UK | URL 标识 |
| `logo_url` | VARCHAR(255) | Logo |
| `website` | VARCHAR(255) | 官网 |
| `description` | TEXT | 品牌介绍 |
| `founded_year` | SMALLINT UNSIGNED | 成立年份 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 12. mv_cinema_brand_maps 品牌关联表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `brand_id` | BIGINT UNSIGNED | → `mv_cinema_brands.id` |

**约束**: `UNIQUE(cinema_id, brand_id)`

---

### 13. mv_cinema_loyalty 影城忠诚度计划表 🆕

**职责**: 跨影城品牌的通用会员卡/储值卡体系。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `card_number` | VARCHAR(32) UK | 会员卡号 |
| `stored_balance` | DECIMAL(10,2) | 储值余额 |
| `total_saved` | DECIMAL(10,2) | 累计节省金额 |
| `visit_count` | INT UNSIGNED | 到店次数 |
| `tier_level` | TINYINT UNSIGNED | 0-普通 1-银卡 2-金卡 3-钻石 |
| `joined_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

## 影厅与座位

### 14. mv_halls 影厅表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `name` | VARCHAR(100) | 影厅名称 |
| `hall_type` | TINYINT UNSIGNED | 0-标准 1-IMAX 2-杜比 3-3D 4-4DX 5-ScreenX 6-VIP |
| `total_seats` | INT UNSIGNED | 座位总数 |
| `row_count` | TINYINT UNSIGNED | 排数 |
| `col_count` | TINYINT UNSIGNED | 列数 |
| `supports_3d` | TINYINT(1) | 是否支持3D |
| `supports_hfr` | TINYINT(1) | 是否支持高帧率(48/60fps) |
| `audio_system` | VARCHAR(50) | 音响系统（Dolby Atmos / DTS:X） |
| `screen_width_m` | DECIMAL(4,1) | 屏幕宽度(米) |
| `status` | TINYINT UNSIGNED | 1-正常 2-维护 3-停用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 15. mv_hall_seats 座位模板表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `hall_id` | BIGINT UNSIGNED | → `mv_halls.id` |
| `seat_label` | VARCHAR(10) | 座位标签（如 "5排12座"） |
| `row_index` | TINYINT UNSIGNED | 行号 |
| `col_index` | TINYINT UNSIGNED | 列号 |
| `seat_kind` | TINYINT UNSIGNED | 0-标准 1-双人 2-VIP 3-无障碍 4-躺椅 |
| `base_price` | DECIMAL(10,2) | 基础价 |
| `status` | TINYINT UNSIGNED | 1-可用 2-维修 3-停用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**约束**: `UNIQUE(hall_id, row_index, col_index)`

---

### 16. mv_seat_pricing_zones 动态定价区域表 🆕

**职责**: 允许影城按区域设定溢价倍数，实现动态定价（黄金座位更贵）。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `hall_id` | BIGINT UNSIGNED | → `mv_halls.id` |
| `zone_name` | VARCHAR(50) | 区域名称（黄金区/中间区/前排区） |
| `row_start` | TINYINT UNSIGNED | 起始排 |
| `row_end` | TINYINT UNSIGNED | 结束排 |
| `col_start` | TINYINT UNSIGNED | 起始列 |
| `col_end` | TINYINT UNSIGNED | 结束列 |
| `price_multiplier` | DECIMAL(3,2) | 价格倍率（1.50 = 加价50%） |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

## 电影内容

### 17. mv_movies 电影表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `title` | VARCHAR(200) | 中文片名 |
| `title_en` | VARCHAR(200) | 英文/原片名 |
| `slug` | VARCHAR(200) UK | URL 标识 |
| `cover_url` | VARCHAR(255) | 海报 URL |
| `backdrop_url` | VARCHAR(255) | 背景图 URL |
| `synopsis` | TEXT | 剧情简介 |
| `duration_minutes` | INT UNSIGNED | 时长(分钟) |
| `release_date` | DATE | 上映日期 |
| `production_country` | VARCHAR(100) | 制片国家/地区 |
| `content_rating` | VARCHAR(10) | 分级（G/PG/PG-13/R/NC-17） |
| `budget_usd` | BIGINT UNSIGNED | 制作预算(美元) |
| `box_office_usd` | BIGINT UNSIGNED | 全球票房(美元) |
| `imdb_id` | VARCHAR(20) | IMDb ID |
| `douban_id` | VARCHAR(20) | 豆瓣 ID |
| `avg_rating` | DECIMAL(3,1) | 缓存平均分 |
| `rating_count` | INT UNSIGNED | 缓存评分人数 |
| `want_count` | INT UNSIGNED | 缓存想看人数 |
| `audit_status` | TINYINT UNSIGNED | 0-草稿 1-审核中 2-通过 3-驳回 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**索引**: `idx_release` (`release_date`, `audit_status`), `idx_rating` (`avg_rating`)

---

### 18. mv_franchises 电影宇宙/系列表 🆕

**职责**: 管理电影系列/IP宇宙（MCU、DC、哈利波特、星球大战等），支持观影顺序推荐。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(100) UK | 系列名称（"漫威电影宇宙"） |
| `slug` | VARCHAR(100) UK | URL 标识 |
| `description` | TEXT | 系列介绍 |
| `logo_url` | VARCHAR(255) | 系列 Logo |
| `total_movies` | INT UNSIGNED | 系列电影数（缓存） |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 19. mv_movie_franchises 电影系列关联表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `franchise_id` | BIGINT UNSIGNED | → `mv_franchises.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `sequence_order` | TINYINT UNSIGNED | 观影顺序 |
| `phase` | VARCHAR(50) | 阶段（MCU Phase 1-6） |
| `is_essential` | TINYINT(1) | 是否必看 |

**约束**: `UNIQUE(franchise_id, movie_id)`

---

### 20. mv_genres 类型表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(100) UK | 类型名 |
| `slug` | VARCHAR(100) UK | URL 标识 |
| `description` | VARCHAR(255) | 描述 |
| `sort_order` | INT UNSIGNED | 排序 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 21. mv_movie_genres 电影类型关联表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `genre_id` | BIGINT UNSIGNED | → `mv_genres.id` |

**约束**: `UNIQUE(movie_id, genre_id)`

---

### 22. mv_movie_languages 电影语言表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `language` | VARCHAR(50) | 语言（原声/国语配音/粤语） |
| `subtitle` | VARCHAR(50) | 字幕语言 |

**约束**: `UNIQUE(movie_id, language, subtitle)`

---

### 23. mv_movie_accessibility 无障碍支持表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED UK | → `mv_movies.id` |
| `has_closed_captions` | TINYINT(1) | 是否有隐藏字幕 |
| `has_audio_description` | TINYINT(1) | 是否有口述影像 |
| `has_sign_language` | TINYINT(1) | 是否有手语翻译场次 |
| `wheelchair_seats` | INT UNSIGNED | 轮椅专座数量 |

---

### 24. mv_cast_crew 演职人员表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `person_name` | VARCHAR(100) | 姓名 |
| `person_name_en` | VARCHAR(100) | 英文名 |
| `role_name` | VARCHAR(100) | 角色名（演员适用） |
| `position` | VARCHAR(50) | 职务（director/actor/writer/producer/cinematographer/composer） |
| `avatar_url` | VARCHAR(255) | 照片 |
| `sort_order` | INT UNSIGNED | 排序 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**索引**: `idx_person` (`person_name`)

---

### 25. mv_movie_media 电影素材表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `media_type` | TINYINT UNSIGNED | 1-预告片 2-剧照 3-海报 4-幕后花絮 5-访谈 |
| `title` | VARCHAR(100) | 素材标题 |
| `file_url` | VARCHAR(255) | 文件地址 |
| `thumbnail_url` | VARCHAR(255) | 缩略图 |
| `sort_order` | INT UNSIGNED | 排序 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 26. mv_movie_ratings 电影评分表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `score` | DECIMAL(2,1) | 评分 1.0-10.0（0.5 步进） |
| `review_text` | TEXT | 文字评价 |
| `contains_spoiler` | TINYINT(1) | 含剧透 |
| `helpful_count` | INT UNSIGNED | 有用数 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

**约束**: `UNIQUE(user_id, movie_id)`

---

### 27. mv_movie_news 电影资讯表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | 关联电影（NULL=行业新闻） |
| `title` | VARCHAR(200) | 标题 |
| `cover_url` | VARCHAR(255) | 封面图 |
| `digest` | VARCHAR(500) | 摘要 |
| `body_html` | MEDIUMTEXT | HTML 正文 |
| `source_name` | VARCHAR(100) | 来源 |
| `view_count` | INT UNSIGNED | 浏览数 |
| `is_published` | TINYINT(1) | 发布状态 |
| `published_at` | DATETIME | — |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 28. mv_curated_lists 精选片单表 🆕

**职责**: 编辑策展的精选电影合集（"奥斯卡最佳影片合集"、"今夏必看10部"）。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `title` | VARCHAR(100) | 片单标题 |
| `slug` | VARCHAR(100) UK | URL 标识 |
| `description` | VARCHAR(500) | 描述 |
| `cover_url` | VARCHAR(255) | 封面图 |
| `curator_name` | VARCHAR(50) | 策展人 |
| `is_active` | TINYINT(1) | 是否启用 |
| `published_at` | DATETIME | 发布时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 29. mv_curated_list_movies 精选片单关联表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `list_id` | BIGINT UNSIGNED | → `mv_curated_lists.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `sort_order` | INT UNSIGNED | 排序 |
| `curator_note` | VARCHAR(255) | 策展语 |

**约束**: `UNIQUE(list_id, movie_id)`

---

## 排片与定价

### 30. mv_screenings 排片场次表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `hall_id` | BIGINT UNSIGNED | → `mv_halls.id` |
| `show_date` | DATE | 放映日期 |
| `start_time` | TIME | 开场时间 |
| `end_time` | TIME | 散场时间 |
| `base_ticket_price` | DECIMAL(10,2) | 基准票价 |
| `surge_multiplier` | DECIMAL(3,2) | 动态加价倍率（1.00=不加价） |
| `language_version` | VARCHAR(50) | 语言版本（原声/国语） |
| `subtitle_type` | VARCHAR(50) | 字幕类型 |
| `is_presale` | TINYINT(1) | 预售标识 |
| `presale_start` | DATETIME | 预售开始时间 |
| `available_seats` | INT UNSIGNED | 缓存：剩余座位数 |
| `status` | TINYINT UNSIGNED | 1-正常 2-取消 3-售罄 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**索引**: `idx_show` (`show_date`, `start_time`), `idx_movie_date` (`movie_id`, `show_date`), `idx_hall_date` (`hall_id`, `show_date`)

---

### 31. mv_screening_seats 场次座位状态表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `screening_id` | BIGINT UNSIGNED | → `mv_screenings.id` |
| `seat_id` | BIGINT UNSIGNED | → `mv_hall_seats.id` |
| `order_item_id` | BIGINT UNSIGNED | → `mv_order_items.id`（售出后关联） |
| `seat_status` | TINYINT UNSIGNED | 0-空闲 1-锁定 2-售出 3-预留 |
| `lock_session_id` | VARCHAR(64) | 锁定会话 ID（Redis 互查） |
| `lock_expires_at` | DATETIME | 锁定过期时间 |
| `sold_price` | DECIMAL(10,2) | 实际售价 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

**约束**: `UNIQUE(screening_id, seat_id)`

---

### 32. mv_pricing_rules 动态定价规则表 🆕

**职责**: 规则引擎驱动的动态定价，支持时段/上座率/节假日/天气等多因子自动调价。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `rule_name` | VARCHAR(100) | 规则名称 |
| `rule_type` | TINYINT UNSIGNED | 1-时段加价 2-上座率加价 3-节假日加价 4-天气加价 5-自定义 |
| `target_type` | TINYINT UNSIGNED | 应用对象：1-电影 2-影城 3-影厅 4-全局 |
| `target_id` | BIGINT UNSIGNED | 目标 ID |
| `conditions` | JSON | 触发条件 |
| `adjustment` | JSON | 调价策略 `{"type":"multiply","value":1.2}` |
| `priority` | INT | 优先级（数值越大越优先） |
| `is_active` | TINYINT(1) | 是否生效 |
| `start_date` | DATE | 生效日期 |
| `end_date` | DATE | 失效日期 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 33. mv_price_alerts 降价提醒表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `target_price` | DECIMAL(10,2) | 目标价位 |
| `is_triggered` | TINYINT(1) | 是否已触发 |
| `notify_channel` | TINYINT UNSIGNED | 1-短信 2-推送 3-邮件 |
| `created_at` | DATETIME | — |
| `triggered_at` | DATETIME | 触发时间 |

---

## 订单与支付

### 34. mv_orders 订单表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `order_no` | VARCHAR(32) UK | 订单号（`MV` + 雪花ID） |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `screening_id` | BIGINT UNSIGNED | → `mv_screenings.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id`（冗余提速） |
| `coupon_id` | BIGINT UNSIGNED | → `mv_user_coupons.id` |
| `ticket_count` | TINYINT UNSIGNED | 票数 |
| `subtotal` | DECIMAL(10,2) | 票面合计 |
| `discount_amount` | DECIMAL(10,2) | 优惠金额 |
| `total_paid` | DECIMAL(10,2) | 实付金额 |
| `pay_channel` | TINYINT UNSIGNED | 0-未支付 1-微信 2-支付宝 3-银联 4-余额 |
| `pay_transaction_id` | VARCHAR(64) | 第三方交易号 |
| `order_status` | TINYINT UNSIGNED | 0-待支付 1-已支付 2-出票中 3-已完成 4-已取消 5-退款中 6-已退款 7-支付失败 |
| `refund_amount` | DECIMAL(10,2) | 退款金额 |
| `refund_reason` | VARCHAR(255) | 退款原因 |
| `placed_at` | DATETIME | 下单时间 |
| `paid_at` | DATETIME | 支付时间 |
| `completed_at` | DATETIME | 完成时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

**索引**: `idx_user` (`user_id`, `order_status`), `idx_screening` (`screening_id`)

---

### 35. mv_order_items 订单项表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `order_id` | BIGINT UNSIGNED | → `mv_orders.id` |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `seat_id` | BIGINT UNSIGNED | → `mv_hall_seats.id` |
| `ticket_price` | DECIMAL(10,2) | 该票单价 |
| `qr_code` | VARCHAR(128) | 取票二维码 |
| `qr_verified_at` | DATETIME | 验票时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 36. mv_group_purchases 拼团购票表 🆕

**职责**: 用户发起拼团购票，满人享受折扣。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `screening_id` | BIGINT UNSIGNED | → `mv_screenings.id` |
| `initiator_id` | BIGINT UNSIGNED | 发起人 → `mv_users.id` |
| `required_count` | TINYINT UNSIGNED | 需要人数 |
| `joined_count` | TINYINT UNSIGNED | 已加入人数 |
| `discount_rate` | DECIMAL(3,2) | 成团折扣率 |
| `status` | TINYINT UNSIGNED | 0-组团中 1-已成团 2-已过期 3-已取消 |
| `expires_at` | DATETIME | 过期时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 37. mv_group_purchase_members 拼团成员表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `group_id` | BIGINT UNSIGNED | → `mv_group_purchases.id` |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `order_id` | BIGINT UNSIGNED | → `mv_orders.id` |
| `is_initiator` | TINYINT(1) | 是否发起人 |
| `joined_at` | DATETIME | 加入时间 |

**约束**: `UNIQUE(group_id, user_id)`

---

## 优惠与兑换

### 38. mv_coupon_templates 优惠券模板表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(100) | 名称 |
| `coupon_kind` | TINYINT UNSIGNED | 1-满减 2-折扣 3-免费票 4-买一赠一 |
| `discount_value` | DECIMAL(10,2) | 优惠值 |
| `min_order_amount` | DECIMAL(10,2) | 最低订单金额 |
| `max_discount_cap` | DECIMAL(10,2) | 折扣封顶 |
| `total_quantity` | INT UNSIGNED | 总发行量（0=无上限） |
| `claimed_quantity` | INT UNSIGNED | 已领取数 |
| `per_user_limit` | TINYINT UNSIGNED | 每人限领 |
| `valid_days` | INT UNSIGNED | 领取后有效天数 |
| `applicable_scope` | TINYINT UNSIGNED | 0-通用 1-指定电影 2-指定影城 3-指定影厅类型 |
| `scope_filters` | JSON | 范围过滤规则 |
| `campaign_start` | DATETIME | 活动开始 |
| `campaign_end` | DATETIME | 活动结束 |
| `status` | TINYINT UNSIGNED | 1-待开始 2-进行中 3-已暂停 4-已结束 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 39. mv_user_coupons 用户优惠券表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `template_id` | BIGINT UNSIGNED | → `mv_coupon_templates.id` |
| `coupon_code` | VARCHAR(64) UK | 券码 |
| `acquire_source` | TINYINT UNSIGNED | 1-主动领取 2-兑换码 3-系统发放 4-VIP月赠 5-活动奖励 |
| `used_order_id` | BIGINT UNSIGNED | 使用的订单 |
| `status` | TINYINT UNSIGNED | 0-未使用 1-已使用 2-已过期 3-已冻结 |
| `expires_at` | DATETIME | 过期时间 |
| `used_at` | DATETIME | 使用时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 40. mv_redeem_batches 兑换批次表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `batch_name` | VARCHAR(100) | 批次名 |
| `batch_type` | TINYINT UNSIGNED | 1-兑换优惠券 2-激活VIP 3-订阅套餐 |
| `coupon_template_id` | BIGINT UNSIGNED | → `mv_coupon_templates.id` |
| `vip_tier_id` | BIGINT UNSIGNED | → `mv_vip_tiers.id` |
| `plan_id` | BIGINT UNSIGNED | → `mv_subscription_plans.id` |
| `total_codes` | INT UNSIGNED | 生成数量 |
| `redeemed_codes` | INT UNSIGNED | 已兑换数 |
| `expires_at` | DATETIME | 过期时间 |
| `status` | TINYINT UNSIGNED | 1-启用 2-停用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 41. mv_redeem_codes 兑换码表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `batch_id` | BIGINT UNSIGNED | → `mv_redeem_batches.id` |
| `code_string` | VARCHAR(32) UK | 兑换码 |
| `user_id` | BIGINT UNSIGNED | 兑换用户 |
| `generated_coupon_id` | BIGINT UNSIGNED | → `mv_user_coupons.id` |
| `status` | TINYINT UNSIGNED | 0-未兑换 1-已兑换 2-已作废 |
| `redeemed_at` | DATETIME | — |
| `created_at` | DATETIME | — |

---

## 会员与订阅

### 42. mv_vip_tiers VIP等级表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `tier_name` | VARCHAR(50) | 等级名（银幕会员/金幕会员/钻石会员） |
| `tier_level` | TINYINT UNSIGNED UK | 等级（1-5） |
| `discount_percent` | DECIMAL(3,2) | 折扣（0.95=95折） |
| `max_discount_per_order` | DECIMAL(10,2) | 单笔封顶（0=不封顶） |
| `monthly_free_coupons` | TINYINT UNSIGNED | 月赠券 |
| `points_multiplier` | DECIMAL(3,2) | 积分倍率 |
| `upgrade_min_points` | INT UNSIGNED | 升级所需积分 |
| `perks` | JSON | 权益列表 |
| `status` | TINYINT UNSIGNED | 1-启用 2-禁用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 43. mv_user_vip 用户VIP表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED UK | → `mv_users.id` |
| `tier_id` | BIGINT UNSIGNED | → `mv_vip_tiers.id` |
| `current_points` | INT UNSIGNED | 当前积分 |
| `lifetime_points` | INT UNSIGNED | 累计积分 |
| `vip_start_date` | DATE | VIP开始 |
| `vip_end_date` | DATE | VIP到期 |
| `monthly_coupons_sent` | TINYINT UNSIGNED | 本月已发券 |
| `auto_renew` | TINYINT(1) | 自动续费 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 44. mv_subscription_plans 订阅套餐表 🆕

**职责**: 月卡/季卡/年卡订阅套餐，无限次观影或每月固定次数。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `plan_name` | VARCHAR(100) | 套餐名（"畅影月卡"、"家庭年卡"） |
| `plan_type` | TINYINT UNSIGNED | 1-月卡 2-季卡 3-年卡 4-次卡 |
| `monthly_quota` | TINYINT UNSIGNED | 每月观影次数（0=不限） |
| `price` | DECIMAL(10,2) | 套餐价格 |
| `max_hall_types` | JSON | 适用影厅类型限制 |
| `concurrent_streams` | TINYINT UNSIGNED | 同时可持有效票数 |
| `is_active` | TINYINT(1) | 是否在售 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 45. mv_user_subscriptions 用户订阅表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `plan_id` | BIGINT UNSIGNED | → `mv_subscription_plans.id` |
| `start_date` | DATE | 开始日期 |
| `end_date` | DATE | 结束日期 |
| `remaining_quota` | TINYINT UNSIGNED | 本月剩余次数 |
| `status` | TINYINT UNSIGNED | 1-有效 2-已过期 3-已取消 |
| `auto_renew` | TINYINT(1) | 自动续费 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

## 互动与成就

### 46. mv_user_actions 用户行为表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |
| `action_type` | TINYINT UNSIGNED | 1-收藏 2-关注 3-点赞 4-想看 5-已看 |
| `created_at` | DATETIME | — |

**约束**: `UNIQUE(user_id, movie_id, action_type)`

---

### 47. mv_badges 成就徽章表 🆕

**职责**: 游戏化成就系统，激励用户活跃。

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `badge_name` | VARCHAR(50) | 徽章名 |
| `badge_icon` | VARCHAR(255) | 图标 URL |
| `description` | VARCHAR(255) | 获取条件描述 |
| `unlock_rule` | JSON | 解锁规则 `{"action":"booking_count","threshold":10}` |
| `rarity` | TINYINT UNSIGNED | 稀有度：1-普通 2-稀有 3-史诗 4-传说 |
| `created_at` | DATETIME | — |

---

### 48. mv_user_badge_awards 用户徽章表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `badge_id` | BIGINT UNSIGNED | → `mv_badges.id` |
| `awarded_at` | DATETIME | 获得时间 |
| `is_displayed` | TINYINT(1) | 是否展示在个人主页 |

**约束**: `UNIQUE(user_id, badge_id)`

---

## 客服与帮助

### 49. mv_support_tickets 客服工单表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `order_id` | BIGINT UNSIGNED | → `mv_orders.id` |
| `ticket_type` | TINYINT UNSIGNED | 1-投诉 2-咨询 3-建议 4-退款申请 5-技术问题 |
| `subject` | VARCHAR(200) | 主题 |
| `priority_level` | TINYINT UNSIGNED | 0-普通 1-加急 2-紧急 |
| `ticket_status` | TINYINT UNSIGNED | 0-待分配 1-处理中 2-待回复 3-已解决 4-已关闭 |
| `assigned_admin_id` | BIGINT UNSIGNED | 处理人 |
| `resolved_at` | DATETIME | — |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 50. mv_support_messages 客服消息表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `ticket_id` | BIGINT UNSIGNED | → `mv_support_tickets.id` |
| `sender_id` | BIGINT UNSIGNED | 发送者 |
| `sender_role` | TINYINT UNSIGNED | 0-用户 1-客服 2-系统 |
| `content_type` | TINYINT UNSIGNED | 0-文本 1-图片 2-文件 |
| `content` | TEXT | 内容 |
| `created_at` | DATETIME | — |

---

### 51. mv_help_categories 帮助分类表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(50) | 分类名 |
| `slug` | VARCHAR(50) UK | URL标识 |
| `icon` | VARCHAR(255) | 图标 |
| `sort_weight` | INT UNSIGNED | 排序权重 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 52. mv_help_articles 帮助文章表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `category_id` | BIGINT UNSIGNED | → `mv_help_categories.id` |
| `title` | VARCHAR(200) | 标题 |
| `body_html` | MEDIUMTEXT | HTML 正文 |
| `sort_weight` | INT UNSIGNED | 排序 |
| `view_count` | INT UNSIGNED | 浏览数 |
| `helpful_count` | INT UNSIGNED | 有用数 |
| `is_published` | TINYINT(1) | 发布状态 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

## 营销与反馈

### 53. mv_promotions 营销活动表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `title` | VARCHAR(200) | 活动标题 |
| `promo_type` | TINYINT UNSIGNED | 1-限时折扣 2-满减 3-买赠 4-秒杀 5-拼团 6-首单立减 |
| `rules_config` | JSON | 规则配置 |
| `starts_at` | DATETIME | 开始时间 |
| `ends_at` | DATETIME | 结束时间 |
| `status` | TINYINT UNSIGNED | 1-未开始 2-进行中 3-已结束 4-手动停止 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 54. mv_promotion_movies 活动电影表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `promotion_id` | BIGINT UNSIGNED | → `mv_promotions.id` |
| `movie_id` | BIGINT UNSIGNED | → `mv_movies.id` |

**约束**: `UNIQUE(promotion_id, movie_id)`

---

### 55. mv_user_feedback 用户反馈表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `feedback_type` | TINYINT UNSIGNED | 1-功能建议 2-问题反馈 3-体验吐槽 4-功能请求 |
| `content` | TEXT | 内容 |
| `attachments` | JSON | 附件 URL 列表 |
| `status` | TINYINT UNSIGNED | 0-待处理 1-已回复 2-已采纳 3-已关闭 |
| `admin_reply` | TEXT | 官方回复 |
| `replied_at` | DATETIME | — |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

## 通知系统

### 56. mv_notify_templates 通知模板表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `template_code` | VARCHAR(50) UK | 模板编码 |
| `template_name` | VARCHAR(100) | 模板名称 |
| `channel` | TINYINT UNSIGNED | 1-短信 2-邮件 3-APP推送 4-小程序订阅 5-站内信 |
| `subject_template` | VARCHAR(200) | 标题模板 |
| `body_template` | TEXT | 正文模板 |
| `variables` | JSON | 可用变量列表 |
| `is_active` | TINYINT(1) | 是否启用 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 57. mv_notify_logs 通知日志表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `template_id` | BIGINT UNSIGNED | → `mv_notify_templates.id` |
| `channel` | TINYINT UNSIGNED | 渠道 |
| `recipient` | VARCHAR(100) | 接收地址 |
| `rendered_content` | TEXT | 渲染后内容 |
| `send_status` | TINYINT UNSIGNED | 0-待发送 1-成功 2-失败 |
| `error_detail` | VARCHAR(500) | 错误详情 |
| `sent_at` | DATETIME | — |
| `created_at` | DATETIME | — |

---

### 58. mv_notifications 站内通知表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `notify_type` | VARCHAR(30) | 类型（order/screening/promotion/system） |
| `title` | VARCHAR(200) | 标题 |
| `body` | VARCHAR(500) | 内容 |
| `action_url` | VARCHAR(255) | 点击跳转链接 |
| `is_read` | TINYINT(1) | 已读 |
| `read_at` | DATETIME | 阅读时间 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

## 卖品商城

### 59. mv_concessions 卖品分类表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `name` | VARCHAR(50) | 分类名 |
| `slug` | VARCHAR(50) UK | URL 标识 |
| `icon` | VARCHAR(255) | 图标 |
| `sort_weight` | INT UNSIGNED | 排序 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 60. mv_concession_products 卖品商品表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `category_id` | BIGINT UNSIGNED | → `mv_concessions.id` |
| `product_name` | VARCHAR(100) | 商品名 |
| `image_url` | VARCHAR(255) | 图片 |
| `unit_price` | DECIMAL(10,2) | 单价 |
| `stock` | INT UNSIGNED | 库存 |
| `sales_count` | INT UNSIGNED | 销量 |
| `is_on_sale` | TINYINT(1) | 上架状态 |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |
| `deleted_at` | DATETIME | — |

---

### 61. mv_concession_orders 卖品订单表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `order_no` | VARCHAR(32) UK | 订单号 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `cinema_id` | BIGINT UNSIGNED | → `mv_cinemas.id` |
| `movie_order_id` | BIGINT UNSIGNED | 关联电影票订单 |
| `total_amount` | DECIMAL(10,2) | 总额 |
| `order_status` | TINYINT UNSIGNED | 0-待支付 1-已支付 2-已取货 3-已取消 |
| `paid_at` | DATETIME | — |
| `created_at` | DATETIME | — |
| `updated_at` | DATETIME | — |

---

### 62. mv_concession_order_items 卖品订单项表

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `order_id` | BIGINT UNSIGNED | → `mv_concession_orders.id` |
| `product_id` | BIGINT UNSIGNED | → `mv_concession_products.id` |
| `quantity` | INT UNSIGNED | 数量 |
| `unit_price_snapshot` | DECIMAL(10,2) | 下单时单价 |
| `created_at` | DATETIME | — |

---

## 系统日志

### 63. mv_audit_logs 审计日志表（immutable）

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | 操作人（可空） |
| `actor_type` | TINYINT UNSIGNED | 0-用户 1-影城 2-管理员 3-系统 |
| `action_module` | VARCHAR(50) | 模块 |
| `action_name` | VARCHAR(50) | 操作 |
| `target_type` | VARCHAR(50) | 对象类型 |
| `target_id` | BIGINT UNSIGNED | 对象 ID |
| `request_method` | VARCHAR(10) | HTTP 方法 |
| `request_path` | VARCHAR(255) | 请求路径 |
| `request_body` | JSON | 请求体（脱敏） |
| `status_code` | SMALLINT UNSIGNED | 响应状态码 |
| `ip_address` | VARCHAR(45) | IPv6 兼容 |
| `user_agent` | VARCHAR(500) | UA |
| `duration_ms` | INT UNSIGNED | 执行耗时 |
| `created_at` | DATETIME | —（仅有创建时间，不可修改删除） |

**索引**: `idx_created` (`created_at`), `idx_user` (`user_id`, `action_module`)

---

### 64. mv_screening_reminders 开场提醒表 🆕

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | BIGINT UNSIGNED PK | 主键 |
| `user_id` | BIGINT UNSIGNED | → `mv_users.id` |
| `screening_id` | BIGINT UNSIGNED | → `mv_screenings.id` |
| `order_id` | BIGINT UNSIGNED | → `mv_orders.id` |
| `remind_before_min` | INT UNSIGNED | 提前多少分钟提醒 |
| `notify_channel` | TINYINT UNSIGNED | 1-推送 2-短信 3-微信 |
| `is_sent` | TINYINT(1) | 是否已发送 |
| `scheduled_at` | DATETIME | 计划发送时间 |
| `sent_at` | DATETIME | 实际发送时间 |
| `created_at` | DATETIME | — |

---

## 全局ER图

```mermaid
graph TD
    subgraph 权限["权限系统"]
        R[mv_roles] --> RP[mv_role_permissions]
        P[mv_permissions] --> RP
    end
    subgraph 用户["用户体系"]
        U[mv_users] -->|role_id| R
        U --> UK[USER_KYC]
        U --> US[mv_user_seat_prefs]
        U --> UW[mv_user_watchlists]
        UW --> WM[mv_watchlist_movies]
        M[mv_movies] --> WM
    end
    subgraph 影城["影城管理"]
        CB[mv_cinema_brands] --> CBM[mv_cinema_brand_maps]
        C[mv_cinemas] --> CBM
        C --> CD[mv_cinema_documents]
        C --> CL[mv_cinema_loyalty]
        U --> CL
    end
    subgraph 内容["电影内容"]
        F[mv_franchises] --> MF[mv_movie_franchises]
        M --> MF
        M --> MG[mv_movie_genres]
        G[mv_genres] --> MG
        M --> ML[mv_movie_languages]
        M --> MA[mv_movie_accessibility]
        M --> CC[mv_cast_crew]
        M --> MM[mv_movie_media]
        M --> MR[mv_movie_ratings]
        U --> MR
        M --> MN[mv_movie_news]
        M --> CLM[mv_curated_list_movies]
        CLS[mv_curated_lists] --> CLM
    end
    subgraph 排片["排片定价"]
        H[mv_halls] --> S[mv_screenings]
        C --> H
        M --> S
        S --> SS[mv_screening_seats]
        HS[mv_hall_seats] --> SS
        H --> SPZ[mv_seat_pricing_zones]
        PR[mv_pricing_rules] -.-> S
        U --> PA[mv_price_alerts]
        M --> PA
    end
    subgraph 订单["订单系统"]
        U --> O[mv_orders]
        S --> O
        O --> OI[mv_order_items]
        HS --> OI
        SS -->|order_item_id| OI
        O --> GP[mv_group_purchases]
        GP --> GPM[mv_group_purchase_members]
        U --> GPM
    end
    subgraph 会员["会员订阅"]
        VT[mv_vip_tiers] --> UV[mv_user_vip]
        U --> UV
        SP[mv_subscription_plans] --> USUB[mv_user_subscriptions]
        U --> USUB
    end
    subgraph 成就["游戏化"]
        B[mv_badges] --> UBA[mv_user_badge_awards]
        U --> UBA
        U --> UA[mv_user_actions]
        M --> UA
    end
    subgraph 客服["客服帮助"]
        U --> ST[mv_support_tickets]
        O --> ST
        ST --> SM[mv_support_messages]
        HC[mv_help_categories] --> HA[mv_help_articles]
    end
    subgraph 营销["营销反馈"]
        PRO[mv_promotions] --> PMV[mv_promotion_movies]
        M --> PMV
        U --> UF[mv_user_feedback]
    end
    subgraph 通知["通知系统"]
        NT[mv_notify_templates] --> NL[mv_notify_logs]
        U --> NL
        U --> NOTIF[mv_notifications]
        U --> SR[mv_screening_reminders]
        S --> SR
    end
    subgraph 卖品["卖品商城"]
        CCAT[mv_concessions] --> CPROD[mv_concession_products]
        C --> CPROD
        U --> CO[mv_concession_orders]
        C --> CO
        CO --> COI[mv_concession_order_items]
        CPROD --> COI
    end
    subgraph 日志["系统日志"]
        U --> AL[mv_audit_logs]
    end
```

---

## 索引策略

### 高频查询索引

| 表 | 索引名 | 字段 | 用途 |
|------|------|------|------|
| `mv_screenings` | `idx_movie_date` | (movie_id, show_date) | 电影排片查询 |
| `mv_screenings` | `idx_hall_date` | (hall_id, show_date) | 影厅排片冲突检测 |
| `mv_screening_seats` | `idx_screening_status` | (screening_id, seat_status) | 座位状态查询 |
| `mv_orders` | `idx_user_status` | (user_id, order_status) | 用户订单列表 |
| `mv_orders` | `idx_status_time` | (order_status, placed_at) | 超时订单扫描 |
| `mv_movies` | `idx_release_rating` | (release_date, avg_rating) | 热映/待映排序 |
| `mv_movie_ratings` | `idx_movie_score` | (movie_id, score) | 评分聚合 |
| `mv_user_actions` | `idx_movie_action` | (movie_id, action_type) | 想看/点赞计数 |
| `mv_cinemas` | `idx_geo` | (geo_lng, geo_lat) | 地理搜索 |
| `mv_audit_logs` | `idx_created` | (created_at) | 按时间范围查询 |

### 分区策略（大表）

| 表 | 分区方式 | 说明 |
|------|------|------|
| `mv_audit_logs` | RANGE (created_at) | 按月分区，自动清理旧分区 |
| `mv_screening_seats` | RANGE (screening_id) | 按场次范围分区 |
| `mv_notify_logs` | RANGE (created_at) | 按月分区 |
| `mv_orders` | RANGE (created_at) | 按季度分区 |

---

> **文档版本**: v2.0 | **更新日期**: 2026-06-21 | **总表数**: 64 张（含 20 项差异化高级功能）
