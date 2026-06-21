-- ============================================================================
-- CineVault 电影票务平台 — 大规模种子数据
-- 生成日期: 2026-06-21
-- 说明: 所有 INSERT 使用 INSERT IGNORE 避免冲突
-- 总数据量: 120电影 + 50影城 + 100影厅 + 座位 + 80场次
-- 前置: 需先执行 schema.sql 和 seed.sql
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 1. 热映电影 (60部: 30国产 + 15好莱坞 + 5日本 + 5韩国 + 3印度 + 2欧洲)
-- ============================================================================

-- 1.1 国产热映 (30部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('满江红', 'Full River Red', 'full-river-red', 'https://picsum.photos/seed/full-river-red/400/600', '南宋绍兴年间，岳飞死后四年，秦桧率兵与金国会谈。一桩离奇命案引发了一系列权力与阴谋的较量。小兵张大与亲兵营副统领孙均被迫卷入其中，在有限的时间内寻找真相。', 159, '2024-01-22', '中国', 'PG-13', 8.3, 1870000, 1450000, 2),
('热辣滚烫', 'YOLO', 'yolo', 'https://picsum.photos/seed/yolo/400/600', '善良的乐莹毕业后工作多年，一直过着颓废的生活。在结识拳击教练昊坤后，她的人生开始改变。当生活即将迎来转机时，更大的考验却接踵而至。', 129, '2024-02-10', '中国', 'PG-13', 7.9, 1650000, 1480000, 2),
('飞驰人生2', 'Pegasus 2', 'pegasus-2', 'https://picsum.photos/seed/pegasus-2/400/600', '昔日冠军车手张驰沦为落魄驾校教练，生活一贫如洗。一个濒临停产的汽车品牌向他抛出橄榄枝，邀请他组建车队参加最后一届巴音布鲁克拉力赛。面对年轻一代的挑战，他决心再次证明自己。', 121, '2024-02-10', '中国', 'PG', 7.8, 1520000, 1270000, 2),
('第二十条', 'Article 20', 'article-20', 'https://picsum.photos/seed/article-20/400/600', '挂职检察官韩明办理一起故意伤害案时，发现案件背后涉及正当防卫的争议。在情与法的交织中，他必须为当事人争取公平正义。影片探讨了法律的温度与人性的复杂。', 141, '2024-02-10', '中国', 'PG-13', 8.1, 1780000, 1620000, 2),
('熊出没·逆转时空', 'Boonie Bears: Time Twist', 'boonie-bears-time-twist', 'https://picsum.photos/seed/boonie-bears-time-twist/400/600', '光头强和熊大熊二意外卷入了一场时空穿越的冒险。他们在不同的时代间穿梭，见证了地球的变迁和生命的奇迹。', 108, '2024-02-10', '中国', 'G', 7.5, 980000, 720000, 2),
('八角笼中', 'Octagonal', 'octagonal', 'https://picsum.photos/seed/octagonal/400/600', '向腾辉倾注心血想把当地孤儿培养成格斗冠军。然而随着表演视频被曝光，一夜之间他被推上舆论的风口浪尖。面对网络的恶意与社会的质疑，他选择了沉默和坚持。', 117, '2024-07-06', '中国', 'PG-13', 7.6, 1320000, 1050000, 2),
('孤注一掷', 'No More Bets', 'no-more-bets', 'https://picsum.photos/seed/no-more-bets/400/600', '程序员潘生和模特梁安娜被高薪诱惑到海外工作，却被迫卷入网络诈骗的深渊。在绝望中他们试图逃生，揭露了诈骗工厂的黑暗内幕。', 130, '2024-08-05', '中国', 'PG-13', 7.7, 1780000, 1650000, 2),
('学爸', 'Papa', 'papa', 'https://picsum.photos/seed/papa/400/600', '雷大力为了让儿子雷小米进入重点小学，使出了浑身解数。从学区房到兴趣班，从关系网到金钱攻势，父子俩经历了一场啼笑皆非又发人深省的求学之旅。', 118, '2024-08-18', '中国', 'PG', 7.2, 720000, 580000, 2),
('志愿军：雄兵出击', 'The Volunteers: To the War', 'volunteers-to-war', 'https://picsum.photos/seed/volunteers-to-war/400/600', '1949年建国初期，新中国面临严峻的国际形势。为了保家卫国，志愿军战士们远赴朝鲜战场，以血肉之躯铸就了钢铁长城。', 140, '2024-09-28', '中国', 'PG-13', 8.0, 1150000, 980000, 2),
('坚如磐石', 'Under the Light', 'under-the-light', 'https://picsum.photos/seed/under-the-light/400/600', '副市长郑刚与富商黎志田之间的权钱交易逐渐浮出水面。年轻警察苏见明在调查一桩爆炸案时，发现了一个更大的犯罪网络。', 127, '2024-09-28', '中国', 'PG-13', 7.4, 1050000, 920000, 2),
('莫斯科行动', 'Moscow Mission', 'moscow-mission', 'https://picsum.photos/seed/moscow-mission/400/600', '1993年，中国警方派遣特别行动小组前往莫斯科，追捕在K3次国际列车上抢劫的悍匪。一场惊心动魄的跨国追捕就此展开。', 128, '2024-09-29', '中国', 'PG-13', 7.3, 920000, 750000, 2),
('热烈', 'One and Only', 'one-and-only', 'https://picsum.photos/seed/one-and-only/400/600', '心怀街舞梦想的少年陈烁，遇到了伯乐丁雷。在经历重重困难与挑战后，他们一起向着全国街舞大赛的冠军发起了冲击。', 124, '2024-07-28', '中国', 'PG', 8.0, 1250000, 1120000, 2),
('前任4：英年早婚', 'The Ex-File 4: Marriage Plan', 'ex-file-4', 'https://picsum.photos/seed/ex-file-4/400/600', '孟云和余飞这对欢喜冤家在经历了各种分分合合后，终于开始认真考虑婚姻大事。但当婚姻真正来临之时，他们却发现生活远比想象中复杂。', 117, '2024-09-28', '中国', 'PG-13', 7.0, 880000, 650000, 2),
('拯救嫌疑人', 'Who''s the Suspect', 'whos-the-suspect', 'https://picsum.photos/seed/whos-the-suspect/400/600', '华人金牌女律师陈智琪在女儿被绑架后，被迫为一名被控谋杀的嫌疑人辩护。在寻找真相的过程中，她发现案件背后隐藏着更大的阴谋。', 119, '2024-11-01', '中国', 'PG-13', 7.1, 750000, 580000, 2),
('无价之宝', 'Be My Family', 'be-my-family', 'https://picsum.photos/seed/be-my-family/400/600', '经营五金店的石振邦在追债过程中，被迫照顾欠债人的女儿芊芊。原本素不相识的两人，在相处中渐渐建立了超越血缘的亲情。', 112, '2024-11-10', '中国', 'PG', 7.2, 680000, 520000, 2),
('好像也没那么热血沸腾', 'Lose to Win', 'lose-to-win', 'https://picsum.photos/seed/lose-to-win/400/600', '篮球教练魏国铮因违规被罚到一所特殊教育学校支教。面对一群心智障碍的孩子们，他重新发现了篮球和生活的真正意义。', 107, '2024-09-28', '中国', 'PG', 7.0, 580000, 420000, 2),
('瞒天过海', 'The Invisible Guest', 'invisible-guest-cn', 'https://picsum.photos/seed/invisible-guest-cn/400/600', '密室杀人案中唯一的嫌疑人被锁定，但真相远非表面那么简单。一场谎言与真相的博弈，在审讯室中层层展开。', 106, '2024-12-08', '中国', 'PG-13', 7.3, 680000, 520000, 2),
('涉过愤怒的海', 'Across the Furious Sea', 'across-furious-sea', 'https://picsum.photos/seed/across-furious-sea/400/600', '渔民老金的女儿在日本留学时被杀害，凶手是她的男友。老金踏上了一条癫狂的复仇之路，穿越愤怒的海峡寻找真相。', 144, '2024-11-25', '中国', 'R', 7.8, 980000, 850000, 2),
('长安三万里', 'Chang An', 'chang-an', 'https://picsum.photos/seed/chang-an/400/600', '安史之乱后数年，大唐节度使高适交战不力，孤军被困。在大雪纷飞的夜晚，他向监军太监回忆起自己与李白相伴一生的往事。', 168, '2024-07-08', '中国', 'PG', 8.2, 1450000, 1280000, 2),
('三大队', 'Endless Journey', 'endless-journey', 'https://picsum.photos/seed/endless-journey/400/600', '刑侦大队队长程兵带领三大队办理一起恶性案件时，意外导致嫌犯死亡而入狱。出狱后，他以普通人的身份继续追凶十二年。', 132, '2024-12-15', '中国', 'PG-13', 8.0, 1250000, 1150000, 2),
('一闪一闪亮星星', 'Shining for One Thing', 'shining-for-one-thing', 'https://picsum.photos/seed/shining-for-one-thing/400/600', '张万森计划在高考后向暗恋对象林北星告白，演唱会门票成为他最后的希望。然而一场突如其来的演唱会事故改变了一切。', 107, '2024-12-30', '中国', 'PG', 7.5, 950000, 820000, 2),
('年会不能停', 'Johnny Keep Walking!', 'johnny-keep-walking', 'https://picsum.photos/seed/johnny-keep-walking/400/600', '钳工胡建林阴差阳错被调入集团总部，从工厂到大厂的落差让他处处碰壁。当经济危机来袭，他和同事们展开了一场啼笑皆非的职场保卫战。', 115, '2024-12-29', '中国', 'PG', 8.3, 1850000, 1720000, 2),
('封神第一部', 'Creation of the Gods I', 'creation-of-gods-1', 'https://picsum.photos/seed/creation-of-gods-1/400/600', '殷商末年，纣王暴虐无道。姬昌、姜子牙等英雄集结各路势力，准备讨伐纣王。一场改变天命的封神之战拉开序幕。', 148, '2025-01-19', '中国', 'PG-13', 8.3, 2100000, 1850000, 2),
('深海', 'Deep Sea', 'deep-sea', 'https://picsum.photos/seed/deep-sea/400/600', '少女参宿在深海世界意外遇见了一位神秘少年。两人一起经历了瑰丽而危险的冒险。一部视觉震撼的中国风奇幻动画。', 112, '2025-01-22', '中国', 'PG', 7.8, 1150000, 980000, 2),
('保你平安', 'Post Truth', 'post-truth', 'https://picsum.photos/seed/post-truth/400/600', '墓地销售员魏平安得知客户韩露被人造谣抹黑后，踏上了辟谣之旅。在帮助客户洗刷冤屈的过程中，他也找到了生活的勇气。', 112, '2025-03-14', '中国', 'PG-13', 7.6, 920000, 750000, 2),
('长空之王', 'Born to Fly', 'born-to-fly', 'https://picsum.photos/seed/born-to-fly/400/600', '雷宇等优秀飞行员经过严苛选拔，成为新一代试飞员。在队长的带领下，他们挑战极限，参与最新型战斗机的试飞任务。', 127, '2025-04-28', '中国', 'PG-13', 7.4, 1050000, 950000, 2),
('消失的她', 'Lost in the Stars', 'lost-in-the-stars', 'https://picsum.photos/seed/lost-in-the-stars/400/600', '何非的妻子李木子在海外旅行时离奇失踪。当他报案后，一名陌生女子突然出现，声称自己就是他的妻子。真相扑朔迷离。', 122, '2025-06-22', '中国', 'PG-13', 7.5, 1520000, 1380000, 2),
('万里归途', 'Home Coming', 'home-coming', 'https://picsum.photos/seed/home-coming/400/600', '北非努米亚爆发战乱，前驻地外交官宗大伟和新人成朗奉命协助撤侨。在任务即将完成时，得知还有一批同胞被困。', 138, '2025-09-30', '中国', 'PG-13', 8.0, 1350000, 1220000, 2),
('人生路不熟', 'Godspeed', 'godspeed', 'https://picsum.photos/seed/godspeed/400/600', '卡车司机周东海非常不看好女儿男朋友万一帆。为讨未来岳父欢心，万一帆踏上了一段充满意外的卡车旅程。', 116, '2025-04-28', '中国', 'PG', 7.1, 850000, 680000, 2),
('无名', 'Hidden Blade', 'hidden-blade', 'https://picsum.photos/seed/hidden-blade/400/600', '1937年至1945年的上海，一群无名地下工作者在暗处周旋。他们隐去姓名，在黑暗中为光明而战。', 128, '2025-01-22', '中国', 'PG-13', 7.2, 820000, 720000, 2);

-- 1.2 好莱坞热映 (15部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('阿凡达3：火与烬', 'Avatar: Fire and Ash', 'avatar-fire-and-ash', 'https://picsum.photos/seed/avatar-fire-and-ash/400/600', '杰克与奈蒂莉组建了家庭，但新的威胁再度降临潘多拉。他们必须联合礁人族和灰烬族，共同对抗来自地球的新一轮入侵。', 180, '2025-12-18', '美国', 'PG-13', 8.8, 2350000, 2180000, 2),
('奥本海默', 'Oppenheimer', 'oppenheimer', 'https://picsum.photos/seed/oppenheimer/400/600', '聚焦"原子弹之父"罗伯特·奥本海默的故事。在曼哈顿计划中，他领导团队研制出原子弹，但随之而来的道德困境让他深陷挣扎。', 180, '2024-07-21', '美国', 'R', 8.9, 2450000, 2280000, 2),
('蜘蛛侠：纵横宇宙', 'Spider-Man: Across the Spider-Verse', 'spider-verse-2', 'https://picsum.photos/seed/spider-verse-2/400/600', '迈尔斯踏上了一段跨越多元宇宙的全新冒险旅程。他与蜘蛛格温重逢，并与蜘蛛侠联盟一起对抗一个强大的新威胁。', 140, '2024-06-02', '美国', 'PG', 8.7, 1750000, 1620000, 2),
('碟中谍7：致命清算(上)', 'Mission Impossible: Dead Reckoning Part One', 'mi7', 'https://picsum.photos/seed/mi7/400/600', '伊森·亨特接到他职业生涯中最危险的任务——在一种威胁全人类的致命武器落入错误的人手中之前将其找到。', 163, '2024-07-14', '美国', 'PG-13', 8.1, 1520000, 1450000, 2),
('芭比', 'Barbie', 'barbie', 'https://picsum.photos/seed/barbie/400/600', '生活在完美的芭比乐园中的芭比，突然开始思考关于存在的深层问题。她决定前往现实世界寻找答案，而肯也跟了上来。', 114, '2024-07-21', '美国', 'PG-13', 7.8, 1950000, 1820000, 2),
('马力欧大电影', 'The Super Mario Bros. Movie', 'mario-movie', 'https://picsum.photos/seed/mario-movie/400/600', '布鲁克林的管道工马力欧和路易吉意外进入了一个神奇的世界。为了救出路易吉，马力欧踏上了冒险征程。', 92, '2024-04-05', '美国', 'PG', 7.9, 1350000, 1280000, 2),
('银河护卫队3', 'Guardians of the Galaxy Vol.3', 'gotg3', 'https://picsum.photos/seed/gotg3/400/600', '火箭浣熊的过往被揭开，银河护卫队必须团结一致，完成他们最危险的任务——拯救他们朋友的生命。', 150, '2024-05-05', '美国', 'PG-13', 8.5, 1850000, 1720000, 2),
('疾速追杀4', 'John Wick: Chapter 4', 'john-wick-4', 'https://picsum.photos/seed/john-wick-4/400/600', '约翰·威克发现了击败高桌会的途径。但在获得自由之前，他必须面对一个拥有遍布全球的庞大势力的新敌人。', 169, '2024-03-24', '美国', 'R', 8.2, 1350000, 1250000, 2),
('疯狂元素城', 'Elemental', 'elemental', 'https://picsum.photos/seed/elemental/400/600', '在一个水火风土四大元素共存的城市里，火元素女孩小焰和水元素男孩阿波意外相遇。两个看似不相容的元素开始了一段奇妙的友谊。', 103, '2024-06-16', '美国', 'PG', 7.5, 1020000, 920000, 2),
('旺卡', 'Wonka', 'wonka', 'https://picsum.photos/seed/wonka/400/600', '年轻的威利·旺卡梦想着开设自己的巧克力店。在经历了一系列奇妙冒险后，他发现了巧克力的魔力。', 116, '2024-12-15', '美国', 'PG', 7.6, 950000, 820000, 2),
('海王2：失落的王国', 'Aquaman and the Lost Kingdom', 'aquaman-2', 'https://picsum.photos/seed/aquaman-2/400/600', '黑蝠鲼获得了被诅咒的黑色三叉戟，释放出古老邪恶的力量。海王必须与他不情愿的兄弟奥姆合作来保护亚特兰蒂斯。', 124, '2024-12-20', '美国', 'PG-13', 7.2, 920000, 850000, 2),
('变形金刚：超能勇士崛起', 'Transformers: Rise of the Beasts', 'transformers-rotb', 'https://picsum.photos/seed/transformers-rotb/400/600', '巨无霸、原始兽和龙头部队加入汽车人和霸天虎在地球的战争。一场跨物种的史诗之战即将爆发。', 127, '2024-06-09', '美国', 'PG-13', 7.3, 1120000, 1020000, 2),
('闪电侠', 'The Flash', 'the-flash', 'https://picsum.photos/seed/the-flash/400/600', '巴里·艾伦利用超能力回到过去拯救母亲，却意外改变了未来，被困在一个没有超级英雄的平行时空中。', 144, '2024-06-16', '美国', 'PG-13', 7.5, 1080000, 980000, 2),
('速度与激情10', 'Fast X', 'fast-x', 'https://picsum.photos/seed/fast-x/400/600', '多姆与家人必须面对一个蛰伏多年、如今决意摧毁他们所珍视的一切的致命威胁。', 141, '2024-05-19', '美国', 'PG-13', 7.0, 1120000, 1050000, 2),
('小美人鱼', 'The Little Mermaid', 'little-mermaid-live', 'https://picsum.photos/seed/little-mermaid-live/400/600', '人鱼公主爱丽儿与人类王子埃里克坠入爱河。为了追寻真爱，她与海巫婆乌苏拉达成了一项危险交易。', 135, '2024-05-26', '美国', 'PG', 6.8, 750000, 620000, 2);

-- 1.3 日本热映 (5部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('铃芽之旅', 'Suzume', 'suzume', 'https://picsum.photos/seed/suzume/400/600', '17岁的少女铃芽遇到了寻找"门"的青年宗像草太。在追随他的脚步中，她发现了日本各地废弃之地中隐藏的神秘门扉。', 122, '2024-03-24', '日本', 'PG', 8.1, 1280000, 1150000, 2),
('灌篮高手', 'The First Slam Dunk', 'first-slam-dunk', 'https://picsum.photos/seed/first-slam-dunk/400/600', '湘北高中篮球队对阵最强对手山王工业。宫城良田、樱木花道、流川枫、三井寿、赤木刚宪，每一个人都在球场上燃烧自己的青春。', 124, '2024-04-20', '日本', 'PG', 8.9, 1850000, 1750000, 2),
('你想活出怎样的人生', 'The Boy and the Heron', 'boy-and-heron', 'https://picsum.photos/seed/boy-and-heron/400/600', '少年真人在二战时期的日本遭遇家庭变故，跟随一只会说话的苍鹭进入了一个神秘的塔楼。在那里他发现了关于生命与死亡的深刻秘密。', 124, '2024-07-14', '日本', 'PG-13', 8.4, 1520000, 1420000, 2),
('名侦探柯南：黑铁的鱼影', 'Detective Conan: Black Iron Submarine', 'conan-2024', 'https://picsum.photos/seed/conan-2024/400/600', '柯南和少年侦探团参加一个连接警视厅监控系统的新设施揭幕式，却遭遇了黑衣组织。一场围绕最新技术的较量即将开始。', 110, '2024-12-25', '日本', 'PG-13', 7.6, 1020000, 950000, 2),
('苍鹭与少年', 'The Heron and the Boy', 'heron-and-boy', 'https://picsum.photos/seed/heron-and-boy/400/600', '少年在丧母后搬到了乡村，一只神秘的苍鹭引领他进入了一个充满魔法与危险的世界。在那里他必须面对自己的恐惧，找到活下去的勇气。', 124, '2025-03-15', '日本', 'PG-13', 8.2, 1150000, 1080000, 2);

-- 1.4 韩国热映 (5部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('首尔之春', '12.12: The Day', 'seoul-spring', 'https://picsum.photos/seed/seoul-spring/400/600', '1979年12月12日，韩国首都首尔发生了改变国家命运的事件。围绕权力真空，军队内部的势力展开了激烈博弈。', 141, '2024-12-25', '韩国', 'R', 8.7, 1520000, 1420000, 2),
('犯罪都市4', 'The Roundup: Punishment', 'roundup-4', 'https://picsum.photos/seed/roundup-4/400/600', '怪物刑警马锡道这次面对的是一个跨国网络赌博组织。他必须与网络调查组合作，追踪幕后的黑手。', 109, '2024-09-27', '韩国', 'R', 7.8, 1120000, 1020000, 2),
('破墓', 'Exhuma', 'exhuma', 'https://picsum.photos/seed/exhuma/400/600', '一个富裕的韩国家庭遭遇一系列超自然事件，风水师、入殓师和巫师联手调查一座神秘祖坟中的恐怖秘密。', 134, '2024-11-22', '韩国', 'R', 8.3, 1320000, 1220000, 2),
('老手2', 'Veteran 2', 'veteran-2', 'https://picsum.photos/seed/veteran-2/400/600', '老刑警徐道哲再次出击，这次他追查的是一个连环杀人案。随着调查深入，一个令人震惊的真相浮出水面。', 118, '2025-02-10', '韩国', 'R', 7.5, 920000, 820000, 2),
('外星+人2', 'Alienoid 2', 'alienoid-2', 'https://picsum.photos/seed/alienoid-2/400/600', '从高丽时代穿越而来的道士和来自未来的外星人再次相遇。这次他们必须联手阻止一场波及两个时空的浩劫。', 122, '2025-01-10', '韩国', 'PG-13', 7.2, 750000, 620000, 2);

-- 1.5 印度热映 (3部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('帕坦', 'Pathaan', 'pathaan', 'https://picsum.photos/seed/pathaan/400/600', '印度特工帕坦重出江湖，阻止一个恐怖组织对印度的致命攻击。一场跨越多个国家的动作冒险就此展开。', 146, '2024-01-25', '印度', 'PG-13', 7.5, 1020000, 950000, 2),
('摔跤吧！爸爸2', 'Dangal 2', 'dangal-2', 'https://picsum.photos/seed/dangal-2/400/600', '马哈维亚的女儿们继续在摔跤赛场书写传奇。新一代的摔跤手们站上国际舞台，用汗水和拼搏诠释了体育精神。', 150, '2025-03-20', '印度', 'PG', 8.1, 1150000, 1080000, 2),
('RRR', 'RRR', 'rrr', 'https://picsum.photos/seed/rrr/400/600', '20世纪20年代英国殖民统治下的印度，两位传奇革命者的命运交织在一起，谱写了一段关于友谊与抗争的史诗传奇。', 180, '2024-08-15', '印度', 'R', 8.2, 1320000, 1250000, 2);

-- 1.6 欧洲热映 (2部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('坠楼死亡的剖析', 'Anatomy of a Fall', 'anatomy-of-a-fall', 'https://picsum.photos/seed/anatomy-of-a-fall/400/600', '德国女作家桑德拉被控谋杀了自己的法国丈夫。在漫长的审判中，他们的婚姻和家庭生活被一一剖开审视。', 151, '2024-08-23', '法国', 'R', 8.5, 980000, 920000, 2),
('利益区域', 'The Zone of Interest', 'zone-of-interest', 'https://picsum.photos/seed/zone-of-interest/400/600', '奥斯维辛集中营指挥官一家在集中营隔壁过着平静美好的生活。影片以极简手法呈现了平庸之恶的恐怖。', 105, '2024-09-15', '英国', 'PG-13', 8.0, 580000, 480000, 2);

-- ============================================================================
-- 2. 即将上映电影 (60部: 30国产 + 15好莱坞 + 5日本 + 5韩国 + 3印度 + 2欧洲)
-- ============================================================================

-- 2.1 国产即将上映 (30部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('流浪地球3', 'The Wandering Earth III', 'wandering-earth-3', 'https://picsum.photos/seed/wandering-earth-3/400/600', '地球穿越奥尔特星云，接近新的恒星系。旅程最后阶段危机四伏，来自太阳系边缘的未知天体和内部派系纷争同时爆发。', 150, '2026-07-01', '中国', 'PG-13', 0, 0, 1850000, 2),
('哪吒之魔童闹海', 'Nezha: The Devil King of the Sea', 'nezha-2', 'https://picsum.photos/seed/nezha-2/400/600', '天劫之后，哪吒与敖丙面临肉身消散的危机。太乙真人欲用七色宝莲重塑肉身，四海龙王却找上门来。', 120, '2026-07-28', '中国', 'PG', 0, 0, 2250000, 2),
('封神第二部：战火西岐', 'Creation of the Gods II', 'creation-of-gods-2', 'https://picsum.photos/seed/creation-of-gods-2/400/600', '殷商大军压境，西岐城危在旦夕。姜子牙辅佐姬发，集结能人异士。杨戬、哪吒、雷震子悉数登场。', 145, '2026-08-15', '中国', 'PG-13', 0, 0, 1950000, 2),
('四渡', 'Crossing Four Times', 'crossing-four-times', 'https://picsum.photos/seed/crossing-four-times/400/600', '取材于红军长征中"四渡赤水"经典战役。红军以卓越军事智慧四次渡过赤水河，摆脱数十万敌军围追堵截。', 135, '2026-06-23', '中国', 'PG-13', 0, 0, 1020000, 2),
('不想失去你', 'I Do Not Want to Lose You', 'dont-want-lose-you', 'https://picsum.photos/seed/dont-want-lose-you/400/600', '一段跨越十年的爱情故事。从大学相识到步入社会，经历异地、误解与成长，当命运再次将他们推向分离边缘。', 118, '2026-07-20', '中国', 'PG', 0, 0, 1650000, 2),
('特立独行', 'Maverick', 'maverick-cn', 'https://picsum.photos/seed/maverick-cn/400/600', '不被主流社会接纳的天才黑客发现足以改变世界格局的阴谋。他结识一群同样格格不入的伙伴组成团队。', 125, '2026-08-01', '中国', 'PG-13', 0, 0, 850000, 2),
('年会不能停2', 'The Annual Party Cannot Stop 2', 'annual-party-2', 'https://picsum.photos/seed/annual-party-2/400/600', '一年一度公司年会再度来袭，规模更大状况更乱。胡建林和同事们要筹备史无前例的公司年会，应对各种意外。', 110, '2026-07-15', '中国', 'PG', 0, 0, 1420000, 2),
('风中的冷箭', 'Cold Arrow in the Wind', 'cold-arrow-wind', 'https://picsum.photos/seed/cold-arrow-wind/400/600', '民国时期，归国侦探卷入扑朔迷离的连环命案。每一起案件都指向一个尘封多年的秘密。', 122, '2026-06-23', '中国', 'PG-13', 0, 0, 680000, 2),
('大侠胡金铨', 'The King of Wuxia', 'king-of-wuxia', 'https://picsum.photos/seed/king-of-wuxia/400/600', '记录武侠电影大师胡金铨的艺术人生。从《大醉侠》到《侠女》《龙门客栈》，他开创了华语武侠电影的新美学。', 145, '2026-09-10', '中国', 'PG', 0, 0, 420000, 2),
('深海2', 'Deep Sea 2', 'deep-sea-2', 'https://picsum.photos/seed/deep-sea-2/400/600', '新的冒险在深海世界展开，更多神秘生物和壮丽景观等待着被发现。一部比前作更大胆的中国风奇幻动画。', 115, '2026-08-20', '中国', 'PG', 0, 0, 880000, 2),
('大漠之战', 'Desert Storm', 'desert-storm', 'https://picsum.photos/seed/desert-storm/400/600', '一支考古队在塔克拉玛干沙漠发现了一座被遗忘的古城。然而他们很快发现自己并非这片禁区唯一的不速之客。', 130, '2026-09-25', '中国', 'PG-13', 0, 0, 720000, 2),
('团圆饭', 'Family Reunion', 'family-reunion', 'https://picsum.photos/seed/family-reunion/400/600', '农历新年将至，散居四处的兄弟姐妹回到老家团聚。一张团圆饭桌承载了三代人的欢笑、泪水与温情。', 108, '2026-09-20', '中国', 'PG', 0, 0, 680000, 2),
('逆风而行', 'Against the Wind', 'against-wind', 'https://picsum.photos/seed/against-wind/400/600', '外卖小哥阿强在一次送餐途中意外救下轻生女子。这次相遇改变了两个人的命运，他们彼此救赎逆境重生。', 116, '2026-10-01', '中国', 'PG-13', 0, 0, 620000, 2),
('火星计划', 'Mars Project', 'mars-project', 'https://picsum.photos/seed/mars-project/400/600', '2035年，中国自主建设的火星基地迎来了第一批科研人员。他们在红色星球上克服重重困难，展开开创性研究。', 138, '2026-10-15', '中国', 'PG-13', 0, 0, 1150000, 2),
('金陵往事', 'Memories of Jinling', 'memories-jinling', 'https://picsum.photos/seed/memories-jinling/400/600', '1937年的南京，一群普通人在战火纷飞中守护着城市最后的尊严与希望。一段不应被遗忘的历史。', 128, '2026-10-20', '中国', 'PG-13', 0, 0, 720000, 2),
('追光者', 'Light Chaser', 'light-chaser', 'https://picsum.photos/seed/light-chaser/400/600', '盲人摄影师周明凭借听觉和触觉，创作出令人惊叹的作品。他的故事激励了无数人追逐属于自己的光。', 105, '2026-11-01', '中国', 'PG', 0, 0, 480000, 2),
('棋局', 'The Chess Game', 'chess-game', 'https://picsum.photos/seed/chess-game/400/600', '退休老刑警和天才年轻罪犯展开了一场高智商较量。一盘看似普通的棋局背后，是精密的博弈与陷阱。', 112, '2026-11-08', '中国', 'PG-13', 0, 0, 420000, 2),
('岛屿书', 'Island Book', 'island-book', 'https://picsum.photos/seed/island-book/400/600', '一位老人在孤岛上独自守护着一座图书馆。某天一个迷路的小女孩闯入他的世界，为这座孤岛带来了久违的笑声。', 98, '2026-11-15', '中国', 'G', 0, 0, 320000, 2),
('无尽攀登', 'Endless Climb', 'endless-climb', 'https://picsum.photos/seed/endless-climb/400/600', '双腿截肢的登山家夏伯渝凭借假肢五次攀登珠峰。六十九岁时终于登顶，创造了人类登山史上的奇迹。', 110, '2026-11-20', '中国', 'PG', 0, 0, 450000, 2),
('朝歌风云', 'Zhaoge Storm', 'zhaoge-storm', 'https://picsum.photos/seed/zhaoge-storm/400/600', '商朝末年，朝歌城内风云变幻。妲己、纣王、姬发三人的命运纠缠在一起，一个王朝的覆灭即将到来。', 140, '2026-12-01', '中国', 'PG-13', 0, 0, 980000, 2),
('冬日暖阳', 'Winter Sun', 'winter-sun', 'https://picsum.photos/seed/winter-sun/400/600', '北方的寒冬里，一位独居老人和他的猫相依为命。社区志愿者小林的到来为老人的生活带来了温暖。', 100, '2026-12-10', '中国', 'PG', 0, 0, 420000, 2),
('龙马精神2', 'Ride On 2', 'ride-on-2', 'https://picsum.photos/seed/ride-on-2/400/600', '老罗和他的爱马赤兔再次出发。这一次他们不仅要面对更艰难的挑战，还要修复父亲与女儿之间破碎的关系。', 115, '2026-12-15', '中国', 'PG', 0, 0, 720000, 2),
('午夜琴声', 'Midnight Melody', 'midnight-melody', 'https://picsum.photos/seed/midnight-melody/400/600', '一位钢琴家搬进了一栋百年老宅。每晚午夜时分，阁楼里总会传来悠扬的琴声——但这栋房子除了他没有人居住。', 105, '2026-12-20', '中国', 'PG-13', 0, 0, 420000, 2),
('青春派2', 'Young Style 2', 'young-style-2', 'https://picsum.photos/seed/young-style-2/400/600', '曾经的高中生们步入大学，面对全新的环境与挑战。青春的故事还在继续，友情的温度从未改变。', 108, '2026-11-25', '中国', 'PG', 0, 0, 450000, 2),
('末路车神', 'Last Ride', 'last-ride', 'https://picsum.photos/seed/last-ride/400/600', '一名退役赛车手被诊断出绝症后，决定完成他职业生涯中未完成的事——在一场地下赛中打败宿敌。', 120, '2026-12-24', '中国', 'R', 0, 0, 720000, 2),
('奇迹之城', 'City of Miracles', 'city-of-miracles', 'https://picsum.photos/seed/city-of-miracles/400/600', '深圳，一座从渔村发展为国际都市的奇迹之城。几个年轻人的奋斗故事交织在一起，谱写了新时代的中国梦。', 132, '2026-12-28', '中国', 'PG-13', 0, 0, 880000, 2),
('星际迷航：中国篇', 'Star Trek: China', 'star-trek-china', 'https://picsum.photos/seed/star-trek-china/400/600', '中国航天员首次执行深空探索任务，在未知星域中发现了智慧生命的迹象。人类将开启星际外交的新纪元。', 128, '2026-12-30', '中国', 'PG-13', 0, 0, 1280000, 2),
('那年夏天', 'That Summer', 'that-summer', 'https://picsum.photos/seed/that-summer/400/600', '1998年夏天，一个海滨小镇上，四个少年开启了一段难忘的冒险。关于初恋、友谊和成长的青涩回忆。', 95, '2026-08-30', '中国', 'PG', 0, 0, 520000, 2),
('荒野求生', 'Wild Survival', 'wild-survival-cn', 'https://picsum.photos/seed/wild-survival-cn/400/600', '一架飞机在西伯利亚原始森林上空坠毁，幸存者们必须在极端环境中求生。信任与背叛在此刻被放大。', 112, '2026-09-05', '中国', 'PG-13', 0, 0, 620000, 2),
('寻秦记', 'A Step into the Past', 'step-into-past', 'https://picsum.photos/seed/step-into-past/400/600', '现代特种兵项少龙意外穿越回战国时期。他凭借现代知识在古代纵横捭阖，成为了秦始皇统一天下的关键人物。', 125, '2026-10-30', '中国', 'PG-13', 0, 0, 920000, 2);

-- 2.2 好莱坞即将上映 (15部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('蜘蛛侠：崭新之日', 'Spider-Man: Brand New Day', 'spiderman-brand-new-day', 'https://picsum.photos/seed/spiderman-brand-new-day/400/600', '蜘蛛侠身份被公之于众后，彼得·帕克的生活彻底改变。当新反派崛起于纽约街头，他必须重新定义英雄的含义。', 140, '2026-07-29', '美国', 'PG-13', 0, 0, 2380000, 2),
('奥德赛', 'The Odyssey', 'the-odyssey', 'https://picsum.photos/seed/the-odyssey/400/600', '改编自荷马史诗。特洛伊战争后奥德修斯踏上归乡之路。海神诅咒让他漂泊十年，经历独眼巨人、女妖塞壬等重重考验。', 160, '2026-08-15', '美国', 'PG-13', 0, 0, 1420000, 2),
('小黄人与大怪兽', 'Minions vs Monsters', 'minions-vs-monsters', 'https://picsum.photos/seed/minions-vs-monsters/400/600', '小黄人偶然打开通往怪兽世界的大门，各种经典怪兽涌入现实世界。他们必须想办法把怪兽们送回自己的世界。', 95, '2026-07-10', '美国', 'PG', 0, 0, 2050000, 2),
('后室', 'The Backrooms', 'the-backrooms', 'https://picsum.photos/seed/the-backrooms/400/600', '一群年轻人意外穿越到无限延伸的黄色办公空间"后室"。没有出口，只有无尽的走廊和潜藏的未知实体。', 105, '2026-06-26', '美国', 'R', 0, 0, 870000, 2),
('超级少女：明日之女', 'Supergirl: Woman of Tomorrow', 'supergirl-wot', 'https://picsum.photos/seed/supergirl-wot/400/600', '卡拉·佐-艾尔来到地球寻找属于自己的位置。当外星女孩请求帮助复仇，她踏上横跨银河的旅程。', 138, '2026-07-05', '美国', 'PG-13', 0, 0, 1850000, 2),
('阿凡达4：水之国度', 'Avatar 4: The Water Kingdom', 'avatar-4', 'https://picsum.photos/seed/avatar-4/400/600', '杰克一家深入潘多拉的水下世界，探索未知的海洋文明。新的部落、新的生物和新的威胁正在深海中等待。', 185, '2026-12-18', '美国', 'PG-13', 0, 0, 2650000, 2),
('复仇者联盟：秘密战争', 'Avengers: Secret Wars', 'avengers-secret-wars', 'https://picsum.photos/seed/avengers-secret-wars/400/600', '多元宇宙的英雄们被集结到一个神秘的战场，他们将面对MCU史上最强大的敌人。宇宙的命运在此一战。', 165, '2026-12-24', '美国', 'PG-13', 0, 0, 2850000, 2),
('超人：传承', 'Superman: Legacy', 'superman-legacy', 'https://picsum.photos/seed/superman-legacy/400/600', '克拉克·肯特在兼顾氪星血统和人类养育之间挣扎。他是真理、正义和美国方式的化身。', 142, '2026-07-11', '美国', 'PG-13', 0, 0, 2050000, 2),
('神奇四侠', 'Fantastic Four', 'fantastic-four-mcu', 'https://picsum.photos/seed/fantastic-four-mcu/400/600', '漫威第一家族正式加入MCU。里德·理查兹、苏·斯托姆、约翰尼·斯托姆和本·格瑞姆获得超能力面对全新挑战。', 130, '2026-09-05', '美国', 'PG-13', 0, 0, 1650000, 2),
('疾速追杀5', 'John Wick: Chapter 5', 'john-wick-5', 'https://picsum.photos/seed/john-wick-5/400/600', '约翰·威克的传奇尚未结束。在以为获得自由后，他发现高桌会的触手比他想象的更加深远。', 155, '2026-10-15', '美国', 'R', 0, 0, 1380000, 2),
('狮子王前传：木法沙', 'Mufasa: The Lion King', 'mufasa', 'https://picsum.photos/seed/mufasa/400/600', '讲述木法沙从一只孤儿幼狮成长为荣耀大地伟大国王的传奇故事。拉菲奇向辛巴的女儿讲述祖父的往事。', 120, '2026-07-03', '美国', 'PG', 0, 0, 1480000, 2),
('哥斯拉大战金刚3', 'Godzilla x Kong 3', 'godzilla-kong-3', 'https://picsum.photos/seed/godzilla-kong-3/400/600', '地心世界的大门完全打开，远古巨兽的觉醒威胁到人类文明。哥斯拉和金刚必须第三次联手拯救世界。', 118, '2026-11-20', '美国', 'PG-13', 0, 0, 1280000, 2),
('闪电侠2', 'The Flash 2', 'flash-2', 'https://picsum.photos/seed/flash-2/400/600', '巴里·艾伦在新的时间线中面对强大的逆闪电。他必须在时空彻底崩塌之前修复被破坏的时间连续体。', 135, '2026-11-01', '美国', 'PG-13', 0, 0, 1080000, 2),
('魔兽世界2', 'Warcraft 2', 'warcraft-2', 'https://picsum.photos/seed/warcraft-2/400/600', '艾泽拉斯的战争远未结束。联盟与部落面对燃烧军团的迫近威胁，曾经的敌人是否能够联手对抗更大的邪恶？', 140, '2026-10-08', '美国', 'PG-13', 0, 0, 1350000, 2),
('寂静岭：重生', 'Silent Hill: Rebirth', 'silent-hill-rebirth', 'https://picsum.photos/seed/silent-hill-rebirth/400/600', '一名女子回到寂静岭寻找失踪的姐姐，却发现小镇的恐怖历史比她想象的更加黑暗。', 110, '2026-09-18', '美国', 'R', 0, 0, 720000, 2);

-- 2.3 日本即将上映 (5部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('你的名字。2', 'Your Name. 2', 'your-name-2', 'https://picsum.photos/seed/your-name-2/400/600', '新海诚延续经典，讲述一段跨越时空的全新恋情。两颗彗星再次划过日本上空，两个灵魂的命运开始交错。', 110, '2026-07-19', '日本', 'PG', 0, 0, 1950000, 2),
('鬼灭之刃：无限城篇', 'Demon Slayer: Infinity Castle', 'demon-slayer-infinity', 'https://picsum.photos/seed/demon-slayer-infinity/400/600', '炭治郎和鬼杀队攻入鬼舞辻无惨的无限城。最终决战来临，每一层都潜伏着强大的上弦之鬼。', 125, '2026-08-08', '日本', 'PG-13', 0, 0, 2380000, 2),
('新世纪福音战士：终章', 'Evangelion: The Final', 'evangelion-final', 'https://picsum.photos/seed/evangelion-final/400/600', 'EVA系列的真正终章。碇真嗣必须做出最终抉择，人类的命运在此画上句号。', 155, '2026-09-12', '日本', 'PG-13', 0, 0, 1650000, 2),
('攻壳机动队：重生', 'Ghost in the Shell: Rebirth', 'git-rebirth', 'https://picsum.photos/seed/git-rebirth/400/600', '2030年的新港市，草薙素子面对一种新型的网络威胁。当AI开始自我觉醒，人与机器的界限变得模糊。', 108, '2026-10-25', '日本', 'PG-13', 0, 0, 820000, 2),
('龙猫2', 'My Neighbor Totoro 2', 'totoro-2', 'https://picsum.photos/seed/totoro-2/400/600', '又一个夏天，又一个搬到乡下的家庭。龙猫和他的朋友们在新的冒险中守护着孩子们的童年梦想。', 95, '2026-12-01', '日本', 'G', 0, 0, 1680000, 2);

-- 2.4 韩国即将上映 (5部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('釜山行3', 'Train to Busan 3', 'train-to-busan-3', 'https://picsum.photos/seed/train-to-busan-3/400/600', '丧尸病毒蔓延至整个朝鲜半岛。幸存者们在最后的避难所中挣扎求生，人类的希望越来越渺茫。', 120, '2026-07-25', '韩国', 'R', 0, 0, 1280000, 2),
('犯罪都市5', 'The Roundup 5', 'roundup-5', 'https://picsum.photos/seed/roundup-5/400/600', '马锡道刑警面对国际军火走私集团。这次案件将把他带到了中东的战乱地带。', 112, '2026-08-20', '韩国', 'R', 0, 0, 1050000, 2),
('寄生虫2', 'Parasite 2', 'parasite-2', 'https://picsum.photos/seed/parasite-2/400/600', '奉俊昊导演继奥斯卡大获成功后，带来一个全新但同样尖锐的社会寓言。贫富差距依然是核心主题。', 130, '2026-09-30', '韩国', 'R', 0, 0, 1850000, 2),
('王者制造', 'Kingmaker', 'kingmaker-kr', 'https://picsum.photos/seed/kingmaker-kr/400/600', '政治竞选幕后的操纵者与理想主义的候选人之间展开了危险的关系。胜利的代价究竟有多大？', 123, '2026-11-10', '韩国', 'PG-13', 0, 0, 780000, 2),
('猎杀', 'The Hunt', 'hunt-kr', 'https://picsum.photos/seed/hunt-kr/400/600', '一名刑警在追踪连环杀手时，发现自己也成了被猎杀的对象。谁才是真正的猎人？', 118, '2026-12-20', '韩国', 'R', 0, 0, 720000, 2);

-- 2.5 印度即将上映 (3部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('巴霍巴利王3', 'Baahubali 3', 'baahubali-3', 'https://picsum.photos/seed/baahubali-3/400/600', '马西马蒂王国的新一代英雄崛起。史诗传奇的第三篇章，关于荣耀、背叛和宿命。', 170, '2026-08-10', '印度', 'PG-13', 0, 0, 1380000, 2),
('流浪者之歌', 'The Wanderer', 'wanderer-in', 'https://picsum.photos/seed/wanderer-in/400/600', '一位流浪的吟游诗人穿越印度大陆，用歌声连接起了不同阶层、不同信仰的人们。', 142, '2026-11-20', '印度', 'PG-13', 0, 0, 620000, 2),
('星火', 'Spark', 'spark-in', 'https://picsum.photos/seed/spark-in/400/600', '来自贫民窟的少年凭借对板球的热爱一步步走向国家队。他用汗水和天赋打破阶级壁垒。', 128, '2026-10-05', '印度', 'PG-13', 0, 0, 680000, 2);

-- 2.6 欧洲即将上映 (2部)
INSERT IGNORE INTO `mv_movies` (`title`, `title_en`, `slug`, `cover_url`, `synopsis`, `duration_minutes`, `release_date`, `production_country`, `content_rating`, `avg_rating`, `rating_count`, `want_count`, `audit_status`) VALUES
('巴黎夜未眠', 'Paris Nights', 'paris-nights', 'https://picsum.photos/seed/paris-nights/400/600', '三个巴黎陌生人在一个不眠之夜偶然相遇。在塞纳河畔的漫步中，他们分享了彼此的梦想与遗憾。', 115, '2026-09-14', '法国', 'PG-13', 0, 0, 620000, 2),
('最后的莫西干人', 'The Last Mohican', 'last-mohican-eu', 'https://picsum.photos/seed/last-mohican-eu/400/600', '在工业革命席卷英伦的年代，一位本土文化的最后守护者努力保存濒临消失的传统生活方式。', 140, '2026-10-18', '英国', 'R', 0, 0, 680000, 2);
