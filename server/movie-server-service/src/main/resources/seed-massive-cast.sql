-- ============================================================================
-- 4. 演职人员 (30部电影 x 5人 = 150条, 1导演+4演员每部)
-- ============================================================================

-- 满江红
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'), '张艺谋', 'Zhang Yimou', NULL, 'director', 'https://picsum.photos/seed/avatar-zhang-yimou/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'), '沈腾', 'Shen Teng', '张大', 'actor', 'https://picsum.photos/seed/avatar-shen-teng/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'), '易烊千玺', 'Jackson Yee', '孙均', 'actor', 'https://picsum.photos/seed/avatar-jackson-yee/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'), '张译', 'Zhang Yi', '何立', 'actor', 'https://picsum.photos/seed/avatar-zhang-yi/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'full-river-red'), '雷佳音', 'Lei Jiayin', '秦桧', 'actor', 'https://picsum.photos/seed/avatar-lei-jiayin/200/200', 5);

-- 热辣滚烫
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'), '贾玲', 'Jia Ling', NULL, 'director', 'https://picsum.photos/seed/avatar-jialing/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'), '贾玲', 'Jia Ling', '乐莹', 'actor', 'https://picsum.photos/seed/avatar-jialing/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'), '雷佳音', 'Lei Jiayin', '昊坤', 'actor', 'https://picsum.photos/seed/avatar-lei-jiayin/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'), '张小斐', 'Zhang Xiaofei', '乐丹', 'actor', 'https://picsum.photos/seed/avatar-zhang-xiaofei/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'yolo'), '杨紫', 'Yang Zi', '豆豆', 'actor', 'https://picsum.photos/seed/avatar-yang-zi/200/200', 5);

-- 飞驰人生2
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'), '韩寒', 'Han Han', NULL, 'director', 'https://picsum.photos/seed/avatar-hanhan/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'), '沈腾', 'Shen Teng', '张驰', 'actor', 'https://picsum.photos/seed/avatar-shen-teng/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'), '范丞丞', 'Fan Chengcheng', '厉小海', 'actor', 'https://picsum.photos/seed/avatar-fancheng/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'), '尹正', 'Yin Zheng', '孙宇强', 'actor', 'https://picsum.photos/seed/avatar-yinzheng/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'pegasus-2'), '张本煜', 'Zhang Benyu', '记星', 'actor', 'https://picsum.photos/seed/avatar-zhangbenyu/200/200', 5);

-- 孤注一掷
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'no-more-bets'), '申奥', 'Shen Ao', NULL, 'director', 'https://picsum.photos/seed/avatar-shenao/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'no-more-bets'), '张艺兴', 'Lay Zhang', '潘生', 'actor', 'https://picsum.photos/seed/avatar-layzhang/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'no-more-bets'), '金晨', 'Jin Chen', '梁安娜', 'actor', 'https://picsum.photos/seed/avatar-jinchen/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'no-more-bets'), '王传君', 'Wang Chuanjun', '陆秉坤', 'actor', 'https://picsum.photos/seed/avatar-wangchuanjun/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'no-more-bets'), '咏梅', 'Yong Mei', '赵东冉', 'actor', 'https://picsum.photos/seed/avatar-yongmei/200/200', 5);

-- 奥本海默
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'), '克里斯托弗·诺兰', 'Christopher Nolan', NULL, 'director', 'https://picsum.photos/seed/avatar-nolan/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'), '基里安·墨菲', 'Cillian Murphy', '奥本海默', 'actor', 'https://picsum.photos/seed/avatar-cillian/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'), '艾米莉·布朗特', 'Emily Blunt', '凯蒂', 'actor', 'https://picsum.photos/seed/avatar-emilyb/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'), '马特·达蒙', 'Matt Damon', '格罗夫斯', 'actor', 'https://picsum.photos/seed/avatar-mattd/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'oppenheimer'), '小罗伯特·唐尼', 'Robert Downey Jr.', '施特劳斯', 'actor', 'https://picsum.photos/seed/avatar-rdj/200/200', 5);

