-- ============================================================================
-- CineVault 电影票务平台 — 扩展种子数据
-- 数据库: cinevault
-- 生成日期: 2026-06-21
-- 说明: 本文件追加额外数据，不重复已存在的记录（使用 INSERT IGNORE）
-- 前置: 先执行 schema.sql, 再执行 sql/seed.sql, 最后执行本文件
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 1. 补充影院品牌
-- ============================================================================

INSERT IGNORE INTO `mv_cinema_brands` (`name`, `slug`, `description`, `founded_year`) VALUES
('中影国际影城', 'zhongying-cinema', '中国电影集团旗下连锁影院品牌，覆盖全国主要城市，以巨幕厅和高品质放映著称', 1984),
('CGV影城', 'cgv-cinema', '韩国CJ集团旗下多厅影院品牌，以4DX和ScreenX技术为特色', 1996),
('百老汇影城', 'broadway-cinema', '香港百老汇院线旗下品牌，主打精品文艺影院定位', 1950);

-- ============================================================================
-- 2. 新增电影 (20部: 10部热映 + 10部即将上映)
-- ============================================================================

-- 2.1 热映中 (release_date <= 2026-06-21)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `budget_usd`, `box_office_usd`, `imdb_id`, `douban_id`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES

-- 1. 阿凡达3
('阿凡达3：火与烬', 'Avatar: Fire and Ash', 'avatar-3',
 'https://picsum.photos/seed/avatar3/400/600',
 '杰克·萨利与奈蒂莉组建了家庭，但新的威胁再度降临潘多拉。他们必须联合礁人族和灰烬族，共同对抗来自地球的新一轮入侵。在这场跨越陆地、海洋与火山的史诗之战中，潘多拉的命运悬于一线。',
 180, '2026-05-15', '美国', 'PG-13', 350000000, 2100000000, 'tt1757678', '35688991', 8.8, 1500000, 3200000, 2),

-- 2. 封神第二部
('封神第二部：战火西岐', 'Creation of the Gods II: Battle of Xiqi', 'creation-of-gods-2',
 'https://picsum.photos/seed/fengshen2/400/600',
 '殷商大军压境，西岐城危在旦夕。姜子牙辅佐姬发，集结各方能人异士。杨戬、哪吒、雷震子等英雄悉数登场，一场决定天下命运的大战即将展开。天地变色，封神榜的秘密也逐渐浮出水面。',
 145, '2026-04-20', '中国', 'PG-13', 120000000, 980000000, 'tt32839612', '36889120', 8.5, 950000, 2100000, 2),

-- 3. 哪吒之魔童闹海
('哪吒之魔童闹海', 'Nezha: The Devil King of the Sea', 'nezha-2',
 'https://picsum.photos/seed/nezha2/400/600',
 '天劫之后，哪吒与敖丙虽保住魂魄，但肉身面临消散危机。太乙真人欲用七色宝莲为二人重塑肉身，然而四海龙王却为此事找上门来。哪吒再次面临命运的考验，这一次他要用自己的力量改写结局。',
 120, '2026-06-01', '中国', 'PG', 80000000, 750000000, 'tt32839410', '36889501', 8.7, 1100000, 2800000, 2),

-- 4. 流浪地球3
('流浪地球3', 'The Wandering Earth III', 'wandering-earth-3',
 'https://picsum.photos/seed/wandering_earth3/400/600',
 '地球穿越奥尔特星云，接近新的恒星系。但旅程的最后阶段危机四伏：太阳系边缘的未知天体和来自内部的派系纷争同时爆发。人类必须做出终极抉择——是继续流浪，还是在新的家园停泊？',
 150, '2026-05-01', '中国', 'PG-13', 150000000, 1200000000, 'tt32839022', '36888001', 8.6, 1200000, 2400000, 2),

-- 5. 疯狂的麦克斯：狂暴女神
('疯狂的麦克斯：狂暴女神', 'Furiosa: A Mad Max Saga', 'furiosa',
 'https://picsum.photos/seed/furiosa/400/600',
 '文明崩塌后的废土世界，年轻的弗瑞奥萨被从"众母绿地"掳走，落入军阀狄门特斯之手。在穿越废土的征程中，她逐渐成长为一名冷酷而坚韧的战士，书写着属于自己的复仇传奇。',
 148, '2026-05-25', '澳大利亚', 'R', 168000000, 520000000, 'tt12037194', '36689001', 8.2, 680000, 1500000, 2),

-- 6. 沙丘2
('沙丘2', 'Dune: Part Two', 'dune-2',
 'https://picsum.photos/seed/dune2/400/600',
 '保罗·厄崔迪与契尼和弗雷曼人联手，踏上向摧毁他家庭的阴谋者复仇的战争之路。面对一生挚爱与已知宇宙命运之间的抉择，他决心阻止只有他能预见的可怕未来。史诗传奇继续上演。',
 166, '2026-03-15', '美国', 'PG-13', 190000000, 850000000, 'tt15239678', '35889001', 8.9, 1600000, 2200000, 2),

