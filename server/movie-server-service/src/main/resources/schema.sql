-- ============================================================================
-- CineVault 电影票务平台 — 完整数据库 DDL
-- 数据库: cinevault | 引擎: InnoDB | 字符集: utf8mb4_unicode_ci
-- 总表数: 64 张
-- 生成日期: 2026-06-21
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `cinevault`
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `cinevault`;

-- ============================================================================
-- 1. 基础架构 — 权限系统
-- ============================================================================

-- 1. mv_roles 角色表
CREATE TABLE `mv_roles` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL COMMENT '角色名称',
    `slug` VARCHAR(50) NOT NULL COMMENT '角色标识',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '描述',
    `is_system` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否系统内置角色（不可删除）',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-启用 2-禁用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色表';

-- 2. mv_permissions 权限表
CREATE TABLE `mv_permissions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL COMMENT '权限名称',
    `code` VARCHAR(100) NOT NULL COMMENT '权限码（movie.publish, order.refund）',
    `group_name` VARCHAR(50) DEFAULT NULL COMMENT '权限分组',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '描述',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='权限表';

-- 3. mv_role_permissions 角色权限关联表
CREATE TABLE `mv_role_permissions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `role_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_roles.id',
    `permission_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_permissions.id',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_role_permission` (`role_id`, `permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色权限关联表';

-- ============================================================================
-- 2. 用户与认证
-- ============================================================================

-- 4. mv_users 用户表
CREATE TABLE `mv_users` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `role_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_roles.id',
    `nickname` VARCHAR(50) DEFAULT NULL COMMENT '显示昵称',
    `avatar_url` VARCHAR(255) DEFAULT NULL COMMENT '头像地址',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    `country_code` VARCHAR(10) NOT NULL DEFAULT '+86' COMMENT '国际区号',
    `password_hash` CHAR(60) NOT NULL COMMENT 'bcrypt',
    `gender` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-保密 1-女 2-男',
    `birth_date` DATE DEFAULT NULL COMMENT '生日',
    `reg_source` VARCHAR(20) NOT NULL DEFAULT 'web' COMMENT '注册来源（web/wechat/app/admin）',
    `wechat_unionid` VARCHAR(64) DEFAULT NULL COMMENT '微信 UnionID',
    `account_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-正常 1-冻结 2-注销',
    `mute_until` DATETIME DEFAULT NULL COMMENT '禁言截止时间',
    `last_login_at` DATETIME DEFAULT NULL COMMENT '最后登录',
    `last_login_ip` VARCHAR(45) DEFAULT NULL COMMENT 'IPv6兼容',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL COMMENT '软删除时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_email` (`email`),
    KEY `idx_phone` (`country_code`, `phone`),
    KEY `idx_wechat` (`wechat_unionid`),
    KEY `idx_role` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户表';

-- 5. mv_user_kyc 实名认证表
CREATE TABLE `mv_user_kyc` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名（AES-256加密存储）',
    `id_card_hash` CHAR(64) DEFAULT NULL COMMENT '身份证号 SHA-256',
    `id_card_front` VARCHAR(255) DEFAULT NULL COMMENT '正面照片 OSS URL',
    `id_card_back` VARCHAR(255) DEFAULT NULL COMMENT '背面照片 OSS URL',
    `verify_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待审 1-通过 2-驳回',
    `reject_reason` VARCHAR(255) DEFAULT NULL COMMENT '驳回原因',
    `verified_at` DATETIME DEFAULT NULL COMMENT '审核时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='实名认证表';

-- 6. mv_user_seat_prefs 座位偏好表
CREATE TABLE `mv_user_seat_prefs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `pref_zone` JSON DEFAULT NULL COMMENT '偏好区域统计',
    `pref_row_range` JSON DEFAULT NULL COMMENT '偏好行范围',
    `pref_seat_types` JSON DEFAULT NULL COMMENT '偏好座位类型',
    `total_bookings` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '总购票次数',
    `last_updated_at` DATETIME DEFAULT NULL COMMENT '最后更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='座位偏好表';

-- 7. mv_user_watchlists 用户片单表
CREATE TABLE `mv_user_watchlists` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `title` VARCHAR(100) NOT NULL COMMENT '片单标题',
    `description` VARCHAR(500) DEFAULT NULL COMMENT '描述',
    `cover_url` VARCHAR(255) DEFAULT NULL COMMENT '封面图',
    `is_public` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否公开',
    `view_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '浏览次数',
    `like_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞数',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户片单表';

-- 8. mv_watchlist_movies 片单电影表
CREATE TABLE `mv_watchlist_movies` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `watchlist_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_user_watchlists.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `sort_order` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `note` VARCHAR(255) DEFAULT NULL COMMENT '备注',
    `added_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_watchlist_movie` (`watchlist_id`, `movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='片单电影表';

-- ============================================================================
-- 3. 影城管理
-- ============================================================================