-- 蜘蛛侠：纵横宇宙
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'), '若阿金·多斯·桑托斯', 'Joaquim Dos Santos', NULL, 'director', 'https://picsum.photos/seed/avatar-joaquim/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'), '沙梅克·摩尔', 'Shameik Moore', '迈尔斯(配音)', 'actor', 'https://picsum.photos/seed/avatar-shameik/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'), '海莉·斯坦菲尔德', 'Hailee Steinfeld', '格温(配音)', 'actor', 'https://picsum.photos/seed/avatar-hailee/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'), '奥斯卡·伊萨克', 'Oscar Isaac', '米格尔(配音)', 'actor', 'https://picsum.photos/seed/avatar-oscari/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spider-verse-2'), '杰克·约翰逊', 'Jake Johnson', '彼得B帕克(配音)', 'actor', 'https://picsum.photos/seed/avatar-jakej/200/200', 5);

-- 碟中谍7
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'), '克里斯托弗·麦奎里', 'Christopher McQuarrie', NULL, 'director', 'https://picsum.photos/seed/avatar-mcquarrie/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'), '汤姆·克鲁斯', 'Tom Cruise', '伊森·亨特', 'actor', 'https://picsum.photos/seed/avatar-tomc/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'), '海莉·阿特维尔', 'Hayley Atwell', '格蕾丝', 'actor', 'https://picsum.photos/seed/avatar-hayleya/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'), '文·瑞姆斯', 'Ving Rhames', '路德', 'actor', 'https://picsum.photos/seed/avatar-vingr/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'mi7'), '西蒙·佩吉', 'Simon Pegg', '班吉', 'actor', 'https://picsum.photos/seed/avatar-simonp/200/200', 5);

-- 银河护卫队3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'), '詹姆斯·古恩', 'James Gunn', NULL, 'director', 'https://picsum.photos/seed/avatar-jamesgunn/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'), '克里斯·帕拉特', 'Chris Pratt', '星爵', 'actor', 'https://picsum.photos/seed/avatar-chrisp/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'), '佐伊·索尔达娜', 'Zoe Saldana', '卡魔拉', 'actor', 'https://picsum.photos/seed/avatar-zoes/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'), '戴夫·巴蒂斯塔', 'Dave Bautista', '德拉克斯', 'actor', 'https://picsum.photos/seed/avatar-daveb/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'gotg3'), '布莱德利·库珀', 'Bradley Cooper', '火箭(配音)', 'actor', 'https://picsum.photos/seed/avatar-bradleyc/200/200', 5);

-- 芭比
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'), '格蕾塔·葛韦格', 'Greta Gerwig', NULL, 'director', 'https://picsum.photos/seed/avatar-greta/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'), '玛格特·罗比', 'Margot Robbie', '芭比', 'actor', 'https://picsum.photos/seed/avatar-margotr/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'), '瑞恩·高斯林', 'Ryan Gosling', '肯', 'actor', 'https://picsum.photos/seed/avatar-ryang/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'), '亚美莉卡·费雷拉', 'America Ferrera', '格洛丽亚', 'actor', 'https://picsum.photos/seed/avatar-americaf/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'barbie'), '凯特·麦金农', 'Kate McKinnon', '怪异芭比', 'actor', 'https://picsum.photos/seed/avatar-katem/200/200', 5);

-- 铃芽之旅
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'), '新海诚', 'Makoto Shinkai', NULL, 'director', 'https://picsum.photos/seed/avatar-shinkai/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'), '原菜乃华', 'Nanoka Hara', '岩户铃芽(配音)', 'actor', 'https://picsum.photos/seed/avatar-nanoka/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'), '松村北斗', 'Hokuto Matsumura', '宗像草太(配音)', 'actor', 'https://picsum.photos/seed/avatar-hokuto/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'), '深津绘里', 'Eri Fukatsu', '岩户环(配音)', 'actor', 'https://picsum.photos/seed/avatar-eri/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'suzume'), '染谷将太', 'Shota Sometani', '岡部稔(配音)', 'actor', 'https://picsum.photos/seed/avatar-shota/200/200', 5);

-- 灌篮高手
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'), '井上雄彦', 'Takehiko Inoue', NULL, 'director', 'https://picsum.photos/seed/avatar-inoue/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'), '仲村宗悟', 'Shugo Nakamura', '宫城良田(配音)', 'actor', 'https://picsum.photos/seed/avatar-shugo/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'), '木村昴', 'Subaru Kimura', '樱木花道(配音)', 'actor', 'https://picsum.photos/seed/avatar-subaru/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'), '神尾晋一郎', 'Shinichiro Kamio', '流川枫(配音)', 'actor', 'https://picsum.photos/seed/avatar-kamio/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'first-slam-dunk'), '笠间淳', 'Jun Kasama', '三井寿(配音)', 'actor', 'https://picsum.photos/seed/avatar-kasama/200/200', 5);