-- 7. 哥斯拉大战金刚2
('哥斯拉大战金刚2：帝国崛起', 'Godzilla x Kong: The New Empire', 'godzilla-vs-kong-2',
 'https://picsum.photos/seed/godzilla_kong2/400/600',
 '金刚在地心世界发现了一个隐藏的古老帝国，而哥斯拉则在地表游荡。当一个前所未有的巨大威胁从地心崛起，两大泰坦巨兽必须再次联手，共同对抗这个来自远古时代的恐怖存在。',
 115, '2026-04-10', '美国', 'PG-13', 135000000, 580000000, 'tt14539740', '36389001', 7.8, 520000, 1800000, 2),

-- 8. 功夫熊猫5
('功夫熊猫5', 'Kung Fu Panda 5', 'kung-fu-panda-5',
 'https://picsum.photos/seed/kfp5/400/600',
 '阿宝再次面对新的挑战——一位从灵界归来的远古反派威胁着和平谷。他必须集结新的伙伴，同时探寻功夫的真正源头。在这趟旅程中，阿宝将领悟到比功夫本身更重要的东西。',
 100, '2026-06-10', '美国', 'PG', 90000000, 450000000, 'tt32839101', '36890001', 8.0, 420000, 1900000, 2),

-- 9. 毒液3
('毒液3：最后之舞', 'Venom: The Last Dance', 'venom-3',
 'https://picsum.photos/seed/venom3/400/600',
 '埃迪·布洛克与毒液的共生关系面临终极考验。外星共生体猎手降临地球，与此同时一个神秘军方组织也在追捕他们。在逃亡与战斗中，埃迪和毒液必须做出艰难的选择，这场共生之舞将迎来终章。',
 110, '2026-05-20', '美国', 'PG-13', 120000000, 650000000, 'tt16366836', '36589001', 7.5, 480000, 1600000, 2),

-- 10. 死侍3
('死侍与金刚狼', 'Deadpool & Wolverine', 'deadpool-3',
 'https://picsum.photos/seed/deadpool3/400/600',
 '当时间管理局找上门来，死侍的世界面临毁灭性危机。为了拯救他所珍视的一切，他必须说服一个心灰意冷的金刚狼重新穿上战衣。两人组成的这支看似不可能的英雄组合，将踏上穿越多元宇宙的疯狂旅程。',
 128, '2026-06-05', '美国', 'R', 200000000, 1100000000, 'tt6263850', '36889555', 8.4, 1300000, 3500000, 2);

-- 2.2 即将上映 (release_date > 2026-06-21)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES

-- 11. 蜘蛛侠：崭新之日
('蜘蛛侠：崭新之日', 'Spider-Man: Brand New Day', 'spiderman-brand-new-day',
 'https://picsum.photos/seed/spiderman_bnd/400/600',
 '蜘蛛侠的身份被公之于众后，彼得·帕克的生活彻底改变。当新的反派崛起于纽约街头，他必须在失去一切后重新定义英雄的含义。崭新的一天，意味着全新的开始，也是前所未有的挑战。',
 140, '2026-07-29', '美国', 'PG-13', 0, 0, 2800000, 2),

-- 12. 奥德赛
('奥德赛', 'The Odyssey', 'the-odyssey',
 'https://picsum.photos/seed/odyssey/400/600',
 '改编自荷马史诗。特洛伊战争结束后，奥德修斯踏上归乡之路。然而海神的诅咒让他漂泊十年，经历独眼巨人、女妖塞壬、海怪等重重考验。一部关于勇气、智慧与回家的宏大史诗。',
 160, '2026-08-15', '英国', 'PG-13', 0, 0, 1500000, 2),

-- 13. 小黄人与大怪兽
('小黄人与大怪兽', 'Minions vs Monsters', 'minions-vs-monsters',
 'https://picsum.photos/seed/minions_monsters/400/600',
 '小黄人们偶然打开了一扇通往怪兽世界的大门。当各种经典怪兽涌入现实世界，这群可爱又笨拙的黄色小家伙必须想办法把怪兽们送回自己的世界——当然是以他们特有的混乱方式。',
 95, '2026-07-10', '美国', 'PG', 0, 0, 2200000, 2),

-- 14. 后室
('后室', 'The Backrooms', 'the-backrooms',
 'https://picsum.photos/seed/backrooms/400/600',
 '一群年轻人意外穿越到一个无限延伸的黄色办公空间——"后室"。这里没有出口，只有无尽的单调走廊和潜藏于阴影中的未知实体。他们必须找到离开的方法，否则将永远困在这个恐怖的非现实维度之中。',
 105, '2026-06-26', '美国', 'R', 0, 0, 850000, 2),

