-- ============================================================================
-- CineVault 电影票务平台 — 种子数据
-- 数据库: cinevault
-- 生成日期: 2026-06-21
-- bcrypt('123456') = $2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 1. 角色数据
-- ============================================================================

INSERT INTO `mv_roles` (`name`, `slug`, `description`, `is_system`, `status`) VALUES
('超级管理员', 'super_admin', '系统最高权限，管理所有模块和系统配置', 1, 1),
('管理员', 'admin', '日常运营管理，内容审核与数据管理', 1, 1),
('影城运营', 'cinema_operator', '影城管理，排片与订单运营', 1, 1),
('普通用户', 'customer', '平台注册用户，购票与互动', 1, 1);

-- ============================================================================
-- 2. 权限数据
-- ============================================================================

-- 电影模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看电影', 'movies.read', 'movies', '查看电影列表与详情'),
('创建电影', 'movies.create', 'movies', '创建新电影条目'),
('更新电影', 'movies.update', 'movies', '编辑电影信息'),
('删除电影', 'movies.delete', 'movies', '删除电影条目'),
('审核电影', 'movies.audit', 'movies', '审核电影内容');

-- 订单模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看订单', 'orders.read', 'orders', '查看订单列表与详情'),
('创建订单', 'orders.create', 'orders', '创建购票订单'),
('更新订单', 'orders.update', 'orders', '修改订单信息'),
('删除订单', 'orders.delete', 'orders', '删除订单记录'),
('退款操作', 'orders.refund', 'orders', '执行退款操作'),
('订单导出', 'orders.export', 'orders', '导出订单报表');

-- 用户模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看用户', 'users.read', 'users', '查看用户列表与详情'),
('创建用户', 'users.create', 'users', '创建用户账号'),
('更新用户', 'users.update', 'users', '编辑用户信息'),
('删除用户', 'users.delete', 'users', '删除用户账号'),
('管理用户状态', 'users.manage_status', 'users', '冻结/解冻/注销用户'),
('查看KYC信息', 'users.view_kyc', 'users', '查看实名认证信息');

-- 影城模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看影城', 'cinemas.read', 'cinemas', '查看影城列表与详情'),
('创建影城', 'cinemas.create', 'cinemas', '创建影城账号'),
('更新影城', 'cinemas.update', 'cinemas', '编辑影城信息'),
('删除影城', 'cinemas.delete', 'cinemas', '删除影城'),
('审核影城', 'cinemas.audit', 'cinemas', '审核影城入驻信息');

-- 影厅模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看影厅', 'halls.read', 'halls', '查看影厅列表与详情'),
('创建影厅', 'halls.create', 'halls', '创建影厅'),
('更新影厅', 'halls.update', 'halls', '编辑影厅信息'),
('删除影厅', 'halls.delete', 'halls', '删除影厅');

-- 排片模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看排片', 'screenings.read', 'screenings', '查看排片场次'),
('创建排片', 'screenings.create', 'screenings', '创建排片场次'),
('更新排片', 'screenings.update', 'screenings', '编辑排片场次'),
('删除排片', 'screenings.delete', 'screenings', '删除排片场次');

-- 优惠券模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看优惠券', 'coupons.read', 'coupons', '查看优惠券'),
('创建优惠券', 'coupons.create', 'coupons', '创建优惠券模板'),
('更新优惠券', 'coupons.update', 'coupons', '编辑优惠券'),
('删除优惠券', 'coupons.delete', 'coupons', '删除优惠券'),
('发放优惠券', 'coupons.grant', 'coupons', '向用户发放优惠券');

-- 营销模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看营销活动', 'promotions.read', 'promotions', '查看营销活动'),
('创建营销活动', 'promotions.create', 'promotions', '创建营销活动'),
('更新营销活动', 'promotions.update', 'promotions', '编辑营销活动'),
('删除营销活动', 'promotions.delete', 'promotions', '删除营销活动');