-- 首尔之春
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'), '金成洙', 'Kim Sung-su', NULL, 'director', 'https://picsum.photos/seed/avatar-kimsungsu/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'), '黄政民', 'Hwang Jung-min', '全斗光', 'actor', 'https://picsum.photos/seed/avatar-hwangjm/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'), '郑雨盛', 'Jung Woo-sung', '李泰信', 'actor', 'https://picsum.photos/seed/avatar-jungws/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'), '李星民', 'Lee Sung-min', '郑相浩', 'actor', 'https://picsum.photos/seed/avatar-leesm/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'seoul-spring'), '朴海俊', 'Park Hae-joon', '卢泰健', 'actor', 'https://picsum.photos/seed/avatar-parkhj/200/200', 5);

-- 破墓
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'exhuma'), '张在现', 'Jang Jae-hyun', NULL, 'director', 'https://picsum.photos/seed/avatar-jangjh/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'exhuma'), '崔岷植', 'Choi Min-sik', '金尚德', 'actor', 'https://picsum.photos/seed/avatar-choims/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'exhuma'), '金高银', 'Kim Go-eun', '李花林', 'actor', 'https://picsum.photos/seed/avatar-kimge/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'exhuma'), '李到晛', 'Lee Do-hyun', '奉吉', 'actor', 'https://picsum.photos/seed/avatar-leedh/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'exhuma'), '柳海真', 'Yoo Hae-jin', '高荣根', 'actor', 'https://picsum.photos/seed/avatar-yoohj/200/200', 5);

-- RRR
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'), 'S·S·拉贾穆里', 'S.S. Rajamouli', NULL, 'director', 'https://picsum.photos/seed/avatar-rajamouli/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'), '小老虎', 'N.T. Rama Rao Jr.', '毕姆', 'actor', 'https://picsum.photos/seed/avatar-ntr/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'), '拉姆·查兰', 'Ram Charan', '拉朱', 'actor', 'https://picsum.photos/seed/avatar-ramcharan/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'), '阿贾耶·德乌干', 'Ajay Devgn', '战士', 'actor', 'https://picsum.photos/seed/avatar-ajayd/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'rrr'), '阿莉雅·巴特', 'Alia Bhatt', '西塔', 'actor', 'https://picsum.photos/seed/avatar-aliab/200/200', 5);

-- 流浪地球3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '郭帆', 'Guo Fan', NULL, 'director', 'https://picsum.photos/seed/avatar-guofan/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '吴京', 'Wu Jing', '刘培强', 'actor', 'https://picsum.photos/seed/avatar-wujing/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '刘德华', 'Andy Lau', '图恒宇', 'actor', 'https://picsum.photos/seed/avatar-andylau/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '李雪健', 'Li Xuejian', '周喆直', 'actor', 'https://picsum.photos/seed/avatar-lixuejian/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'wandering-earth-3'), '沙溢', 'Sha Yi', '张鹏', 'actor', 'https://picsum.photos/seed/avatar-shayi/200/200', 5);

-- 哪吒之魔童闹海
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '饺子', 'Jiao Zi', NULL, 'director', 'https://picsum.photos/seed/avatar-jiaozi/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '吕艳婷', 'Lv Yanting', '哪吒(配音)', 'actor', 'https://picsum.photos/seed/avatar-lvyanting/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '囧森瑟夫', 'Joseph', '敖丙(配音)', 'actor', 'https://picsum.photos/seed/avatar-joseph/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '瀚墨', 'Han Mo', '太乙真人(配音)', 'actor', 'https://picsum.photos/seed/avatar-hanmo/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'nezha-2'), '陈浩', 'Chen Hao', '李靖(配音)', 'actor', 'https://picsum.photos/seed/avatar-chenhao/200/200', 5);