-- 15. 四渡
('四渡', 'Crossing Four Times', 'sidou',
 'https://picsum.photos/seed/sidou/400/600',
 '取材于中国工农红军长征中"四渡赤水"的经典战役。在极端恶劣的环境下，红军以卓越的军事智慧和顽强的意志，四次渡过赤水河，成功摆脱数十万敌军的围追堵截。一部震撼人心的战争史诗。',
 135, '2026-06-26', '中国', 'PG-13', 0, 0, 1200000, 2),

-- 16. 超级少女
('超级少女：明日之女', 'Supergirl: Woman of Tomorrow', 'supergirl',
 'https://picsum.photos/seed/supergirl/400/600',
 '卡拉·佐-艾尔，超人的堂姐，来到地球寻找属于自己的位置。当一位外星女孩请求她帮助为被杀害的父亲复仇时，超级少女踏上了一段横跨银河的旅程。在这趟旅途中，她将发现自己真正的使命。',
 138, '2026-07-05', '美国', 'PG-13', 0, 0, 2000000, 2),

-- 17. 不想失去你
('不想失去你', 'I Do Not Want to Lose You', 'dont-want-to-lose-you',
 'https://picsum.photos/seed/dont_lose_you/400/600',
 '一段跨越十年的爱情故事。男主与女主从大学相识、相恋到步入社会，经历了异地、误解与成长。当命运再次将他们推向分离的边缘，他们必须面对内心最真实的感受。一部温暖而感人的都市爱情片。',
 118, '2026-07-20', '中国', 'PG', 0, 0, 1800000, 2),

-- 18. 特立独行
('特立独行', 'Maverick', 'te-li-du-xing',
 'https://picsum.photos/seed/maverick/400/600',
 '一个不被主流社会接纳的天才黑客，偶然发现了一个足以改变世界格局的阴谋。在追踪真相的过程中，他结识了一群同样格格不入的伙伴，组成了一支"特立独行"的团队。他们用自己独特的方式，向世界证明不同也是一种力量。',
 125, '2026-08-01', '中国', 'PG-13', 0, 0, 950000, 2),

-- 19. 年会不能停2
('年会不能停2', 'The Annual Party Cannot Stop 2', 'nian-hui-bu-neng-ting-2',
 'https://picsum.photos/seed/nianhui2/400/600',
 '一年一度的公司年会再度来袭，这次规模更大、状况更乱。胡建林和他的同事们不仅要筹备一场史无前例的公司年会，还要应对老板的奇葩要求、同事的明争暗斗，以及各种令人啼笑皆非的意外状况。',
 110, '2026-07-15', '中国', 'PG', 0, 0, 1600000, 2),

-- 20. 风中的冷箭
('风中的冷箭', 'Cold Arrow in the Wind', 'cold-arrow',
 'https://picsum.photos/seed/cold_arrow/400/600',
 '民国时期，一位归国侦探卷入了一桩扑朔迷离的连环命案。每一起案件都似乎指向一个尘封多年的秘密。在追寻真相的过程中，他发现身边的每个人都可能是凶手，而真相比想象中更加令人不寒而栗。',
 122, '2026-06-23', '中国', 'PG-13', 0, 0, 780000, 2);

-- ============================================================================
-- 3. 新增电影-类型关联
-- ============================================================================

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'avatar-3' AND g.`slug` IN ('sci-fi', 'action', 'fantasy');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'creation-of-gods-2' AND g.`slug` IN ('fantasy', 'action', 'wuxia');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'nezha-2' AND g.`slug` IN ('animation', 'fantasy', 'action');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'wandering-earth-3' AND g.`slug` IN ('sci-fi', 'action', 'drama');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'furiosa' AND g.`slug` IN ('action', 'sci-fi');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'dune-2' AND g.`slug` IN ('sci-fi', 'action', 'drama');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'godzilla-vs-kong-2' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'kung-fu-panda-5' AND g.`slug` IN ('animation', 'comedy', 'action');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'venom-3' AND g.`slug` IN ('action', 'sci-fi', 'thriller');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'deadpool-3' AND g.`slug` IN ('action', 'comedy', 'sci-fi');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'spiderman-brand-new-day' AND g.`slug` IN ('action', 'sci-fi', 'animation');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'the-odyssey' AND g.`slug` IN ('fantasy', 'action', 'drama');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'minions-vs-monsters' AND g.`slug` IN ('animation', 'comedy', 'fantasy');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'the-backrooms' AND g.`slug` IN ('horror', 'thriller', 'sci-fi');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'sidou' AND g.`slug` IN ('war', 'drama', 'action');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'supergirl' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'dont-want-to-lose-you' AND g.`slug` IN ('drama', 'romance');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'te-li-du-xing' AND g.`slug` IN ('action', 'drama', 'thriller');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'nian-hui-bu-neng-ting-2' AND g.`slug` IN ('comedy', 'drama');

INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'cold-arrow' AND g.`slug` IN ('thriller', 'drama', 'suspense');

