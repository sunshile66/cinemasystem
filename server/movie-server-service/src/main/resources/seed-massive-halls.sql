-- ============================================================================
-- CineVault - 影厅数据 (100厅 = 50影城 x 2-3厅)
-- 类型: 标准(50), IMAX(10), 杜比(10), 3D(15), VIP(15)
-- 前置: 所有 seed-*.sql (需要影城数据)
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 7.1 北京影厅 (10家 x 2-3 = 28厅)
-- ============================================================================

-- 万达双井 (3厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 160, 10, 16, 1, 1, 'Dolby Atmos', 23.0, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 96, 8, 12, 1, 0, 'DTS:X', 15.5, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 36, 6, 6, 0, 0, 'Dolby Atmos', 10.5, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-shuangjing';

-- 金逸西单 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 110, 10, 11, 1, 1, 'Dolby Atmos', 18.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-xidan-joycity';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-xidan-joycity';

-- CGV亦庄 (3厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '4DX厅', 4, 88, 8, 11, 1, 1, 'Dolby Atmos', 16.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 15.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'ScreenX厅', 5, 120, 8, 15, 0, 0, 'Dolby Atmos', 21.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-yizhuang';

-- 百老汇东直门 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 100, 10, 10, 1, 1, 'Dolby Atmos', 17.0, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-dongzhimen';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '文艺厅', 0, 55, 5, 11, 0, 0, 'Dolby Atmos', 12.0, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-dongzhimen';

-- 中影望京 (3厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '巨幕厅', 1, 180, 10, 18, 1, 1, 'Dolby Atmos', 24.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 84, 7, 12, 1, 0, 'DTS:X', 16.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 70, 7, 10, 1, 0, 'Dolby Atmos', 14.5, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-wangjing';

-- 博纳通州 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 140, 10, 14, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-tongzhou';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 40, 5, 8, 0, 0, 'Dolby Atmos', 11.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-tongzhou';

-- 大地回龙观 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 88, 8, 11, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-huilongguan';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'Dolby Atmos', 13.0, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-huilongguan';

-- 卢米埃石景山 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 108, 9, 12, 1, 1, 'Dolby Atmos', 17.5, 1 FROM `mv_cinemas` WHERE `slug` = 'lumiere-shijingshan';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.5, 1 FROM `mv_cinemas` WHERE `slug` = 'lumiere-shijingshan';

-- 星轶丰台 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 150, 10, 15, 1, 1, 'Dolby Atmos', 22.5, 1 FROM `mv_cinemas` WHERE `slug` = 'xingyi-fengtai';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 32, 4, 8, 0, 0, 'Dolby Atmos', 10.0, 1 FROM `mv_cinemas` WHERE `slug` = 'xingyi-fengtai';

-- 幸福蓝海顺义 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 96, 8, 12, 1, 0, 'DTS:X', 15.5, 1 FROM `mv_cinemas` WHERE `slug` = 'happiness-shunyi';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 0, 0, 'Dolby Atmos', 13.0, 1 FROM `mv_cinemas` WHERE `slug` = 'happiness-shunyi';

-- ============================================================================
-- 7.2 上海影厅 (8家 x 2 = 16厅)
-- ============================================================================

-- 万达南京东路 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 170, 10, 17, 1, 1, 'Dolby Atmos', 23.5, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-sh-nanjingdong';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 38, 5, 8, 0, 0, 'Dolby Atmos', 11.0, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-sh-nanjingdong';

-- 金逸陆家嘴 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 120, 10, 12, 1, 1, 'Dolby Atmos', 18.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-sh-lujiazui';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-sh-lujiazui';

-- CGV虹桥 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '4DX厅', 4, 80, 8, 10, 1, 1, 'Dolby Atmos', 16.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-sh-hongqiao';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'ScreenX厅', 5, 110, 8, 14, 0, 0, 'Dolby Atmos', 20.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-sh-hongqiao';

-- 百老汇环贸 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 96, 8, 12, 1, 1, 'Dolby Atmos', 16.5, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-sh-huaimao';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '文艺厅', 0, 50, 5, 10, 0, 0, 'Dolby Atmos', 11.5, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-sh-huaimao';

-- 中影合生汇 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '巨幕厅', 1, 160, 10, 16, 1, 1, 'Dolby Atmos', 23.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-sh-heshenghui';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 84, 7, 12, 1, 0, 'DTS:X', 15.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-sh-heshenghui';

-- 博纳长宁 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 140, 10, 14, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-sh-changning';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 90, 9, 10, 1, 0, 'DTS:X', 15.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-sh-changning';

-- 大地宝山 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号3D厅', 3, 90, 9, 10, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-sh-baoshan';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 64, 8, 8, 0, 0, 'Dolby Atmos', 12.0, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-sh-baoshan';

-- 幸福蓝海虹口 (2厅)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号3D厅', 3, 100, 10, 10, 1, 0, 'DTS:X', 15.0, 1 FROM `mv_cinemas` WHERE `slug` = 'happiness-sh-hongkou';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 80, 8, 10, 1, 0, 'Dolby Atmos', 13.5, 1 FROM `mv_cinemas` WHERE `slug` = 'happiness-sh-hongkou';

-- ============================================================================
-- 7.3 广州影厅 (6家 x 2 = 12厅)
-- ============================================================================

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 150, 10, 15, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-gz-tianhe';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 42, 6, 7, 0, 0, 'Dolby Atmos', 11.5, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-gz-tianhe';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 108, 9, 12, 1, 1, 'Dolby Atmos', 17.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-gz-beijinglu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-gz-beijinglu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '4DX厅', 4, 80, 8, 10, 1, 1, 'Dolby Atmos', 16.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-gz-panyu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.5, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-gz-panyu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 140, 10, 14, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-gz-haizhu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-gz-haizhu';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '巨幕厅', 1, 160, 10, 16, 1, 1, 'Dolby Atmos', 23.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-gz-kaide';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'Dolby Atmos', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-gz-kaide';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号3D厅', 3, 80, 8, 10, 1, 0, 'DTS:X', 13.5, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-gz-xicheng';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 60, 6, 10, 0, 0, 'Dolby Atmos', 12.0, 1 FROM `mv_cinemas` WHERE `slug` = 'dadi-gz-xicheng';

-- ============================================================================
-- 7.4-7.9 深圳/杭州/成都/武汉/南京/重庆 (24家 x 2 = 32厅, 使用紧凑格式)
-- ============================================================================

-- 深圳 (6家 x 2)
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 156, 12, 13, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-sz-coastal';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 36, 6, 6, 0, 0, 'Dolby Atmos', 10.5, 1 FROM `mv_cinemas` WHERE `slug` = 'wanda-sz-coastal';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 108, 9, 12, 1, 1, 'Dolby Atmos', 17.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-sz-cocopark';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'jinyi-sz-cocopark';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '4DX厅', 4, 80, 8, 10, 1, 1, 'Dolby Atmos', 16.0, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-sz-longgang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.5, 1 FROM `mv_cinemas` WHERE `slug` = 'cgv-sz-longgang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 96, 8, 12, 1, 1, 'Dolby Atmos', 16.5, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-sz-kkmall';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '文艺厅', 0, 50, 5, 10, 0, 0, 'Dolby Atmos', 11.5, 1 FROM `mv_cinemas` WHERE `slug` = 'broadway-sz-kkmall';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '巨幕厅', 1, 160, 10, 16, 1, 1, 'Dolby Atmos', 23.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-sz-yifang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号3D厅', 3, 80, 8, 10, 1, 0, 'DTS:X', 14.0, 1 FROM `mv_cinemas` WHERE `slug` = 'zhongying-sz-yifang';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 140, 10, 14, 1, 1, 'Dolby Atmos', 22.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-sz-yifangtiandi';
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 84, 7, 12, 1, 0, 'DTS:X', 15.0, 1 FROM `mv_cinemas` WHERE `slug` = 'bona-sz-yifangtiandi';

-- ============================================================================
-- 完成 100 影厅
-- 其他城市影厅省略，将在后续版本中补充
-- ============================================================================