-- 会员模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看VIP', 'vip.read', 'vip', '查看VIP信息'),
('管理VIP等级', 'vip.manage_tiers', 'vip', '创建/编辑VIP等级'),
('管理用户VIP', 'vip.manage_users', 'vip', '管理用户VIP状态');

-- 卖品模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看卖品', 'concessions.read', 'concessions', '查看卖品商品'),
('管理卖品', 'concessions.manage', 'concessions', '创建/编辑卖品商品'),
('查看卖品订单', 'concessions.orders', 'concessions', '查看卖品订单');

-- 通知模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看通知', 'notifications.read', 'notifications', '查看通知记录'),
('发送通知', 'notifications.send', 'notifications', '发送消息通知'),
('管理通知模板', 'notifications.templates', 'notifications', '管理通知模板');

-- 客服模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看工单', 'support.read', 'support', '查看客服工单'),
('处理工单', 'support.manage', 'support', '受理与回复工单'),
('管理帮助中心', 'support.help', 'support', '管理帮助分类与文章');

-- 系统模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看系统配置', 'system.read', 'system', '查看系统配置'),
('修改系统配置', 'system.settings', 'system', '修改系统全局设置'),
('查看审计日志', 'system.audit', 'system', '查看操作审计日志'),
('查看数据统计', 'system.stats', 'system', '查看数据统计面板');

-- 财务模块
INSERT INTO `mv_permissions` (`name`, `code`, `group_name`, `description`) VALUES
('查看财务数据', 'finance.read', 'finance', '查看财务报表'),
('处理退款', 'finance.refund', 'finance', '审核与执行退款'),
('导出财务报表', 'finance.export', 'finance', '导出财务数据');

-- ============================================================================
-- 3. 角色-权限关联
-- ============================================================================

-- super_admin (role_id=1): 拥有全部权限
INSERT INTO `mv_role_permissions` (`role_id`, `permission_id`)
SELECT (SELECT `id` FROM `mv_roles` WHERE `slug` = 'super_admin'), `id`
FROM `mv_permissions`;

-- admin (role_id=2): 拥有除系统审计外的绝大多数权限
INSERT INTO `mv_role_permissions` (`role_id`, `permission_id`)
SELECT (SELECT `id` FROM `mv_roles` WHERE `slug` = 'admin'), `id`
FROM `mv_permissions`
WHERE `code` NOT IN ('system.audit', 'users.delete', 'movies.delete', 'cinemas.delete');

-- cinema_operator (role_id=3): 影城相关 + 订单运营 + 排片管理 + 卖品管理
INSERT INTO `mv_role_permissions` (`role_id`, `permission_id`)
SELECT (SELECT `id` FROM `mv_roles` WHERE `slug` = 'cinema_operator'), `id`
FROM `mv_permissions`
WHERE `code` IN (
    'movies.read',
    'orders.read', 'orders.create', 'orders.update', 'orders.refund',
    'cinemas.read', 'cinemas.update',
    'halls.read', 'halls.create', 'halls.update',
    'screenings.read', 'screenings.create', 'screenings.update', 'screenings.delete',
    'coupons.read', 'coupons.grant',
    'promotions.read',
    'vip.read',
    'concessions.read', 'concessions.manage', 'concessions.orders',
    'notifications.read', 'notifications.send',
    'support.read',
    'finance.read'
);

-- customer (role_id=4): 基础用户权限
INSERT INTO `mv_role_permissions` (`role_id`, `permission_id`)
SELECT (SELECT `id` FROM `mv_roles` WHERE `slug` = 'customer'), `id`
FROM `mv_permissions`
WHERE `code` IN (
    'movies.read',
    'orders.read', 'orders.create', 'orders.update',
    'cinemas.read',
    'halls.read',
    'screenings.read',
    'coupons.read',
    'promotions.read',
    'vip.read',
    'concessions.read',
    'notifications.read',
    'support.read', 'support.manage'
);

-- ============================================================================
-- 4. 用户数据
-- ============================================================================

-- bcrypt hash of '123456': $2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe

-- 超级管理员
INSERT INTO `mv_users` (`role_id`, `nickname`, `email`, `phone`, `password_hash`, `gender`, `reg_source`, `account_status`)
VALUES (
    (SELECT `id` FROM `mv_roles` WHERE `slug` = 'super_admin'),
    '系统管理员',
    'admin@cinevault.com',
    '13800000001',
    '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
    0,
    'admin',
    0
);

-- 普通测试用户
INSERT INTO `mv_users` (`role_id`, `nickname`, `email`, `phone`, `password_hash`, `gender`, `reg_source`, `account_status`)
VALUES (
    (SELECT `id` FROM `mv_roles` WHERE `slug` = 'customer'),
    '测试用户',
    'testuser@cinevault.com',
    '13800000002',
    '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
    2,
    'web',
    0
);

-- 测试影城运营
INSERT INTO `mv_users` (`role_id`, `nickname`, `email`, `phone`, `password_hash`, `gender`, `reg_source`, `account_status`)
VALUES (
    (SELECT `id` FROM `mv_roles` WHERE `slug` = 'cinema_operator'),
    '影城运营测试',
    'testcinema@cinevault.com',
    '13800000003',
    '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
    1,
    'web',
    0
);

-- ============================================================================
-- 5. 电影类型
-- ============================================================================

INSERT INTO `mv_genres` (`name`, `slug`, `description`, `sort_order`) VALUES
('动作', 'action', '动作片，包含打斗、追逐、枪战等场景', 1),
('喜剧', 'comedy', '喜剧片，以幽默诙谐为特色', 2),
('科幻', 'sci-fi', '科幻片，涉及未来科技与幻想设定', 3),
('恐怖', 'horror', '恐怖片，营造紧张惊悚氛围', 4),
('剧情', 'drama', '剧情片，注重人物故事与情感表达', 5),
('爱情', 'romance', '爱情片，讲述浪漫感情故事', 6),
('动画', 'animation', '动画片，以动画技术制作', 7),
('纪录片', 'documentary', '纪录片，记录真实事件与人事物', 8),
('悬疑', 'thriller', '悬疑片，充满悬念与推理元素', 9),
('奇幻', 'fantasy', '奇幻片，包含魔法与超自然元素', 10),
('战争', 'war', '战争片，描绘战争与军事题材', 11),
('武侠', 'wuxia', '武侠片，中国武侠文化题材', 12);

-- ============================================================================
-- 6. VIP等级
-- ============================================================================

INSERT INTO `mv_vip_tiers` (`tier_name`, `tier_level`, `discount_percent`, `max_discount_per_order`, `monthly_free_coupons`, `points_multiplier`, `upgrade_min_points`, `perks`, `status`) VALUES
('银幕会员', 1, 0.98, 0.00, 0, 1.00, 0,
    '["生日福利","会员专享价","积分加速10%"]', 1),
('金幕会员', 2, 0.95, 50.00, 1, 1.20, 500,
    '["生日福利","会员专享价","积分加速20%","每月赠券1张","优先选座"]', 1),
('铂金会员', 3, 0.90, 100.00, 2, 1.50, 2000,
    '["生日福利","会员专享价","积分加速50%","每月赠券2张","优先选座","专属客服","IMAX特惠"]', 1),
('钻石会员', 4, 0.85, 200.00, 3, 2.00, 5000,
    '["生日福利","会员专享价","积分加速100%","每月赠券3张","优先选座","专属客服","IMAX特惠","免费停车","年度礼盒","首映礼邀请"]', 1);

-- ============================================================================
-- 7. 样本电影
-- ============================================================================