-- ============================================================================
-- 4. 新增演职人员
-- ============================================================================

-- 阿凡达3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'), '詹姆斯·卡梅隆', 'James Cameron', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'), '萨姆·沃辛顿', 'Sam Worthington', '杰克·萨利', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'), '佐伊·索尔达娜', 'Zoe Saldana', '奈蒂莉', 'actor', 3);

-- 封神第二部
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '乌尔善', 'Wuershan', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '费翔', 'Fei Xiang', '纣王', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '黄渤', 'Huang Bo', '姜子牙', 'actor', 3);

-- 哪吒之魔童闹海
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '饺子', 'Jiao Zi', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '吕艳婷', 'Lv Yanting', '哪吒(配音)', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '囧森瑟夫', 'Joseph', '敖丙(配音)', 'actor', 3);

-- 流浪地球3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '郭帆', 'Guo Fan', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '吴京', 'Wu Jing', '刘培强', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '刘德华', 'Andy Lau', '图恒宇', 'actor', 3);

-- 疯狂的麦克斯：狂暴女神
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'), '乔治·米勒', 'George Miller', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'), '安雅·泰勒-乔伊', 'Anya Taylor-Joy', '弗瑞奥萨', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'), '克里斯·海姆斯沃斯', 'Chris Hemsworth', '狄门特斯', 'actor', 3);

-- 沙丘2
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'), '丹尼斯·维伦纽瓦', 'Denis Villeneuve', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'), '提莫西·查拉梅', 'Timothee Chalamet', '保罗·厄崔迪', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'), '赞达亚', 'Zendaya', '契尼', 'actor', 3);

-- 哥斯拉大战金刚2
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'), '亚当·温加德', 'Adam Wingard', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'), '丽贝卡·豪尔', 'Rebecca Hall', '艾琳·安德鲁斯', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'), '丹·史蒂文斯', 'Dan Stevens', '崔普', 'actor', 3);

-- 功夫熊猫5
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'), '迈克·米切尔', 'Mike Mitchell', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'), '杰克·布莱克', 'Jack Black', '阿宝(配音)', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'), '安吉丽娜·朱莉', 'Angelina Jolie', '悍娇虎(配音)', 'actor', 3);

-- 毒液3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'), '凯莉·马塞尔', 'Kelly Marcel', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'), '汤姆·哈迪', 'Tom Hardy', '埃迪·布洛克', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'), '朱诺·坦普尔', 'Juno Temple', '克洛伊', 'actor', 3);

-- 死侍3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'), '肖恩·利维', 'Shawn Levy', NULL, 'director', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'), '瑞安·雷诺兹', 'Ryan Reynolds', '死侍', 'actor', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'), '休·杰克曼', 'Hugh Jackman', '金刚狼', 'actor', 3);

-- ============================================================================
-- 5. 新增影城 (5家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES

-- 万达影城(朝阳大悦城店)
('wanda_cyd',
 '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
 '万达影城(朝阳大悦城店)',
 'wanda-chaoyang-joycity',
 'https://picsum.photos/seed/cinema_wanda_cy/400/600',
 '北京市朝阳区朝阳北路101号朝阳大悦城8层',
 '010-85556666',
 116.5230000,
 39.9242000,
 110105,
 '09:30:00',
 '23:00:00',
 '["IMAX","杜比全景声","4K","3D","VIP厅","停车","无障碍","RealD"]',
 1,
 1),

-- CGV影城(颐堤港店)
('cgv_ytg',
 '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
 'CGV影城(颐堤港店)',
 'cgv-indigo',
 'https://picsum.photos/seed/cinema_cgv_indigo/400/600',
 '北京市朝阳区酒仙桥路18号颐堤港3层',
 '010-84788888',
 116.4890000,
 39.9630000,
 110105,
 '10:00:00',
 '23:00:00',
 '["4DX","ScreenX","杜比全景声","3D","停车","无障碍"]',
 1,
 1),

-- 百老汇影城(东方新天地店)
('broadway_dfxtd',
 '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
 '百老汇影城(东方新天地店)',
 'broadway-oriental-plaza',
 'https://picsum.photos/seed/cinema_broadway_op/400/600',
 '北京市东城区东长安街1号东方新天地BB65',
 '010-65226666',
 116.4160000,
 39.9140000,
 110101,
 '10:00:00',
 '22:30:00',
 '["杜比全景声","4K","3D","VIP厅","文艺厅","停车","无障碍"]',
 1,
 1),

-- 金逸影城(上海人民广场店)
('jinyi_rmgc',
 '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
 '金逸影城(上海人民广场店)',
 'jinyi-shanghai-peoples-square',
 'https://picsum.photos/seed/cinema_jinyi_sh/400/600',
 '上海市黄浦区西藏中路180号3-5层',
 '021-63728888',
 121.4795000,
 31.2330000,
 310101,
 '09:30:00',
 '23:30:00',
 '["IMAX","杜比全景声","4K","3D","VIP厅","停车","无障碍"]',
 1,
 1),

-- 中影国际影城(深圳海岸城店)
('zhongying_hac',
 '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe',
 '中影国际影城(深圳海岸城店)',
 'zhongying-shenzhen-coastal',
 'https://picsum.photos/seed/cinema_zhongying_sz/400/600',
 '深圳市南山区文心五路33号海岸城购物中心3层',
 '0755-86338888',
 113.9450000,
 22.5180000,
 440305,
 '09:30:00',
 '23:00:00',
 '["巨幕","杜比全景声","4K","3D","停车","无障碍"]',
 1,
 1);

-- ============================================================================
-- 6. 影城品牌关联
-- ============================================================================

INSERT IGNORE INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`)
SELECT c.`id`, b.`id` FROM `mv_cinemas` c JOIN `mv_cinema_brands` b
WHERE c.`slug` = 'wanda-chaoyang-joycity' AND b.`slug` = 'wanda-cinema';

INSERT IGNORE INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`)
SELECT c.`id`, b.`id` FROM `mv_cinemas` c JOIN `mv_cinema_brands` b
WHERE c.`slug` = 'cgv-indigo' AND b.`slug` = 'cgv-cinema';