-- 9. mv_cinemas 影城表
CREATE TABLE `mv_cinemas` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `account_name` VARCHAR(50) NOT NULL COMMENT '运营账号',
    `password_hash` CHAR(60) NOT NULL COMMENT 'bcrypt',
    `display_name` VARCHAR(100) NOT NULL COMMENT '对外展示名称',
    `slug` VARCHAR(100) NOT NULL COMMENT 'URL友好标识',
    `cover_url` VARCHAR(255) DEFAULT NULL COMMENT '封面图',
    `address_line` VARCHAR(255) DEFAULT NULL COMMENT '详细地址',
    `contact_phone` VARCHAR(20) DEFAULT NULL COMMENT '联系电话',
    `geo_lng` DECIMAL(10,7) DEFAULT NULL COMMENT '经度（高德 GCJ-02）',
    `geo_lat` DECIMAL(10,7) DEFAULT NULL COMMENT '纬度',
    `area_code` INT UNSIGNED DEFAULT NULL COMMENT '行政区划代码',
    `business_hours_start` TIME DEFAULT NULL COMMENT '营业开始',
    `business_hours_end` TIME DEFAULT NULL COMMENT '营业结束',
    `features` JSON DEFAULT NULL COMMENT '设施标签',
    `audit_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待审 1-通过 2-驳回',
    `audit_note` VARCHAR(255) DEFAULT NULL COMMENT '审核备注',
    `audit_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '审核次数',
    `operation_status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-营业 2-歇业 3-永久关闭',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_account_name` (`account_name`),
    UNIQUE KEY `uk_slug` (`slug`),
    KEY `idx_geo` (`geo_lng`, `geo_lat`),
    KEY `idx_area` (`area_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='影城表';

-- 10. mv_cinema_documents 影城证照表
CREATE TABLE `mv_cinema_documents` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `doc_type` TINYINT UNSIGNED NOT NULL COMMENT '1-营业执照 2-放映许可证 3-消防许可 4-卫生许可 5-其他',
    `file_url` VARCHAR(255) NOT NULL COMMENT '文件地址',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_cinema` (`cinema_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='影城证照表';

-- 11. mv_cinema_brands 影城品牌表
CREATE TABLE `mv_cinema_brands` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL COMMENT '品牌名（万达/金逸/CGV/百老汇）',
    `slug` VARCHAR(100) NOT NULL COMMENT 'URL标识',
    `logo_url` VARCHAR(255) DEFAULT NULL COMMENT 'Logo',
    `website` VARCHAR(255) DEFAULT NULL COMMENT '官网',
    `description` TEXT DEFAULT NULL COMMENT '品牌介绍',
    `founded_year` SMALLINT UNSIGNED DEFAULT NULL COMMENT '成立年份',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_name` (`name`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='影城品牌表';

-- 12. mv_cinema_brand_maps 品牌关联表
CREATE TABLE `mv_cinema_brand_maps` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `brand_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinema_brands.id',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_cinema_brand` (`cinema_id`, `brand_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='品牌关联表';

-- 13. mv_cinema_loyalty 影城忠诚度计划表
CREATE TABLE `mv_cinema_loyalty` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `card_number` VARCHAR(32) NOT NULL COMMENT '会员卡号',
    `stored_balance` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '储值余额',
    `total_saved` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '累计节省金额',
    `visit_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '到店次数',
    `tier_level` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-普通 1-银卡 2-金卡 3-钻石',
    `joined_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_card_number` (`card_number`),
    KEY `idx_user` (`user_id`),
    KEY `idx_cinema` (`cinema_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='影城忠诚度计划表';

-- ============================================================================
-- 4. 影厅与座位
-- ============================================================================

-- 14. mv_halls 影厅表
CREATE TABLE `mv_halls` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `name` VARCHAR(100) NOT NULL COMMENT '影厅名称',
    `hall_type` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-标准 1-IMAX 2-杜比 3-3D 4-4DX 5-ScreenX 6-VIP',
    `total_seats` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '座位总数',
    `row_count` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排数',
    `col_count` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '列数',
    `supports_3d` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否支持3D',
    `supports_hfr` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否支持高帧率(48/60fps)',
    `audio_system` VARCHAR(50) DEFAULT NULL COMMENT '音响系统（Dolby Atmos / DTS:X）',
    `screen_width_m` DECIMAL(4,1) DEFAULT NULL COMMENT '屏幕宽度(米)',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-正常 2-维护 3-停用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_cinema` (`cinema_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='影厅表';

-- 15. mv_hall_seats 座位模板表
CREATE TABLE `mv_hall_seats` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `hall_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_halls.id',
    `seat_label` VARCHAR(10) NOT NULL COMMENT '座位标签（如"5排12座"）',
    `row_index` TINYINT UNSIGNED NOT NULL COMMENT '行号',
    `col_index` TINYINT UNSIGNED NOT NULL COMMENT '列号',
    `seat_kind` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-标准 1-双人 2-VIP 3-无障碍 4-躺椅',
    `base_price` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '基础价',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-可用 2-维修 3-停用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_hall_seat` (`hall_id`, `row_index`, `col_index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='座位模板表';

-- 16. mv_seat_pricing_zones 动态定价区域表
CREATE TABLE `mv_seat_pricing_zones` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `hall_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_halls.id',
    `zone_name` VARCHAR(50) NOT NULL COMMENT '区域名称（黄金区/中间区/前排区）',
    `row_start` TINYINT UNSIGNED NOT NULL COMMENT '起始排',
    `row_end` TINYINT UNSIGNED NOT NULL COMMENT '结束排',
    `col_start` TINYINT UNSIGNED NOT NULL COMMENT '起始列',
    `col_end` TINYINT UNSIGNED NOT NULL COMMENT '结束列',
    `price_multiplier` DECIMAL(3,2) NOT NULL DEFAULT 1.00 COMMENT '价格倍率（1.50 = 加价50%）',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_hall` (`hall_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='动态定价区域表';

-- ============================================================================
-- 5. 电影内容
-- ============================================================================

-- 17. mv_movies 电影表
CREATE TABLE `mv_movies` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(200) NOT NULL COMMENT '中文片名',
    `title_en` VARCHAR(200) DEFAULT NULL COMMENT '英文/原片名',
    `slug` VARCHAR(200) NOT NULL COMMENT 'URL标识',
    `cover_url` VARCHAR(255) DEFAULT NULL COMMENT '海报URL',
    `backdrop_url` VARCHAR(255) DEFAULT NULL COMMENT '背景图URL',
    `synopsis` TEXT DEFAULT NULL COMMENT '剧情简介',
    `duration_minutes` INT UNSIGNED DEFAULT NULL COMMENT '时长(分钟)',
    `release_date` DATE DEFAULT NULL COMMENT '上映日期',
    `production_country` VARCHAR(100) DEFAULT NULL COMMENT '制片国家/地区',
    `content_rating` VARCHAR(10) DEFAULT NULL COMMENT '分级（G/PG/PG-13/R/NC-17）',
    `budget_usd` BIGINT UNSIGNED DEFAULT NULL COMMENT '制作预算(美元)',
    `box_office_usd` BIGINT UNSIGNED DEFAULT NULL COMMENT '全球票房(美元)',
    `imdb_id` VARCHAR(20) DEFAULT NULL COMMENT 'IMDb ID',
    `douban_id` VARCHAR(20) DEFAULT NULL COMMENT '豆瓣 ID',
    `avg_rating` DECIMAL(3,1) DEFAULT NULL COMMENT '缓存平均分',
    `rating_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '缓存评分人数',
    `want_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '缓存想看人数',
    `audit_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-草稿 1-审核中 2-通过 3-驳回',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`),
    KEY `idx_release` (`release_date`, `audit_status`),
    KEY `idx_rating` (`avg_rating`),
    KEY `idx_release_rating` (`release_date`, `avg_rating`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影表';

-- 18. mv_franchises 电影宇宙/系列表
CREATE TABLE `mv_franchises` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL COMMENT '系列名称（"漫威电影宇宙"）',
    `slug` VARCHAR(100) NOT NULL COMMENT 'URL标识',
    `description` TEXT DEFAULT NULL COMMENT '系列介绍',
    `logo_url` VARCHAR(255) DEFAULT NULL COMMENT '系列Logo',
    `total_movies` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '系列电影数（缓存）',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_name` (`name`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影宇宙/系列表';

-- 19. mv_movie_franchises 电影系列关联表
CREATE TABLE `mv_movie_franchises` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `franchise_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_franchises.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `sequence_order` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '观影顺序',
    `phase` VARCHAR(50) DEFAULT NULL COMMENT '阶段（MCU Phase 1-6）',
    `is_essential` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否必看',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_franchise_movie` (`franchise_id`, `movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影系列关联表';

-- 20. mv_genres 类型表
CREATE TABLE `mv_genres` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL COMMENT '类型名',
    `slug` VARCHAR(100) NOT NULL COMMENT 'URL标识',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '描述',
    `sort_order` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_name` (`name`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='类型表';

-- 21. mv_movie_genres 电影类型关联表
CREATE TABLE `mv_movie_genres` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `genre_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_genres.id',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_movie_genre` (`movie_id`, `genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影类型关联表';

-- 22. mv_movie_languages 电影语言表
CREATE TABLE `mv_movie_languages` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `language` VARCHAR(50) NOT NULL COMMENT '语言（原声/国语配音/粤语）',
    `subtitle` VARCHAR(50) NOT NULL COMMENT '字幕语言',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_movie_lang_sub` (`movie_id`, `language`, `subtitle`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影语言表';

-- 23. mv_movie_accessibility 无障碍支持表
CREATE TABLE `mv_movie_accessibility` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `has_closed_captions` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否有隐藏字幕',
    `has_audio_description` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否有口述影像',
    `has_sign_language` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否有手语翻译场次',
    `wheelchair_seats` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '轮椅专座数量',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_movie_id` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='无障碍支持表';

-- 24. mv_cast_crew 演职人员表
CREATE TABLE `mv_cast_crew` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `person_name` VARCHAR(100) NOT NULL COMMENT '姓名',
    `person_name_en` VARCHAR(100) DEFAULT NULL COMMENT '英文名',
    `role_name` VARCHAR(100) DEFAULT NULL COMMENT '角色名（演员适用）',
    `position` VARCHAR(50) NOT NULL COMMENT '职务（director/actor/writer/producer/cinematographer/composer）',
    `avatar_url` VARCHAR(255) DEFAULT NULL COMMENT '照片',
    `sort_order` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_person` (`person_name`),
    KEY `idx_movie` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='演职人员表';

-- 25. mv_movie_media 电影素材表
CREATE TABLE `mv_movie_media` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `media_type` TINYINT UNSIGNED NOT NULL COMMENT '1-预告片 2-剧照 3-海报 4-幕后花絮 5-访谈',
    `title` VARCHAR(100) DEFAULT NULL COMMENT '素材标题',
    `file_url` VARCHAR(255) NOT NULL COMMENT '文件地址',
    `thumbnail_url` VARCHAR(255) DEFAULT NULL COMMENT '缩略图',
    `sort_order` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_movie` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影素材表';

-- 26. mv_movie_ratings 电影评分表
CREATE TABLE `mv_movie_ratings` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `score` DECIMAL(2,1) NOT NULL COMMENT '评分 1.0-10.0（0.5步进）',
    `review_text` TEXT DEFAULT NULL COMMENT '文字评价',
    `contains_spoiler` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '含剧透',
    `helpful_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '有用数',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_movie` (`user_id`, `movie_id`),
    KEY `idx_movie_score` (`movie_id`, `score`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影评分表';

-- 27. mv_movie_news 电影资讯表
CREATE TABLE `mv_movie_news` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '关联电影（NULL=行业新闻）',
    `title` VARCHAR(200) NOT NULL COMMENT '标题',
    `cover_url` VARCHAR(255) DEFAULT NULL COMMENT '封面图',
    `digest` VARCHAR(500) DEFAULT NULL COMMENT '摘要',
    `body_html` MEDIUMTEXT DEFAULT NULL COMMENT 'HTML正文',
    `source_name` VARCHAR(100) DEFAULT NULL COMMENT '来源',
    `view_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '浏览数',
    `is_published` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '发布状态',
    `published_at` DATETIME DEFAULT NULL COMMENT '发布时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_movie` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='电影资讯表';

-- 28. mv_curated_lists 精选片单表
CREATE TABLE `mv_curated_lists` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(100) NOT NULL COMMENT '片单标题',
    `slug` VARCHAR(100) NOT NULL COMMENT 'URL标识',
    `description` VARCHAR(500) DEFAULT NULL COMMENT '描述',
    `cover_url` VARCHAR(255) DEFAULT NULL COMMENT '封面图',
    `curator_name` VARCHAR(50) DEFAULT NULL COMMENT '策展人',
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否启用',
    `published_at` DATETIME DEFAULT NULL COMMENT '发布时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='精选片单表';

-- 29. mv_curated_list_movies 精选片单关联表
CREATE TABLE `mv_curated_list_movies` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `list_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_curated_lists.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `sort_order` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `curator_note` VARCHAR(255) DEFAULT NULL COMMENT '策展语',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_list_movie` (`list_id`, `movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='精选片单关联表';

-- ============================================================================
-- 6. 排片与定价
-- ============================================================================

-- 30. mv_screenings 排片场次表
CREATE TABLE `mv_screenings` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `hall_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_halls.id',
    `show_date` DATE NOT NULL COMMENT '放映日期',
    `start_time` TIME NOT NULL COMMENT '开场时间',
    `end_time` TIME NOT NULL COMMENT '散场时间',
    `base_ticket_price` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '基准票价',
    `surge_multiplier` DECIMAL(3,2) NOT NULL DEFAULT 1.00 COMMENT '动态加价倍率（1.00=不加价）',
    `language_version` VARCHAR(50) DEFAULT NULL COMMENT '语言版本（原声/国语）',
    `subtitle_type` VARCHAR(50) DEFAULT NULL COMMENT '字幕类型',
    `is_presale` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '预售标识',
    `presale_start` DATETIME DEFAULT NULL COMMENT '预售开始时间',
    `available_seats` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '缓存：剩余座位数',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-正常 2-取消 3-售罄',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_show` (`show_date`, `start_time`),
    KEY `idx_movie_date` (`movie_id`, `show_date`),
    KEY `idx_hall_date` (`hall_id`, `show_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='排片场次表';

-- 31. mv_screening_seats 场次座位状态表
CREATE TABLE `mv_screening_seats` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `screening_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_screenings.id',
    `seat_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_hall_seats.id',
    `order_item_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_order_items.id（售出后关联）',
    `seat_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-空闲 1-锁定 2-售出 3-预留',
    `lock_session_id` VARCHAR(64) DEFAULT NULL COMMENT '锁定会话ID（Redis互查）',
    `lock_expires_at` DATETIME DEFAULT NULL COMMENT '锁定过期时间',
    `sold_price` DECIMAL(10,2) DEFAULT NULL COMMENT '实际售价',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_screening_seat` (`screening_id`, `seat_id`),
    KEY `idx_screening_status` (`screening_id`, `seat_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='场次座位状态表';

-- 32. mv_pricing_rules 动态定价规则表
CREATE TABLE `mv_pricing_rules` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `rule_name` VARCHAR(100) NOT NULL COMMENT '规则名称',
    `rule_type` TINYINT UNSIGNED NOT NULL COMMENT '1-时段加价 2-上座率加价 3-节假日加价 4-天气加价 5-自定义',
    `target_type` TINYINT UNSIGNED NOT NULL COMMENT '应用对象：1-电影 2-影城 3-影厅 4-全局',
    `target_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '目标ID',
    `conditions` JSON DEFAULT NULL COMMENT '触发条件',
    `adjustment` JSON DEFAULT NULL COMMENT '调价策略',
    `priority` INT NOT NULL DEFAULT 0 COMMENT '优先级（数值越大越优先）',
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否生效',
    `start_date` DATE DEFAULT NULL COMMENT '生效日期',
    `end_date` DATE DEFAULT NULL COMMENT '失效日期',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_target` (`target_type`, `target_id`),
    KEY `idx_active_date` (`is_active`, `start_date`, `end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='动态定价规则表';

-- 33. mv_price_alerts 降价提醒表
CREATE TABLE `mv_price_alerts` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `target_price` DECIMAL(10,2) NOT NULL COMMENT '目标价位',
    `is_triggered` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否已触发',
    `notify_channel` TINYINT UNSIGNED NOT NULL DEFAULT 2 COMMENT '1-短信 2-推送 3-邮件',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `triggered_at` DATETIME DEFAULT NULL COMMENT '触发时间',
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_movie` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='降价提醒表';

-- ============================================================================
-- 7. 订单与支付
-- ============================================================================

-- 34. mv_orders 订单表
CREATE TABLE `mv_orders` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `order_no` VARCHAR(32) NOT NULL COMMENT '订单号（MV + 雪花ID）',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `screening_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_screenings.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id（冗余提速）',
    `coupon_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_user_coupons.id',
    `ticket_count` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '票数',
    `subtotal` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '票面合计',
    `discount_amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '优惠金额',
    `total_paid` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '实付金额',
    `pay_channel` TINYINT UNSIGNED DEFAULT NULL COMMENT '0-未支付 1-微信 2-支付宝 3-银联 4-余额',
    `pay_transaction_id` VARCHAR(64) DEFAULT NULL COMMENT '第三方交易号',
    `order_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待支付 1-已支付 2-出票中 3-已完成 4-已取消 5-退款中 6-已退款 7-支付失败',
    `refund_amount` DECIMAL(10,2) DEFAULT NULL COMMENT '退款金额',
    `refund_reason` VARCHAR(255) DEFAULT NULL COMMENT '退款原因',
    `placed_at` DATETIME DEFAULT NULL COMMENT '下单时间',
    `paid_at` DATETIME DEFAULT NULL COMMENT '支付时间',
    `completed_at` DATETIME DEFAULT NULL COMMENT '完成时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order_no` (`order_no`),
    KEY `idx_user` (`user_id`, `order_status`),
    KEY `idx_screening` (`screening_id`),
    KEY `idx_status_time` (`order_status`, `placed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='订单表';

-- 35. mv_order_items 订单项表
CREATE TABLE `mv_order_items` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `order_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_orders.id',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `seat_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_hall_seats.id',
    `ticket_price` DECIMAL(10,2) NOT NULL COMMENT '该票单价',
    `qr_code` VARCHAR(128) DEFAULT NULL COMMENT '取票二维码',
    `qr_verified_at` DATETIME DEFAULT NULL COMMENT '验票时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_order` (`order_id`),
    KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='订单项表';

-- 36. mv_group_purchases 拼团购票表
CREATE TABLE `mv_group_purchases` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `screening_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_screenings.id',
    `initiator_id` BIGINT UNSIGNED NOT NULL COMMENT '发起人 → mv_users.id',
    `required_count` TINYINT UNSIGNED NOT NULL COMMENT '需要人数',
    `joined_count` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '已加入人数',
    `discount_rate` DECIMAL(3,2) NOT NULL DEFAULT 1.00 COMMENT '成团折扣率',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-组团中 1-已成团 2-已过期 3-已取消',
    `expires_at` DATETIME DEFAULT NULL COMMENT '过期时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_screening` (`screening_id`),
    KEY `idx_initiator` (`initiator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='拼团购票表';

-- 37. mv_group_purchase_members 拼团成员表
CREATE TABLE `mv_group_purchase_members` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `group_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_group_purchases.id',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `order_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_orders.id',
    `is_initiator` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否发起人',
    `joined_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_group_user` (`group_id`, `user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='拼团成员表';

-- ============================================================================
-- 8. 优惠与兑换
-- ============================================================================

-- 38. mv_coupon_templates 优惠券模板表
CREATE TABLE `mv_coupon_templates` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL COMMENT '名称',
    `coupon_kind` TINYINT UNSIGNED NOT NULL COMMENT '1-满减 2-折扣 3-免费票 4-买一赠一',
    `discount_value` DECIMAL(10,2) NOT NULL COMMENT '优惠值',
    `min_order_amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '最低订单金额',
    `max_discount_cap` DECIMAL(10,2) DEFAULT NULL COMMENT '折扣封顶',
    `total_quantity` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '总发行量（0=无上限）',
    `claimed_quantity` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '已领取数',
    `per_user_limit` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '每人限领',
    `valid_days` INT UNSIGNED NOT NULL COMMENT '领取后有效天数',
    `applicable_scope` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-通用 1-指定电影 2-指定影城 3-指定影厅类型',
    `scope_filters` JSON DEFAULT NULL COMMENT '范围过滤规则',
    `campaign_start` DATETIME DEFAULT NULL COMMENT '活动开始',
    `campaign_end` DATETIME DEFAULT NULL COMMENT '活动结束',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-待开始 2-进行中 3-已暂停 4-已结束',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='优惠券模板表';

-- 39. mv_user_coupons 用户优惠券表
CREATE TABLE `mv_user_coupons` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `template_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_coupon_templates.id',
    `coupon_code` VARCHAR(64) NOT NULL COMMENT '券码',
    `acquire_source` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-主动领取 2-兑换码 3-系统发放 4-VIP月赠 5-活动奖励',
    `used_order_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '使用的订单',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-未使用 1-已使用 2-已过期 3-已冻结',
    `expires_at` DATETIME DEFAULT NULL COMMENT '过期时间',
    `used_at` DATETIME DEFAULT NULL COMMENT '使用时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_coupon_code` (`coupon_code`),
    KEY `idx_user` (`user_id`),
    KEY `idx_template` (`template_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户优惠券表';

-- 40. mv_redeem_batches 兑换批次表
CREATE TABLE `mv_redeem_batches` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `batch_name` VARCHAR(100) NOT NULL COMMENT '批次名',
    `batch_type` TINYINT UNSIGNED NOT NULL COMMENT '1-兑换优惠券 2-激活VIP 3-订阅套餐',
    `coupon_template_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_coupon_templates.id',
    `vip_tier_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_vip_tiers.id',
    `plan_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_subscription_plans.id',
    `total_codes` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '生成数量',
    `redeemed_codes` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '已兑换数',
    `expires_at` DATETIME DEFAULT NULL COMMENT '过期时间',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-启用 2-停用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_batch_type` (`batch_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='兑换批次表';

-- 41. mv_redeem_codes 兑换码表
CREATE TABLE `mv_redeem_codes` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `batch_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_redeem_batches.id',
    `code_string` VARCHAR(32) NOT NULL COMMENT '兑换码',
    `user_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '兑换用户',
    `generated_coupon_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_user_coupons.id',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-未兑换 1-已兑换 2-已作废',
    `redeemed_at` DATETIME DEFAULT NULL COMMENT '兑换时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_code_string` (`code_string`),
    KEY `idx_batch` (`batch_id`),
    KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='兑换码表';

-- ============================================================================
-- 9. 会员与订阅
-- ============================================================================

-- 42. mv_vip_tiers VIP等级表
CREATE TABLE `mv_vip_tiers` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `tier_name` VARCHAR(50) NOT NULL COMMENT '等级名（银幕会员/金幕会员/钻石会员）',
    `tier_level` TINYINT UNSIGNED NOT NULL COMMENT '等级（1-5）',
    `discount_percent` DECIMAL(3,2) NOT NULL DEFAULT 1.00 COMMENT '折扣（0.95=95折）',
    `max_discount_per_order` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '单笔封顶（0=不封顶）',
    `monthly_free_coupons` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '月赠券',
    `points_multiplier` DECIMAL(3,2) NOT NULL DEFAULT 1.00 COMMENT '积分倍率',
    `upgrade_min_points` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '升级所需积分',
    `perks` JSON DEFAULT NULL COMMENT '权益列表',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-启用 2-禁用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_tier_level` (`tier_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='VIP等级表';

-- 43. mv_user_vip 用户VIP表
CREATE TABLE `mv_user_vip` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `tier_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_vip_tiers.id',
    `current_points` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '当前积分',
    `lifetime_points` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '累计积分',
    `vip_start_date` DATE DEFAULT NULL COMMENT 'VIP开始',
    `vip_end_date` DATE DEFAULT NULL COMMENT 'VIP到期',
    `monthly_coupons_sent` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '本月已发券',
    `auto_renew` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '自动续费',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    KEY `idx_tier` (`tier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户VIP表';

-- 44. mv_subscription_plans 订阅套餐表
CREATE TABLE `mv_subscription_plans` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `plan_name` VARCHAR(100) NOT NULL COMMENT '套餐名（"畅影月卡"、"家庭年卡"）',
    `plan_type` TINYINT UNSIGNED NOT NULL COMMENT '1-月卡 2-季卡 3-年卡 4-次卡',
    `monthly_quota` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '每月观影次数（0=不限）',
    `price` DECIMAL(10,2) NOT NULL COMMENT '套餐价格',
    `max_hall_types` JSON DEFAULT NULL COMMENT '适用影厅类型限制',
    `concurrent_streams` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '同时可持有效票数',
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否在售',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='订阅套餐表';

-- 45. mv_user_subscriptions 用户订阅表
CREATE TABLE `mv_user_subscriptions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `plan_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_subscription_plans.id',
    `start_date` DATE NOT NULL COMMENT '开始日期',
    `end_date` DATE NOT NULL COMMENT '结束日期',
    `remaining_quota` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '本月剩余次数',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-有效 2-已过期 3-已取消',
    `auto_renew` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '自动续费',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_plan` (`plan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户订阅表';

-- ============================================================================
-- 10. 互动与成就
-- ============================================================================

-- 46. mv_user_actions 用户行为表
CREATE TABLE `mv_user_actions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `action_type` TINYINT UNSIGNED NOT NULL COMMENT '1-收藏 2-关注 3-点赞 4-想看 5-已看',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_movie_action` (`user_id`, `movie_id`, `action_type`),
    KEY `idx_movie_action` (`movie_id`, `action_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户行为表';

-- 47. mv_badges 成就徽章表
CREATE TABLE `mv_badges` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `badge_name` VARCHAR(50) NOT NULL COMMENT '徽章名',
    `badge_icon` VARCHAR(255) DEFAULT NULL COMMENT '图标URL',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '获取条件描述',
    `unlock_rule` JSON DEFAULT NULL COMMENT '解锁规则',
    `rarity` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '稀有度：1-普通 2-稀有 3-史诗 4-传说',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='成就徽章表';

-- 48. mv_user_badge_awards 用户徽章表
CREATE TABLE `mv_user_badge_awards` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `badge_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_badges.id',
    `awarded_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '获得时间',
    `is_displayed` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否展示在个人主页',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_badge` (`user_id`, `badge_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户徽章表';

-- ============================================================================
-- 11. 客服与帮助
-- ============================================================================

-- 49. mv_support_tickets 客服工单表
CREATE TABLE `mv_support_tickets` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `order_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_orders.id',
    `ticket_type` TINYINT UNSIGNED NOT NULL COMMENT '1-投诉 2-咨询 3-建议 4-退款申请 5-技术问题',
    `subject` VARCHAR(200) NOT NULL COMMENT '主题',
    `priority_level` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-普通 1-加急 2-紧急',
    `ticket_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待分配 1-处理中 2-待回复 3-已解决 4-已关闭',
    `assigned_admin_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '处理人',
    `resolved_at` DATETIME DEFAULT NULL COMMENT '解决时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_status` (`ticket_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='客服工单表';

-- 50. mv_support_messages 客服消息表
CREATE TABLE `mv_support_messages` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `ticket_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_support_tickets.id',
    `sender_id` BIGINT UNSIGNED NOT NULL COMMENT '发送者',
    `sender_role` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-用户 1-客服 2-系统',
    `content_type` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-文本 1-图片 2-文件',
    `content` TEXT NOT NULL COMMENT '内容',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_ticket` (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='客服消息表';

-- 51. mv_help_categories 帮助分类表
CREATE TABLE `mv_help_categories` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL COMMENT '分类名',
    `slug` VARCHAR(50) NOT NULL COMMENT 'URL标识',
    `icon` VARCHAR(255) DEFAULT NULL COMMENT '图标',
    `sort_weight` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序权重',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='帮助分类表';

-- 52. mv_help_articles 帮助文章表
CREATE TABLE `mv_help_articles` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `category_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_help_categories.id',
    `title` VARCHAR(200) NOT NULL COMMENT '标题',
    `body_html` MEDIUMTEXT DEFAULT NULL COMMENT 'HTML正文',
    `sort_weight` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `view_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '浏览数',
    `helpful_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '有用数',
    `is_published` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '发布状态',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='帮助文章表';

-- ============================================================================
-- 12. 营销与反馈
-- ============================================================================

-- 53. mv_promotions 营销活动表
CREATE TABLE `mv_promotions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(200) NOT NULL COMMENT '活动标题',
    `promo_type` TINYINT UNSIGNED NOT NULL COMMENT '1-限时折扣 2-满减 3-买赠 4-秒杀 5-拼团 6-首单立减',
    `rules_config` JSON DEFAULT NULL COMMENT '规则配置',
    `starts_at` DATETIME DEFAULT NULL COMMENT '开始时间',
    `ends_at` DATETIME DEFAULT NULL COMMENT '结束时间',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-未开始 2-进行中 3-已结束 4-手动停止',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='营销活动表';

-- 54. mv_promotion_movies 活动电影表
CREATE TABLE `mv_promotion_movies` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `promotion_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_promotions.id',
    `movie_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_movies.id',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_promotion_movie` (`promotion_id`, `movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='活动电影表';

-- 55. mv_user_feedback 用户反馈表
CREATE TABLE `mv_user_feedback` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `feedback_type` TINYINT UNSIGNED NOT NULL COMMENT '1-功能建议 2-问题反馈 3-体验吐槽 4-功能请求',
    `content` TEXT NOT NULL COMMENT '内容',
    `attachments` JSON DEFAULT NULL COMMENT '附件URL列表',
    `status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待处理 1-已回复 2-已采纳 3-已关闭',
    `admin_reply` TEXT DEFAULT NULL COMMENT '官方回复',
    `replied_at` DATETIME DEFAULT NULL COMMENT '回复时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户反馈表';

-- ============================================================================
-- 13. 通知系统
-- ============================================================================

-- 56. mv_notify_templates 通知模板表
CREATE TABLE `mv_notify_templates` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `template_code` VARCHAR(50) NOT NULL COMMENT '模板编码',
    `template_name` VARCHAR(100) NOT NULL COMMENT '模板名称',
    `channel` TINYINT UNSIGNED NOT NULL COMMENT '1-短信 2-邮件 3-APP推送 4-小程序订阅 5-站内信',
    `subject_template` VARCHAR(200) DEFAULT NULL COMMENT '标题模板',
    `body_template` TEXT DEFAULT NULL COMMENT '正文模板',
    `variables` JSON DEFAULT NULL COMMENT '可用变量列表',
    `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否启用',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_template_code` (`template_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='通知模板表';

-- 57. mv_notify_logs 通知日志表
CREATE TABLE `mv_notify_logs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `template_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '→ mv_notify_templates.id',
    `channel` TINYINT UNSIGNED NOT NULL COMMENT '渠道',
    `recipient` VARCHAR(100) NOT NULL COMMENT '接收地址',
    `rendered_content` TEXT DEFAULT NULL COMMENT '渲染后内容',
    `send_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待发送 1-成功 2-失败',
    `error_detail` VARCHAR(500) DEFAULT NULL COMMENT '错误详情',
    `sent_at` DATETIME DEFAULT NULL COMMENT '发送时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_send_status` (`send_status`),
    KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='通知日志表';

-- 58. mv_notifications 站内通知表
CREATE TABLE `mv_notifications` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `notify_type` VARCHAR(30) NOT NULL COMMENT '类型（order/screening/promotion/system）',
    `title` VARCHAR(200) NOT NULL COMMENT '标题',
    `body` VARCHAR(500) DEFAULT NULL COMMENT '内容',
    `action_url` VARCHAR(255) DEFAULT NULL COMMENT '点击跳转链接',
    `is_read` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '已读',
    `read_at` DATETIME DEFAULT NULL COMMENT '阅读时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_user_read` (`user_id`, `is_read`),
    KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='站内通知表';

-- ============================================================================
-- 14. 卖品商城
-- ============================================================================

-- 59. mv_concessions 卖品分类表
CREATE TABLE `mv_concessions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL COMMENT '分类名',
    `slug` VARCHAR(50) NOT NULL COMMENT 'URL标识',
    `icon` VARCHAR(255) DEFAULT NULL COMMENT '图标',
    `sort_weight` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='卖品分类表';

-- 60. mv_concession_products 卖品商品表
CREATE TABLE `mv_concession_products` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `category_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_concessions.id',
    `product_name` VARCHAR(100) NOT NULL COMMENT '商品名',
    `image_url` VARCHAR(255) DEFAULT NULL COMMENT '图片',
    `unit_price` DECIMAL(10,2) NOT NULL COMMENT '单价',
    `stock` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '库存',
    `sales_count` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '销量',
    `is_on_sale` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '上架状态',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `deleted_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_cinema` (`cinema_id`),
    KEY `idx_category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='卖品商品表';

-- 61. mv_concession_orders 卖品订单表
CREATE TABLE `mv_concession_orders` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `order_no` VARCHAR(32) NOT NULL COMMENT '订单号',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `cinema_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_cinemas.id',
    `movie_order_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '关联电影票订单',
    `total_amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '总额',
    `order_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-待支付 1-已支付 2-已取货 3-已取消',
    `paid_at` DATETIME DEFAULT NULL COMMENT '支付时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order_no` (`order_no`),
    KEY `idx_user` (`user_id`),
    KEY `idx_cinema` (`cinema_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='卖品订单表';

-- 62. mv_concession_order_items 卖品订单项表
CREATE TABLE `mv_concession_order_items` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `order_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_concession_orders.id',
    `product_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_concession_products.id',
    `quantity` INT UNSIGNED NOT NULL DEFAULT 1 COMMENT '数量',
    `unit_price_snapshot` DECIMAL(10,2) NOT NULL COMMENT '下单时单价',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_order` (`order_id`),
    KEY `idx_product` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='卖品订单项表';

-- ============================================================================
-- 15. 系统日志
-- ============================================================================

-- 63. mv_audit_logs 审计日志表（immutable）
CREATE TABLE `mv_audit_logs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '操作人（可空）',
    `actor_type` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0-用户 1-影城 2-管理员 3-系统',
    `action_module` VARCHAR(50) NOT NULL COMMENT '模块',
    `action_name` VARCHAR(50) NOT NULL COMMENT '操作',
    `target_type` VARCHAR(50) DEFAULT NULL COMMENT '对象类型',
    `target_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '对象ID',
    `request_method` VARCHAR(10) DEFAULT NULL COMMENT 'HTTP方法',
    `request_path` VARCHAR(255) DEFAULT NULL COMMENT '请求路径',
    `request_body` JSON DEFAULT NULL COMMENT '请求体（脱敏）',
    `status_code` SMALLINT UNSIGNED DEFAULT NULL COMMENT '响应状态码',
    `ip_address` VARCHAR(45) DEFAULT NULL COMMENT 'IPv6兼容',
    `user_agent` VARCHAR(500) DEFAULT NULL COMMENT 'UA',
    `duration_ms` INT UNSIGNED DEFAULT NULL COMMENT '执行耗时',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '仅有创建时间，不可修改删除',
    PRIMARY KEY (`id`),
    KEY `idx_created` (`created_at`),
    KEY `idx_user` (`user_id`, `action_module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='审计日志表（immutable）';

-- 64. mv_screening_reminders 开场提醒表
CREATE TABLE `mv_screening_reminders` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_users.id',
    `screening_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_screenings.id',
    `order_id` BIGINT UNSIGNED NOT NULL COMMENT '→ mv_orders.id',
    `remind_before_min` INT UNSIGNED NOT NULL DEFAULT 30 COMMENT '提前多少分钟提醒',
    `notify_channel` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '1-推送 2-短信 3-微信',
    `is_sent` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否已发送',
    `scheduled_at` DATETIME DEFAULT NULL COMMENT '计划发送时间',
    `sent_at` DATETIME DEFAULT NULL COMMENT '实际发送时间',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_screening` (`screening_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='开场提醒表';