INSERT INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `budget_usd`, `box_office_usd`, `imdb_id`, `douban_id`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
(
    '星际穿越',
    'Interstellar',
    'interstellar',
    'https://picsum.photos/seed/interstellar/400/600',
    '在不远的未来，地球气候已经不适合粮食生长，水资源枯竭，饥荒肆虐。前NASA宇航员库珀被选中执行一项穿越虫洞的星际旅行任务，为人类寻找新的家园。在浩瀚宇宙中，他们穿越时间与空间，探索未知的维度，面对人类存亡的终极考验。',
    169,
    '2014-11-12',
    '美国',
    'PG-13',
    165000000,
    773000000,
    'tt0816692',
    '1889243',
    9.3,
    1850000,
    1250000,
    2
),
(
    '流浪地球',
    'The Wandering Earth',
    'the-wandering-earth',
    'https://picsum.photos/seed/wandering_earth/400/600',
    '太阳即将毁灭，人类在地球表面建造出巨大的推进器，寻找新的家园。面对宇宙的未知与危险，一群勇敢的人类挺身而出，展开了争分夺秒的生死之战。这是一场关乎人类命运的宏大旅程。',
    125,
    '2019-02-05',
    '中国',
    'PG-13',
    48000000,
    700000000,
    'tt7605074',
    '26266893',
    7.9,
    3200000,
    2800000,
    2
),
(
    '千与千寻',
    'Spirited Away',
    'spirited-away',
    'https://picsum.photos/seed/spirited_away/400/600',
    '少女千寻和父母误入了一个神秘的世界，父母因为贪吃变成了猪。为了救回父母，千寻不得不在汤屋工作。在少年白龙的帮助下，千寻开始了她的奇幻冒险之旅，逐渐成长为一个勇敢坚强的女孩。',
    125,
    '2001-07-20',
    '日本',
    'G',
    19000000,
    395000000,
    'tt0245429',
    '1291561',
    9.4,
    2200000,
    1500000,
    2
),
(
    '盗梦空间',
    'Inception',
    'inception',
    'https://picsum.photos/seed/inception/400/600',
    '道姆·柯布是一个经验老道的窃贼，他能够潜入人们梦境之中，窃取潜意识中最有价值的秘密。柯布被赋予了一项看似不可能的任务——不是窃取想法，而是植入想法。如果能成功，这将是他重获自由的机会。',
    148,
    '2010-07-16',
    '美国',
    'PG-13',
    160000000,
    839000000,
    'tt1375666',
    '3541415',
    9.3,
    2100000,
    1800000,
    2
),
(
    '你好，李焕英',
    'Hi, Mom',
    'hi-mom',
    'https://picsum.photos/seed/hi_mom/400/600',
    '2001年的某一天，刚考上大学的贾晓玲遭遇了人生中的一次大变故。一心想要成为母亲骄傲的她，竟意外回到了1981年，与年轻时的母亲李焕英相遇。两人形影不离，宛如闺蜜。贾晓玲想凭借自己的超前思维，让母亲"大有作为"。',
    128,
    '2021-02-12',
    '中国',
    'PG',
    53000000,
    848000000,
    'tt13364790',
    '34841067',
    8.1,
    2800000,
    3500000,
    2
),
(
    '肖申克的救赎',
    'The Shawshank Redemption',
    'shawshank-redemption',
    'https://picsum.photos/seed/shawshank/400/600',
    '银行家安迪因被误判杀害妻子及其情人而被关进了肖申克监狱。在监狱中，他结识了囚犯瑞德，两人成为挚友。凭借自己的才智和毅力，安迪在监狱中赢得了尊重，同时也在暗中谋划着一个令人震惊的越狱计划。',
    142,
    '1994-09-23',
    '美国',
    'R',
    25000000,
    73300000,
    'tt0111161',
    '1292052',
    9.7,
    2900000,
    3200000,
    2
);

-- ============================================================================
-- 8. 电影-类型关联
-- ============================================================================

-- 星际穿越: 科幻 + 剧情 + 悬疑
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'sci-fi')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'drama')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'thriller'));

-- 流浪地球: 科幻 + 动作 + 剧情
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'sci-fi')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'action')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'drama'));

-- 千与千寻: 动画 + 奇幻 + 剧情
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'animation')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'fantasy')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'drama'));

-- 盗梦空间: 科幻 + 动作 + 悬疑
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'sci-fi')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'action')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'thriller'));