INSERT IGNORE INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`)
SELECT c.`id`, b.`id` FROM `mv_cinemas` c JOIN `mv_cinema_brands` b
WHERE c.`slug` = 'broadway-oriental-plaza' AND b.`slug` = 'broadway-cinema';

INSERT IGNORE INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`)
SELECT c.`id`, b.`id` FROM `mv_cinemas` c JOIN `mv_cinema_brands` b
WHERE c.`slug` = 'jinyi-shanghai-peoples-square' AND b.`slug` = 'jinyi-cinema';

INSERT IGNORE INTO `mv_cinema_brand_maps` (`cinema_id`, `brand_id`)
SELECT c.`id`, b.`id` FROM `mv_cinemas` c JOIN `mv_cinema_brands` b
WHERE c.`slug` = 'zhongying-shenzhen-coastal' AND b.`slug` = 'zhongying-cinema';

-- ============================================================================
-- 7. 影厅数据 (每家新影城2-3个厅)
-- ============================================================================

-- 7.1 万达影城(朝阳大悦城店) — 3个厅
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 192, 12, 16, 1, 1, 'Dolby Atmos', 24.0, 1
FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 112, 8, 14, 1, 0, 'DTS:X', 16.5, 1
FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'VIP贵宾厅', 6, 40, 5, 8, 1, 0, 'Dolby Atmos', 12.5, 1
FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity';

-- 7.2 CGV影城(颐堤港店) — 3个厅
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '4DX厅', 4, 80, 8, 10, 1, 1, 'Dolby Atmos', 16.0, 1
FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 96, 8, 12, 1, 0, 'DTS:X', 15.0, 1
FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'ScreenX厅', 5, 112, 8, 14, 0, 0, 'Dolby Atmos', 20.0, 1
FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo';

-- 7.3 百老汇影城(东方新天地店) — 2个厅
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号杜比厅', 2, 120, 10, 12, 1, 1, 'Dolby Atmos', 18.0, 1
FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 60, 6, 10, 1, 0, 'DTS:X', 14.0, 1
FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza';

-- 7.4 金逸影城(上海人民广场店) — 3个厅
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, 'IMAX厅', 1, 140, 10, 14, 1, 1, 'Dolby Atmos', 22.0, 1
FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 96, 8, 12, 1, 0, 'DTS:X', 15.5, 1
FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '贵宾厅', 6, 40, 5, 8, 0, 0, 'Dolby Atmos', 11.0, 1
FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square';

-- 7.5 中影国际影城(深圳海岸城店) — 3个厅
INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '巨幕厅', 1, 160, 10, 16, 1, 1, 'Dolby Atmos', 23.0, 1
FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '1号标准厅', 0, 80, 8, 10, 1, 0, 'DTS:X', 14.5, 1
FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal';

INSERT IGNORE INTO `mv_halls` (`cinema_id`, `name`, `hall_type`, `total_seats`, `row_count`, `col_count`, `supports_3d`, `supports_hfr`, `audio_system`, `screen_width_m`, `status`)
SELECT `id`, '2号标准厅', 0, 72, 6, 12, 1, 0, 'Dolby Atmos', 14.0, 1
FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal';

-- ============================================================================
-- 8. 座位模板数据 (为所有新影厅生成)
-- ============================================================================

-- 8.1 万达朝阳大悦城 IMAX厅 (12排 x 16列 = 192座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (4, 5) AND c.`c` IN (7, 8, 9, 10) THEN 2   -- VIP
        WHEN r.`r` IN (6, 7) AND c.`c` IN (7, 8) THEN 1           -- 双人座
        WHEN c.`c` = 16 THEN 3                                      -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 55.00
        WHEN r.`r` <= 8 THEN 75.00
        ELSE 65.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
    UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16
) c;