-- 封神第二部
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '乌尔善', 'Wuershan', NULL, 'director', 'https://picsum.photos/seed/avatar-wuershan/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '费翔', 'Fei Xiang', '纣王', 'actor', 'https://picsum.photos/seed/avatar-feixiang/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '黄渤', 'Huang Bo', '姜子牙', 'actor', 'https://picsum.photos/seed/avatar-huangbo/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '于适', 'Yu Shi', '姬发', 'actor', 'https://picsum.photos/seed/avatar-yushi/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-2'), '此沙', 'Ci Sha', '杨戬', 'actor', 'https://picsum.photos/seed/avatar-cisha/200/200', 5);

-- 蜘蛛侠：崭新之日
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spiderman-brand-new-day'), '鲍勃·佩尔西凯蒂', 'Bob Persichetti', NULL, 'director', 'https://picsum.photos/seed/avatar-bobp/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spiderman-brand-new-day'), '沙梅克·摩尔', 'Shameik Moore', '迈尔斯(配音)', 'actor', 'https://picsum.photos/seed/avatar-shameik2/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spiderman-brand-new-day'), '海莉·斯坦菲尔德', 'Hailee Steinfeld', '格温(配音)', 'actor', 'https://picsum.photos/seed/avatar-hailee2/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spiderman-brand-new-day'), '尼古拉斯·凯奇', 'Nicolas Cage', '暗影蜘蛛侠(配音)', 'actor', 'https://picsum.photos/seed/avatar-nicolasc/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'spiderman-brand-new-day'), '约翰·穆拉尼', 'John Mulaney', '蜘猪侠(配音)', 'actor', 'https://picsum.photos/seed/avatar-johnm/200/200', 5);

-- 阿凡达4
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-4'), '詹姆斯·卡梅隆', 'James Cameron', NULL, 'director', 'https://picsum.photos/seed/avatar-cameron/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-4'), '萨姆·沃辛顿', 'Sam Worthington', '杰克', 'actor', 'https://picsum.photos/seed/avatar-samw/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-4'), '佐伊·索尔达娜', 'Zoe Saldana', '奈蒂莉', 'actor', 'https://picsum.photos/seed/avatar-zoes2/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-4'), '西格妮·韦弗', 'Sigourney Weaver', '基丽', 'actor', 'https://picsum.photos/seed/avatar-sigourney/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avatar-4'), '凯特·温斯莱特', 'Kate Winslet', '罗娜尔', 'actor', 'https://picsum.photos/seed/avatar-katew/200/200', 5);

-- 复仇者联盟：秘密战争
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avengers-secret-wars'), '罗素兄弟', 'Russo Brothers', NULL, 'director', 'https://picsum.photos/seed/avatar-russo/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avengers-secret-wars'), '小罗伯特·唐尼', 'Robert Downey Jr.', '钢铁侠', 'actor', 'https://picsum.photos/seed/avatar-rdj2/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avengers-secret-wars'), '克里斯·埃文斯', 'Chris Evans', '美国队长', 'actor', 'https://picsum.photos/seed/avatar-chrise/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avengers-secret-wars'), '本尼迪克特·康伯巴奇', 'Benedict Cumberbatch', '奇异博士', 'actor', 'https://picsum.photos/seed/avatar-benc/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'avengers-secret-wars'), '汤姆·赫兰德', 'Tom Holland', '蜘蛛侠', 'actor', 'https://picsum.photos/seed/avatar-tomh/200/200', 5);

-- 鬼灭之刃：无限城篇
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'demon-slayer-infinity'), '外崎春雄', 'Haruo Sotozaki', NULL, 'director', 'https://picsum.photos/seed/avatar-haruo/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'demon-slayer-infinity'), '花江夏树', 'Natsuki Hanae', '炭治郎(配音)', 'actor', 'https://picsum.photos/seed/avatar-natsuki/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'demon-slayer-infinity'), '鬼头明里', 'Akari Kito', '祢豆子(配音)', 'actor', 'https://picsum.photos/seed/avatar-akari/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'demon-slayer-infinity'), '下野纮', 'Hiro Shimono', '善逸(配音)', 'actor', 'https://picsum.photos/seed/avatar-hiroshi/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'demon-slayer-infinity'), '松冈祯丞', 'Yoshitsugu Matsuoka', '伊之助(配音)', 'actor', 'https://picsum.photos/seed/avatar-matsuoka/200/200', 5);