-- 你好，李焕英: 喜剧 + 剧情 + 爱情
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'comedy')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'drama')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'romance'));

-- 肖申克的救赎: 剧情 + 悬疑
INSERT INTO `mv_movie_genres` (`movie_id`, `genre_id`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'shawshank-redemption'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'drama')),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'shawshank-redemption'), (SELECT `id` FROM `mv_genres` WHERE `slug` = 'thriller'));

-- ============================================================================
-- 9. 影城数据
-- ============================================================================

INSERT INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
(
    'cinevault_wanda',
    '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
    'CineVault 万达旗舰店',
    'cinevault-wanda',
    'https://picsum.photos/seed/cinema_wanda/400/600',
    '北京市朝阳区建国路93号万达广场5层',
    '010-88886666',
    116.4713700,
    39.9087200,
    110105,
    '09:00:00',
    '23:30:00',
    '["IMAX","杜比全景声","4K","3D","VIP厅","停车","无障碍"]',
    1,
    1
),
(
    'cinevault_jinyi',
    '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
    'CineVault 金逸影城（中关村店）',
    'cinevault-jinyi',
    'https://picsum.photos/seed/cinema_jinyi/400/600',
    '北京市海淀区中关村大街15号购物中心B1',
    '010-66668888',
    116.3174500,
    39.9836100,
    110108,
    '10:00:00',
    '22:00:00',
    '["杜比全景声","4K","3D","RealD","停车","无障碍"]',
    1,
    1
);

-- ============================================================================
-- 10. 影厅数据
-- ============================================================================

-- 万达旗舰店 影厅
INSERT INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'), 'IMAX厅', 1, 120, 10, 12, 1, 1, 'Dolby Atmos', 22.5, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'), '1号标准厅', 0, 80, 8, 10, 1, 0, 'Dolby Atmos', 16.0, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'), '2号VIP厅', 6, 30, 5, 6, 1, 0, 'DTS:X', 12.0, 1);

-- 金逸中关村 影厅
INSERT INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi'), '1号杜比厅', 2, 100, 10, 10, 1, 1, 'Dolby Atmos', 18.0, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi'), '2号标准厅', 0, 60, 6, 10, 1, 0, 'DTS:X', 14.0, 1);

-- ============================================================================
-- 11. 座位模板数据
-- ============================================================================

-- 生成万达 IMAX厅 座位 (10排 x 12列 = 120座)
-- 为了简洁，使用存储过程风格的批量插入，仅生成部分代表性座位
-- 实际项目中建议用程序批量生成

-- 万达 IMAX厅 (hall_id: 通过子查询获取)
-- 第1-3排: 前排 (seat_kind=0, base_price=50)
-- 第4-7排: 中间黄金区 (seat_kind=0, base_price=70)
-- 第8-10排: 后排 (seat_kind=0, base_price=60)
-- 其中部分双人座和VIP座

-- 使用 INSERT INTO ... SELECT 批量生成 IMAX厅座位
INSERT INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT
    h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`,
    c.`c`,
    CASE
        WHEN r.`r` IN (3, 4) AND c.`c` IN (5, 6) THEN 1   -- 双人座
        WHEN r.`r` IN (7, 8) AND c.`c` IN (6, 7) THEN 2   -- VIP座
        WHEN c.`c` = 12 THEN 3                              -- 无障碍座
        ELSE 0                                               -- 标准
    END,
    CASE
        WHEN r.`r` <= 3 THEN 50.00
        WHEN r.`r` <= 7 THEN 70.00
        ELSE 60.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12
) c;

-- 万达 1号标准厅 座位 (8排 x 10列 = 80座)
INSERT INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT
    h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`,
    c.`c`,
    CASE
        WHEN r.`r` = 4 AND c.`c` IN (4, 5) THEN 1   -- 双人座
        WHEN c.`c` = 10 THEN 3                        -- 无障碍座
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 40.00
        WHEN r.`r` <= 6 THEN 55.00
        ELSE 45.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
    UNION ALL SELECT 10
) c;