-- 8.2 万达朝阳大悦城 1号标准厅 (8排 x 14列 = 112座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` = 4 AND c.`c` IN (6, 7) THEN 1   -- 双人座
        WHEN c.`c` = 14 THEN 3                        -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 42.00
        WHEN r.`r` <= 6 THEN 58.00
        ELSE 48.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
    UNION ALL SELECT 14
) c;

-- 8.3 万达朝阳大悦城 VIP贵宾厅 (5排 x 8列 = 40座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (3, 4) AND c.`c` IN (3, 4, 5, 6) THEN 4  -- 躺椅
        WHEN c.`c` IN (1, 2) AND r.`r` = 5 THEN 1               -- 双人
        ELSE 2                                                    -- VIP座
    END,
    150.00,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'VIP贵宾厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8
) c;

-- 8.4 CGV颐堤港 4DX厅 (8排 x 10列 = 80座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN c.`c` = 10 THEN 3   -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 2 THEN 60.00
        WHEN r.`r` <= 5 THEN 80.00
        ELSE 70.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '4DX厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) c;

-- 8.5 CGV颐堤港 1号标准厅 (8排 x 12列 = 96座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` = 4 AND c.`c` IN (5, 6) THEN 1   -- 双人座
        WHEN c.`c` = 12 THEN 3                        -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 40.00
        WHEN r.`r` <= 6 THEN 55.00
        ELSE 45.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12
) c;

-- 8.6 CGV颐堤港 ScreenX厅 (8排 x 14列 = 112座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (4, 5) AND c.`c` IN (6, 7, 8, 9) THEN 2  -- VIP
        WHEN c.`c` = 14 THEN 3                                    -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 50.00
        WHEN r.`r` <= 6 THEN 70.00
        ELSE 60.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
    UNION ALL SELECT 14
) c;

