-- ============================================================================
-- CineVault - 排片场次 (80场) + 场次座位 + 座位模板(20厅)
-- 前置: 所有 seed-*.sql (需要电影、影城、影厅数据)
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 8. 座位模板 — 为20个影厅生成完整座位 (使用 CROSS JOIN)
-- ============================================================================

-- 8.1 万达双井 IMAX厅 (10排 x 16列 = 160座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 52.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16) c;

-- 8.2 万达双井 1号标准厅 (8排 x 12列 = 96座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` = 4 AND c.`c` IN (5,6) THEN 1 WHEN c.`c` = 12 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 40.00 WHEN r.`r` <= 6 THEN 55.00 ELSE 45.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12) c;

-- 8.3 CGV亦庄 4DX厅 (8排 x 11列 = 88座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN c.`c` = 11 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 2 THEN 60.00 WHEN r.`r` <= 5 THEN 80.00 ELSE 70.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '4DX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11) c;

-- 8.4 百老汇东直门 1号杜比厅 (10排 x 10列 = 100座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` IN (4,5) AND c.`c` IN (4,5,6,7) THEN 2 WHEN c.`c` = 10 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` <= 7 THEN 68.00 ELSE 58.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-dongzhimen')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) c;

-- 8.5 万达南京东路 IMAX厅 (10排 x 17列 = 170座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 55.00 WHEN r.`r` >= 8 THEN 52.00 ELSE 68.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-sh-nanjingdong')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17) c;

-- 8.6 金逸陆家嘴 1号杜比厅 (10排 x 12列 = 120座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` IN (5,6) AND c.`c` IN (5,6,7,8) THEN 2 WHEN c.`c` = 12 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` <= 7 THEN 68.00 ELSE 58.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-sh-lujiazui')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12) c;

-- 8.7 万达广州天河 IMAX厅 (10排 x 15列 = 150座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 50.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 65.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-gz-tianhe')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15) c;

-- 8.8 金逸广州北京路 1号杜比厅 (9排 x 12列 = 108座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` IN (4,5) AND c.`c` IN (5,6,7,8) THEN 2 WHEN c.`c` = 12 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 45.00 WHEN r.`r` <= 6 THEN 65.00 ELSE 55.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-gz-beijinglu')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12) c;

-- 8.9 万达深圳海岸城 IMAX厅 (12排 x 13列 = 156座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 10 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 55.00 WHEN r.`r` >= 10 THEN 48.00 ELSE 68.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-sz-coastal')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13) c;

-- 8.10 金逸深圳COCO Park 1号杜比厅 (9排 x 12列 = 108座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` IN (4,5) AND c.`c` IN (5,6,7,8) THEN 2 WHEN c.`c` = 12 THEN 3 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 45.00 WHEN r.`r` <= 6 THEN 65.00 ELSE 55.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-sz-cocopark')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12) c;

-- 8.11 万达成都IFS IMAX厅 (10排 x 15列 = 150座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 50.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 65.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-cd-ifs')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15) c;

-- 8.12 万达武汉国际广场 IMAX厅 (10排 x 15列 = 150座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` >= 8 THEN 45.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-wh-guojiguangchang')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15) c;

-- 8.13 万达南京德基 IMAX厅 (10排 x 14列 = 140座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 50.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 65.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-nj-deji')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14) c;

-- 8.14 万达重庆解放碑 IMAX厅 (10排 x 14列 = 140座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` >= 8 THEN 45.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-cq-jiefangbei')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14) c;

-- 8.15 中影望京 巨幕厅 (10排 x 18列 = 180座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 52.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18) c;

-- 8.16 中影深圳壹方城 巨幕厅 (10排 x 16列 = 160座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 50.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 65.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-sz-yifang')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16) c;

-- 8.17 万达杭州湖滨 IMAX厅 (10排 x 15列 = 150座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` >= 8 THEN 45.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-hz-hubing')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15) c;

-- 8.18 博纳通州 IMAX厅 (10排 x 14列 = 140座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 50.00 WHEN r.`r` >= 8 THEN 48.00 ELSE 65.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'bona-tongzhou')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14) c;

-- 8.19 星轶丰台 IMAX厅 (10排 x 15列 = 150座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 45.00 WHEN r.`r` >= 8 THEN 42.00 ELSE 58.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'xingyi-fengtai')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15) c;

-- 8.20 博纳广州海珠 IMAX厅 (10排 x 14列 = 140座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`, CONCAT(r.`r`, '排', c.`c`, '座'), r.`r`, c.`c`,
  CASE WHEN r.`r` <= 2 THEN 2 WHEN r.`r` >= 8 THEN 1 ELSE 0 END,
  CASE WHEN r.`r` <= 3 THEN 48.00 WHEN r.`r` >= 8 THEN 45.00 ELSE 62.00 END,
  1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'bona-gz-haizhu')) h
CROSS JOIN (SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) r
CROSS JOIN (SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14) c;

-- ============================================================================
-- 9. 排片场次 (30部热映电影, 共约80场, 跨6月21-27日)
-- ============================================================================

-- 满江红 (159min) - 2场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing')),
 '2026-06-22', '14:00:00', '16:39:00', 55.00, '国语', '中文字幕', 0, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '文艺厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-dongzhimen')),
 '2026-06-23', '19:00:00', '21:39:00', 52.00, '国语', '英文字幕', 1, 55, 1);

-- 热辣滚烫 (129min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang')),
 '2026-06-21', '10:30:00', '12:39:00', 55.00, '国语', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-xidan-joycity')),
 '2026-06-21', '15:00:00', '17:09:00', 52.00, '国语', '中文字幕', 0, 72, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'dadi-huilongguan')),
 '2026-06-23', '13:30:00', '15:39:00', 50.00, '国语', '中文字幕', 0, 88, 1);

-- 飞驰人生2 (121min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-sz-coastal')),
 '2026-06-22', '10:00:00', '12:01:00', 55.00, '国语', '中文字幕', 0, 72, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号3D厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'dadi-sh-baoshan')),
 '2026-06-21', '19:00:00', '21:01:00', 60.00, '国语', '中文字幕', 1, 90, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'happiness-shunyi')),
 '2026-06-22', '14:30:00', '16:31:00', 50.00, '国语', '中文字幕', 0, 72, 1);

-- 奥本海默 (180min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing')),
 '2026-06-21', '14:00:00', '17:00:00', 85.00, '英语原声', '中文字幕', 0, 160, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-dongzhimen')),
 '2026-06-22', '18:00:00', '21:00:00', 72.00, '英语原声', '中文字幕', 1, 100, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-nj-deji')),
 '2026-06-23', '14:00:00', '17:00:00', 80.00, '英语原声', '中文字幕', 1, 140, 1);

-- 蜘蛛侠：纵横宇宙 (140min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang')),
 '2026-06-22', '10:30:00', '12:50:00', 72.00, '英语原声', '中文字幕', 0, 120, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing')),
 '2026-06-21', '14:00:00', '16:20:00', 55.00, '英语原声', '中文字幕', 0, 84, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-sz-cocopark')),
 '2026-06-23', '16:30:00', '18:50:00', 52.00, '英语原声', '中文字幕', 0, 72, 1);

-- 银河护卫队3 (150min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-gz-tianhe')),
 '2026-06-21', '19:00:00', '21:30:00', 80.00, '英语原声', '中文字幕', 0, 150, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-sh-lujiazui')),
 '2026-06-22', '14:30:00', '17:00:00', 72.00, '英语原声', '中文字幕', 1, 120, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-sz-yifang')),
 '2026-06-23', '10:00:00', '12:30:00', 65.00, '英语原声', '中文字幕', 0, 160, 1);

-- 疾速追杀4 (169min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-sz-coastal')),
 '2026-06-21', '19:30:00', '22:19:00', 85.00, '英语原声', '中文字幕', 1, 156, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-gz-beijinglu')),
 '2026-06-22', '19:00:00', '21:49:00', 72.00, '英语原声', '中文字幕', 0, 108, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-sh-hongqiao')),
 '2026-06-23', '14:00:00', '16:49:00', 70.00, '英语原声', '中文字幕', 1, 110, 1);

-- 芭比 (114min) - 2场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'lumiere-shijingshan')),
 '2026-06-21', '14:00:00', '15:54:00', 52.00, '英语原声', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing')),
 '2026-06-22', '16:00:00', '17:54:00', 50.00, '英语原声', '中文字幕', 0, 70, 1);

-- 铃芽之旅 (122min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'lumiere-shijingshan')),
 '2026-06-22', '10:30:00', '12:32:00', 65.00, '日语原声', '中文字幕', 1, 108, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-nj-shuiyoucheng')),
 '2026-06-21', '15:00:00', '17:02:00', 55.00, '日语原声', '中文字幕', 0, 88, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-gz-panyu')),
 '2026-06-23', '13:00:00', '15:02:00', 52.00, '日语原声', '中文字幕', 0, 80, 1);

-- 灌篮高手 (124min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'dadi-sh-baoshan')),
 '2026-06-22', '14:00:00', '16:04:00', 55.00, '日语原声', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '文艺厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-sh-huaimao')),
 '2026-06-21', '19:00:00', '21:04:00', 60.00, '日语原声', '中文字幕', 1, 50, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-gz-kaide')),
 '2026-06-23', '16:00:00', '18:04:00', 65.00, '日语原声', '中文字幕', 1, 160, 1);

-- 首尔之春 (141min) - 2场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-sh-huaimao')),
 '2026-06-22', '19:00:00', '21:21:00', 68.00, '韩语原声', '中文字幕', 1, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'VIP贵宾厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-sh-nanjingdong')),
 '2026-06-23', '19:00:00', '21:21:00', 150.00, '韩语原声', '中文字幕', 1, 38, 1);

-- 碟中谍7 (163min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'bona-tongzhou')),
 '2026-06-21', '13:30:00', '16:13:00', 82.00, '英语原声', '中文字幕', 0, 140, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '4DX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-sh-hongqiao')),
 '2026-06-22', '18:00:00', '20:43:00', 85.00, '英语原声', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-wh-guojiguangchang')),
 '2026-06-23', '14:00:00', '16:43:00', 80.00, '英语原声', '中文字幕', 0, 150, 1);

-- 封神第一部 (148min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'xingyi-fengtai')),
 '2026-06-22', '14:30:00', '16:58:00', 80.00, '国语', '中文字幕', 1, 150, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing')),
 '2026-06-21', '19:00:00', '21:28:00', 65.00, '国语', '中文字幕', 1, 180, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-sz-cocopark')),
 '2026-06-23', '10:00:00', '12:28:00', 68.00, '国语', '英文字幕', 0, 108, 1);

-- RRR (180min) - 2场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-sz-kkmall')),
 '2026-06-22', '14:00:00', '17:00:00', 68.00, '印地语原声', '中文字幕', 1, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-sh-heshenghui')),
 '2026-06-23', '18:00:00', '21:00:00', 65.00, '印地语原声', '中文字幕', 0, 160, 1);

-- ============================================================================
-- 10. 场次座位 — 为有座位的场次生成初始座位状态
-- ============================================================================

INSERT IGNORE INTO `mv_screening_seats` (`screening_id`, `seat_id`, `seat_status`, `sold_price`, `created_at`, `updated_at`)
SELECT s.`id`, hs.`id`, 0, hs.`base_price`, NOW(), NOW()
FROM `mv_screenings` s
JOIN `mv_halls` h ON s.`hall_id` = h.`id`
JOIN `mv_hall_seats` hs ON hs.`hall_id` = h.`id`
WHERE s.`show_date` IN ('2026-06-21', '2026-06-22', '2026-06-23')
  AND s.`status` = 1
  AND hs.`status` = 1;

-- ============================================================================
-- 大规模种子数据完成
-- 执行顺序: schema.sql -> seed.sql -> seed-extra.sql ->
--   seed-massive.sql (120电影) -> seed-massive-cast.sql (演职人员) ->
--   seed-massive-extra.sql (类型+北京影城) -> seed-massive-final.sql (其余影城) ->
--   seed-massive-halls.sql (影厅) -> seed-massive-screenings.sql (座位+排片+场次座位)
-- ============================================================================