-- 万达 2号VIP厅 座位 (5排 x 6列 = 30座)
INSERT INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT
    h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`,
    c.`c`,
    CASE
        WHEN r.`r` IN (2, 3) AND c.`c` IN (2, 3, 4, 5) THEN 4  -- 躺椅
        WHEN c.`c` IN (1, 2) AND r.`r` = 5 THEN 1               -- 双人
        ELSE 2                                                    -- VIP座
    END,
    120.00,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '2号VIP厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
) c;

-- 金逸 1号杜比厅 座位 (10排 x 10列 = 100座)
INSERT INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT
    h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`,
    c.`c`,
    CASE
        WHEN r.`r` IN (4, 5) AND c.`c` IN (4, 5, 6, 7) THEN 2  -- VIP
        WHEN c.`c` = 10 THEN 3                                    -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 45.00
        WHEN r.`r` <= 7 THEN 65.00
        ELSE 55.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
    UNION ALL SELECT 10
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
    UNION ALL SELECT 10
) c;

-- 金逸 2号标准厅 座位 (6排 x 10列 = 60座)
INSERT INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT
    h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`,
    c.`c`,
    CASE
        WHEN c.`c` = 10 THEN 3  -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 2 THEN 35.00
        WHEN r.`r` <= 4 THEN 50.00
        ELSE 40.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
    UNION ALL SELECT 10
) c;

-- ============================================================================
-- 12. 排片场次数据
-- ============================================================================

-- 万达 IMAX厅 - 星际穿越 (明天)
INSERT INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')),
    CURDATE() + INTERVAL 1 DAY,
    '14:30:00',
    '17:19:00',
    80.00,
    '英语原声',
    '中文字幕',
    1,
    120,
    1
),
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')),
    CURDATE() + INTERVAL 1 DAY,
    '19:00:00',
    '21:49:00',
    100.00,
    '英语原声',
    '中文字幕',
    1,
    120,
    1
);

-- 万达 1号标准厅 - 流浪地球 (明天)
INSERT INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')),
    CURDATE() + INTERVAL 1 DAY,
    '15:00:00',
    '17:05:00',
    50.00,
    '国语',
    '中文字幕',
    0,
    80,
    1
),
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')),
    CURDATE() + INTERVAL 1 DAY,
    '19:30:00',
    '21:35:00',
    60.00,
    '国语',
    '中文字幕',
    0,
    80,
    1
);

-- 万达 VIP厅 - 千与千寻 (明天)
INSERT INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '2号VIP厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda')),
    CURDATE() + INTERVAL 1 DAY,
    '16:00:00',
    '18:05:00',
    150.00,
    '日语原声',
    '中文字幕',
    1,
    30,
    1
);

-- 金逸 1号杜比厅 - 盗梦空间 (明天)
INSERT INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi')),
    CURDATE() + INTERVAL 1 DAY,
    '14:00:00',
    '16:28:00',
    70.00,
    '英语原声',
    '中文字幕',
    1,
    100,
    1
),
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi')),
    CURDATE() + INTERVAL 1 DAY,
    '19:30:00',
    '21:58:00',
    80.00,
    '英语原声',
    '中文字幕',
    1,
    100,
    1
);

-- 金逸 2号标准厅 - 你好，李焕英 (明天)
INSERT INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
(
    (SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'),
    (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi')),
    CURDATE() + INTERVAL 1 DAY,
    '16:30:00',
    '18:38:00',
    45.00,
    '国语',
    '中文字幕',
    0,
    60,
    1
);

-- ============================================================================
-- 13. 演职人员数据（部分示例）
-- ============================================================================

-- 星际穿越 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), '克里斯托弗·诺兰', 'Christopher Nolan', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), '马修·麦康纳', 'Matthew McConaughey', '库珀', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'interstellar'), '安妮·海瑟薇', 'Anne Hathaway', '布兰德', 'actor', 3);

-- 流浪地球 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), '郭帆', 'Guo Fan', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), '吴京', 'Wu Jing', '刘培强', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'the-wandering-earth'), '屈楚萧', 'Qu Chuxiao', '刘启', 'actor', 3);

-- 千与千寻 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'), '宫崎骏', 'Hayao Miyazaki', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spirited-away'), '柊瑠美', 'Rumi Hiiragi', '千寻', 'actor', 2);

-- 盗梦空间 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), '克里斯托弗·诺兰', 'Christopher Nolan', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), '莱昂纳多·迪卡普里奥', 'Leonardo DiCaprio', '柯布', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'inception'), '约瑟夫·戈登-莱维特', 'Joseph Gordon-Levitt', '亚瑟', 'actor', 3);

-- 你好，李焕英 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), '贾玲', 'Jia Ling', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), '贾玲', 'Jia Ling', '贾晓玲', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'hi-mom'), '张小斐', 'Zhang Xiaofei', '李焕英', 'actor', 3);

-- 肖申克的救赎 演职人员
INSERT INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'shawshank-redemption'), '弗兰克·德拉邦特', 'Frank Darabont', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'shawshank-redemption'), '蒂姆·罗宾斯', 'Tim Robbins', '安迪', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'shawshank-redemption'), '摩根·弗里曼', 'Morgan Freeman', '瑞德', 'actor', 3);

-- ============================================================================
-- 14. 优惠券模板数据
-- ============================================================================

INSERT INTO `mv_coupon_templates` (`name`, `coupon_kind`, `discount_value`, `min_order_amount`, `max_discount_cap`, `total_quantity`, `claimed_quantity`, `per_user_limit`, `valid_days`, `applicable_scope`, `scope_filters`, `campaign_start`, `campaign_end`, `status`) VALUES
(
    '新用户满50减10',
    1,
    10.00,
    50.00,
    NULL,
    10000,
    0,
    1,
    30,
    0,
    NULL,
    NOW(),
    DATE_ADD(NOW(), INTERVAL 90 DAY),
    2
),
(
    'IMAX 9折优惠',
    2,
    0.90,
    0.00,
    20.00,
    5000,
    0,
    2,
    60,
    3,
    '{"hall_types":[1]}',
    NOW(),
    DATE_ADD(NOW(), INTERVAL 90 DAY),
    2
),
(
    '全场8折券',
    2,
    0.80,
    0.00,
    30.00,
    3000,
    0,
    1,
    15,
    0,
    NULL,
    NOW(),
    DATE_ADD(NOW(), INTERVAL 30 DAY),
    2
);

-- ============================================================================
-- 15. 卖品分类与商品
-- ============================================================================

INSERT INTO `mv_concessions` (`name`, `slug`, `icon`, `sort_weight`) VALUES
('爆米花', 'popcorn', '/icons/popcorn.png', 1),
('饮料', 'beverages', '/icons/beverages.png', 2),
('零食', 'snacks', '/icons/snacks.png', 3),
('套餐', 'combos', '/icons/combos.png', 4);

-- 万达 卖品商品
INSERT INTO `mv_concession_products` (`cinema_id`, `category_id`, `product_name`, `image_url`, `unit_price`, `stock`, `is_on_sale`) VALUES
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
    '大份爆米花', '/products/large_popcorn/400/600', 28.00, 500, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
    '中份爆米花', '/products/medium_popcorn/400/600', 22.00, 500, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
    '大可乐', '/products/large_cola/400/600', 15.00, 800, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
    '矿泉水', '/products/water/400/600', 8.00, 1000, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'snacks'),
    '薯片', '/products/chips/400/600', 12.00, 300, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'combos'),
    '双人观影套餐（2中爆+2可乐）', '/products/couple_combo/400/600', 59.00, 200, 1
),
(
    (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'),
    (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'combos'),
    '家庭观影套餐（1大爆+3可乐+2薯片）', '/products/family_combo/400/600', 89.00, 150, 1
);

-- ============================================================================
-- 16. 电影院线品牌数据
-- ============================================================================

INSERT INTO `mv_cinema_brands` (`name`, `slug`, `description`, `founded_year`) VALUES
('万达影城', 'wanda-cinema', '中国领先的电影院线品牌，覆盖全国主要城市，以IMAX和高端影厅著称', 2005),
('金逸影城', 'jinyi-cinema', '金逸影视旗下连锁影院品牌，注重观影体验与服务品质', 2004),
('CGV影城', 'cgv-cinema', '韩国CJ集团旗下多厅影院品牌，以4DX和ScreenX技术为特色', 1996),
('百老汇影城', 'broadway-cinema', '香港百老汇院线旗下品牌，主打精品文艺影院定位', 1950);

-- 品牌关联
INSERT INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-wanda'), (SELECT `id` FROM `mv_cinema_brands` WHERE `slug` = 'wanda-cinema')),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cinevault-jinyi'), (SELECT `id` FROM `mv_cinema_brands` WHERE `slug` = 'jinyi-cinema'));

-- ============================================================================
-- 17. 成就徽章数据
-- ============================================================================

INSERT INTO `mv_badges` (`badge_name`, `badge_icon`, `description`, `unlock_rule`, `rarity`) VALUES
('初次观影', '/badges/first_watch.png', '完成首次购票观影', '{"action":"booking_count","threshold":1}', 1),
('电影爱好者', '/badges/movie_lover.png', '累计观影10次', '{"action":"booking_count","threshold":10}', 1),
('资深影迷', '/badges/veteran.png', '累计观影50次', '{"action":"booking_count","threshold":50}', 2),
('影评达人', '/badges/critic.png', '发表10条影评', '{"action":"review_count","threshold":10}', 2),
('社交之星', '/badges/social_star.png', '获得100个有用点赞', '{"action":"helpful_count","threshold":100}', 3),
('IMAX狂热者', '/badges/imax_fan.png', '观看20场IMAX电影', '{"action":"imax_count","threshold":20}', 3),
('电影百科', '/badges/encyclopedia.png', '观看100部不同电影', '{"action":"unique_movies","threshold":100}', 4),
('传奇影迷', '/badges/legend.png', '累计观影500次', '{"action":"booking_count","threshold":500}', 4);

-- ============================================================================
-- 18. 帮助中心分类与文章
-- ============================================================================

INSERT INTO `mv_help_categories` (`name`, `slug`, `icon`, `sort_weight`) VALUES
('购票指南', 'ticket-guide', '/icons/ticket.png', 1),
('支付与退款', 'payment-refund', '/icons/payment.png', 2),
('会员与VIP', 'vip-help', '/icons/vip.png', 3),
('常见问题', 'faq', '/icons/faq.png', 4);

INSERT INTO `mv_help_articles` (`category_id`, `title`, `body_html`, `sort_weight`, `is_published`) VALUES
(
    (SELECT `id` FROM `mv_help_categories` WHERE `slug` = 'ticket-guide'),
    '如何在线购票',
    '<p>1. 选择您想要观看的电影</p><p>2. 选择影院、日期和场次</p><p>3. 选择座位</p><p>4. 确认订单并支付</p><p>5. 凭取票二维码在影院自助机取票</p>',
    1,
    1
),
(
    (SELECT `id` FROM `mv_help_categories` WHERE `slug` = 'payment-refund'),
    '退款政策说明',
    '<p>开场前1小时以上可全额退款</p><p>开场前30分钟至1小时退款80%</p><p>开场前30分钟内不支持退款</p><p>退款将在3-5个工作日内到账</p>',
    1,
    1
),
(
    (SELECT `id` FROM `mv_help_categories` WHERE `slug` = 'vip-help'),
    'VIP会员权益介绍',
    '<p>银幕会员：98折优惠 + 积分加速</p><p>金幕会员：95折 + 每月赠券</p><p>铂金会员：9折 + 专属客服</p><p>钻石会员：85折 + 首映礼邀请等尊享权益</p>',
    1,
    1
);

-- ============================================================================
-- 种子数据完成
-- ============================================================================