-- 8.7 百老汇东方新天地 1号杜比厅 (10排 x 12列 = 120座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (5, 6) AND c.`c` IN (5, 6, 7, 8) THEN 2  -- VIP
        WHEN c.`c` = 12 THEN 3                                    -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 48.00
        WHEN r.`r` <= 7 THEN 68.00
        ELSE 58.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')) h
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

-- 8.8 百老汇东方新天地 2号标准厅 (6排 x 10列 = 60座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN c.`c` = 10 THEN 3  -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 2 THEN 38.00
        WHEN r.`r` <= 4 THEN 52.00
        ELSE 42.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) c;

-- 8.9 金逸上海人民广场 IMAX厅 (10排 x 14列 = 140座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (3, 4) AND c.`c` IN (6, 7) THEN 1           -- 双人座
        WHEN r.`r` IN (6, 7) AND c.`c` IN (6, 7, 8, 9) THEN 2    -- VIP
        WHEN c.`c` = 14 THEN 3                                      -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 55.00
        WHEN r.`r` <= 7 THEN 75.00
        ELSE 65.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
    UNION ALL SELECT 14
) c;

-- 8.10 金逸上海人民广场 1号标准厅 (8排 x 12列 = 96座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` = 4 AND c.`c` IN (5, 6) THEN 1   -- 双人座
        WHEN c.`c` = 12 THEN 3                        -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 42.00
        WHEN r.`r` <= 6 THEN 58.00
        ELSE 48.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12
) c;

-- 8.11 金逸上海人民广场 贵宾厅 (5排 x 8列 = 40座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (2, 3) AND c.`c` IN (3, 4, 5, 6) THEN 4  -- 躺椅
        WHEN c.`c` IN (1, 2) AND r.`r` = 5 THEN 1               -- 双人
        ELSE 2                                                    -- VIP
    END,
    140.00,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '贵宾厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8
) c;

-- 8.12 中影深圳海岸城 巨幕厅 (10排 x 16列 = 160座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` IN (4, 5) AND c.`c` IN (7, 8, 9, 10) THEN 2  -- VIP
        WHEN r.`r` IN (6, 7) AND c.`c` IN (7, 8) THEN 1          -- 双人座
        WHEN c.`c` = 16 THEN 3                                     -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 50.00
        WHEN r.`r` <= 7 THEN 70.00
        ELSE 60.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
    UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16
) c;

-- 8.13 中影深圳海岸城 1号标准厅 (8排 x 10列 = 80座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN c.`c` = 10 THEN 3  -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 3 THEN 38.00
        WHEN r.`r` <= 6 THEN 52.00
        ELSE 42.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) c;

-- 8.14 中影深圳海岸城 2号标准厅 (6排 x 12列 = 72座)
INSERT IGNORE INTO `mv_hall_seats` (`hall_id`, `seat_label`, `row_index`, `col_index`, `seat_kind`, `base_price`, `status`)
SELECT h.`id`,
    CONCAT(r.`r`, '排', c.`c`, '座'),
    r.`r`, c.`c`,
    CASE
        WHEN r.`r` = 3 AND c.`c` IN (5, 6) THEN 1   -- 双人座
        WHEN c.`c` = 12 THEN 3                        -- 无障碍
        ELSE 0
    END,
    CASE
        WHEN r.`r` <= 2 THEN 35.00
        WHEN r.`r` <= 4 THEN 50.00
        ELSE 40.00
    END,
    1
FROM (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅'
      AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')) h
CROSS JOIN (
    SELECT 1 AS `r` UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
) r
CROSS JOIN (
    SELECT 1 AS `c` UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
    UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12
) c;

-- ============================================================================
-- 9. 排片场次 (热映电影，每个至少3场，分布在今天和明天)
-- ============================================================================

-- 9.1 阿凡达3 (180min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-21', '10:00:00', '13:00:00', 85.00, '英语原声', '中文字幕', 0, 192, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-21', '14:00:00', '17:00:00', 85.00, '英语原声', '中文字幕', 1, 192, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')),
 '2026-06-22', '13:00:00', '16:00:00', 70.00, '英语原声', '中文字幕', 1, 160, 1);

-- 9.2 封神第二部 (145min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-21', '15:00:00', '17:25:00', 58.00, '国语', '中文字幕', 0, 112, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-22', '16:00:00', '18:25:00', 68.00, '国语', '中文字幕', 0, 120, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')),
 '2026-06-21', '19:30:00', '21:55:00', 75.00, '国语', '英文字幕', 1, 140, 1);

-- 9.3 哪吒之魔童闹海 (120min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-21', '10:30:00', '12:30:00', 55.00, '国语', '中文字幕', 0, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-22', '13:00:00', '15:00:00', 58.00, '国语', '中文字幕', 0, 112, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-22', '14:30:00', '16:30:00', 52.00, '国语', '中文字幕', 0, 60, 1);

-- 9.4 流浪地球3 (150min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')),
 '2026-06-21', '14:30:00', '17:00:00', 75.00, '国语', '中文字幕', 1, 140, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')),
 '2026-06-22', '16:00:00', '18:30:00', 70.00, '国语', '中文字幕', 0, 160, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-21', '19:00:00', '21:30:00', 70.00, '国语', '英文字幕', 1, 112, 1);

-- 9.5 疯狂的麦克斯：狂暴女神 (148min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-21', '19:00:00', '21:28:00', 68.00, '英语原声', '中文字幕', 1, 120, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '4DX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-22', '18:30:00', '20:58:00', 80.00, '英语原声', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'furiosa'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-21', '13:30:00', '15:58:00', 85.00, '英语原声', '中文字幕', 1, 192, 1);

-- 9.6 沙丘2 (166min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '巨幕厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')),
 '2026-06-21', '18:00:00', '20:46:00', 70.00, '英语原声', '中文字幕', 0, 160, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')),
 '2026-06-22', '10:00:00', '12:46:00', 58.00, '英语原声', '中文字幕', 0, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'dune-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号杜比厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-22', '10:00:00', '12:46:00', 68.00, '英语原声', '中文字幕', 0, 120, 1);

-- 9.7 哥斯拉大战金刚2 (115min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '4DX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-21', '14:00:00', '15:55:00', 80.00, '英语原声', '中文字幕', 0, 80, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-22', '10:30:00', '12:25:00', 58.00, '英语原声', '中文字幕', 0, 112, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'godzilla-vs-kong-2'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')),
 '2026-06-21', '15:00:00', '16:55:00', 52.00, '英语原声', '中文字幕', 0, 80, 1);

-- 9.8 功夫熊猫5 (100min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity')),
 '2026-06-21', '10:00:00', '11:40:00', 58.00, '英语原声', '中文字幕', 0, 112, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-22', '13:30:00', '15:10:00', 55.00, '国语配音', '中文字幕', 0, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'kung-fu-panda-5'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal')),
 '2026-06-21', '16:30:00', '18:10:00', 50.00, '国语配音', '中文字幕', 0, 72, 1);

-- 9.9 毒液3 (110min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '1号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')),
 '2026-06-21', '19:00:00', '20:50:00', 58.00, '英语原声', '中文字幕', 0, 96, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-22', '19:30:00', '21:20:00', 52.00, '英语原声', '中文字幕', 0, 60, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'venom-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-21', '15:00:00', '16:50:00', 70.00, '英语原声', '中文字幕', 1, 112, 1);