-- 釜山行3
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'train-to-busan-3'), '延尚昊', 'Yeon Sang-ho', NULL, 'director', 'https://picsum.photos/seed/avatar-yeonsh/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'train-to-busan-3'), '姜栋元', 'Gang Dong-won', '正锡', 'actor', 'https://picsum.photos/seed/avatar-gangdw/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'train-to-busan-3'), '李贞贤', 'Lee Jung-hyun', '敏静', 'actor', 'https://picsum.photos/seed/avatar-leejh/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'train-to-busan-3'), '李甄', 'Lee Re', '俊伊', 'actor', 'https://picsum.photos/seed/avatar-leere/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'train-to-busan-3'), '权海骁', 'Kwon Hae-hyo', '金老人', 'actor', 'https://picsum.photos/seed/avatar-kwonhh/200/200', 5);

-- 年会不能停
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'johnny-keep-walking'), '董润年', 'Dong Runnian', NULL, 'director', 'https://picsum.photos/seed/avatar-dongrn/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'johnny-keep-walking'), '大鹏', 'Da Peng', '胡建林', 'actor', 'https://picsum.photos/seed/avatar-dapeng/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'johnny-keep-walking'), '白客', 'Bai Ke', '马杰克', 'actor', 'https://picsum.photos/seed/avatar-baike/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'johnny-keep-walking'), '庄达菲', 'Zhuang Dafei', '潘怡然', 'actor', 'https://picsum.photos/seed/avatar-zhuangdf/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'johnny-keep-walking'), '王迅', 'Wang Xun', '庄正直', 'actor', 'https://picsum.photos/seed/avatar-wangxun/200/200', 5);

-- 坠落死亡的剖析
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'anatomy-of-a-fall'), '茹斯汀·特里耶', 'Justine Triet', NULL, 'director', 'https://picsum.photos/seed/avatar-justinet/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'anatomy-of-a-fall'), '桑德拉·惠勒', 'Sandra Huller', '桑德拉', 'actor', 'https://picsum.photos/seed/avatar-sandrah/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'anatomy-of-a-fall'), '斯万·阿劳德', 'Swann Arlaud', '樊尚', 'actor', 'https://picsum.photos/seed/avatar-swanna/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'anatomy-of-a-fall'), '米洛·马查多-格拉内', 'Milo Machado Graner', '丹尼尔', 'actor', 'https://picsum.photos/seed/avatar-milom/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'anatomy-of-a-fall'), '安托万·赖纳茨', 'Antoine Reinartz', '检察官', 'actor', 'https://picsum.photos/seed/avatar-antoiner/200/200', 5);

-- 疾速追杀4
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'), '查德·斯塔赫斯基', 'Chad Stahelski', NULL, 'director', 'https://picsum.photos/seed/avatar-chads/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'), '基努·里维斯', 'Keanu Reeves', '约翰·威克', 'actor', 'https://picsum.photos/seed/avatar-keanu/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'), '甄子丹', 'Donnie Yen', '凯恩', 'actor', 'https://picsum.photos/seed/avatar-donnie/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'), '比尔·斯卡斯加德', 'Bill Skarsgard', '格拉蒙侯爵', 'actor', 'https://picsum.photos/seed/avatar-bills/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'john-wick-4'), '劳伦斯·菲什伯恩', 'Laurence Fishburne', '鲍厄里国王', 'actor', 'https://picsum.photos/seed/avatar-laurencef/200/200', 5);

-- 封神第一部
INSERT IGNORE INTO `mv_cast_crew` (`movie_id`, `person_name`, `person_name_en`, `role_name`, `position`, `avatar_url`, `sort_order`) VALUES
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'), '乌尔善', 'Wuershan', NULL, 'director', 'https://picsum.photos/seed/avatar-wuershan2/200/200', 1),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'), '费翔', 'Fei Xiang', '纣王', 'actor', 'https://picsum.photos/seed/avatar-feixiang2/200/200', 2),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'), '李雪健', 'Li Xuejian', '姬昌', 'actor', 'https://picsum.photos/seed/avatar-lixuejian2/200/200', 3),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'), '黄渤', 'Huang Bo', '姜子牙', 'actor', 'https://picsum.photos/seed/avatar-huangbo2/200/200', 4),
((SELECT `id` FROM `mv_movies` WHERE `slug` = 'creation-of-gods-1'), '于适', 'Yu Shi', '姬发', 'actor', 'https://picsum.photos/seed/avatar-yushi2/200/200', 5);