-- 9.10 死侍3 (128min) - 3场
INSERT IGNORE INTO `mv_screenings` (`movie_id`, `hall_id`, `show_date`, `start_time`, `end_time`, `base_ticket_price`, `language_version`, `subtitle_type`, `is_presale`, `available_seats`, `status`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = '2号标准厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'broadway-oriental-plaza')),
 '2026-06-21', '16:00:00', '18:08:00', 52.00, '英语原声', '中文字幕', 0, 60, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'ScreenX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo')),
 '2026-06-22', '19:00:00', '21:08:00', 70.00, '英语原声', '中文字幕', 1, 112, 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'deadpool-3'),
 (SELECT `id` FROM `mv_halls` WHERE `name` = 'IMAX厅' AND `cinema_id` = (SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square')),
 '2026-06-22', '14:00:00', '16:08:00', 75.00, '英语原声', '中文字幕', 1, 140, 1);

-- ============================================================================
-- 10. 场次座位状态 (为所有6月21日和22日的排片生成初始座位状态)
-- ============================================================================

INSERT IGNORE INTO `mv_screening_seats` (`screening_id`, `seat_id`, `seat_status`)
SELECT scr.`id`, hs.`id`, 0
FROM `mv_screenings` scr
JOIN `mv_halls` h ON scr.`hall_id` = h.`id`
JOIN `mv_hall_seats` hs ON hs.`hall_id` = h.`id`
WHERE scr.`show_date` IN ('2026-06-21', '2026-06-22')
  AND scr.`status` = 1
  AND hs.`status` = 1;

-- ============================================================================
-- 11. 补充卖品商品 (为新影城添加)
-- ============================================================================

-- 万达朝阳大悦城 卖品
INSERT IGNORE INTO `mv_concession_products` (`cinema_id`, `category_id`, `product_name`, `image_url`, `unit_price`, `stock`, `is_on_sale`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
 '大份焦糖爆米花', '/products/large_caramel_popcorn/400/600', 30.00, 400, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
 '大可乐', '/products/large_cola/400/600', 15.00, 600, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'wanda-chaoyang-joycity'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'combos'),
 'IMAX观影套餐（1大爆+2可乐）', '/products/imax_combo/400/600', 55.00, 150, 1);

-- CGV颐堤港 卖品
INSERT IGNORE INTO `mv_concession_products` (`cinema_id`, `category_id`, `product_name`, `image_url`, `unit_price`, `stock`, `is_on_sale`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
 '大份爆米花', '/products/large_popcorn/400/600', 28.00, 300, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
 '大可乐', '/products/large_cola/400/600', 15.00, 500, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'cgv-indigo'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'snacks'),
 '韩国蜂蜜黄油薯片', '/products/honey_chips/400/600', 18.00, 200, 1);

-- 金逸上海人民广场 卖品
INSERT IGNORE INTO `mv_concession_products` (`cinema_id`, `category_id`, `product_name`, `image_url`, `unit_price`, `stock`, `is_on_sale`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
 '大份爆米花', '/products/large_popcorn/400/600', 28.00, 400, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
 '现磨拿铁咖啡', '/products/latte/400/600', 22.00, 300, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'jinyi-shanghai-peoples-square'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'combos'),
 '双人套餐（2中爆+2可乐+1薯片）', '/products/couple_combo_sh/400/600', 59.00, 120, 1);

-- 中影深圳海岸城 卖品
INSERT IGNORE INTO `mv_concession_products` (`cinema_id`, `category_id`, `product_name`, `image_url`, `unit_price`, `stock`, `is_on_sale`) VALUES
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'popcorn'),
 '中份爆米花', '/products/medium_popcorn/400/600', 22.00, 350, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'beverages'),
 '大可乐', '/products/large_cola/400/600', 15.00, 450, 1),
((SELECT `id` FROM `mv_cinemas` WHERE `slug` = 'zhongying-shenzhen-coastal'),
 (SELECT `id` FROM `mv_concessions` WHERE `slug` = 'snacks'),
 '脆脆薯条', '/products/fries/400/600', 16.00, 200, 1);

-- ============================================================================
-- 12. 补充优惠券模板
-- ============================================================================

INSERT IGNORE INTO `mv_coupon_templates` (`name`, `coupon_kind`, `discount_value`, `min_order_amount`, `max_discount_cap`, `total_quantity`, `claimed_quantity`, `per_user_limit`, `valid_days`, `applicable_scope`, `scope_filters`, `campaign_start`, `campaign_end`, `status`) VALUES
('暑期档满100减15', 1, 15.00, 100.00, NULL, 20000, 0, 2, 45, 0, NULL, '2026-06-15', '2026-08-31', 2),
('VIP厅85折券', 2, 0.85, 0.00, 30.00, 5000, 0, 1, 30, 3, '{"hall_types":[6]}', NOW(), DATE_ADD(NOW(), INTERVAL 60 DAY), 2),
('周末观影9折券', 2, 0.90, 0.00, 15.00, 10000, 0, 2, 30, 0, NULL, NOW(), DATE_ADD(NOW(), INTERVAL 90 DAY), 2);

-- ============================================================================
-- 扩展种子数据完成
-- ============================================================================
