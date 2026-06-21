-- ============================================================================
-- CineVault - 影城、影厅、座位、排片、场次座位数据
-- 前置: 需先执行 seed-massive.sql (电影) 和 seed-massive-cast.sql (演职人员)
-- 同时需要 seed.sql 和 seed-extra.sql 中的 genres 数据
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 5. 电影类型关联 (每部电影2-3个类型, 共约 280条)
-- ============================================================================

-- 5.1 国产热映 (30部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'full-river-red' AND g.`slug` IN ('drama', 'thriller', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'yolo' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'pegasus-2' AND g.`slug` IN ('comedy', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'article-20' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'boonie-bears-time-twist' AND g.`slug` IN ('animation', 'comedy', 'sci-fi');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'octagonal' AND g.`slug` IN ('drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'no-more-bets' AND g.`slug` IN ('drama', 'thriller', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'papa' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'volunteers-to-war' AND g.`slug` IN ('war', 'drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'under-the-light' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'moscow-mission' AND g.`slug` IN ('action', 'drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'one-and-only' AND g.`slug` IN ('drama', 'comedy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'ex-file-4' AND g.`slug` IN ('comedy', 'romance', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'whos-the-suspect' AND g.`slug` IN ('thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'be-my-family' AND g.`slug` IN ('drama', 'comedy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'lose-to-win' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'invisible-guest-cn' AND g.`slug` IN ('thriller', 'drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'across-furious-sea' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'chang-an' AND g.`slug` IN ('animation', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'endless-journey' AND g.`slug` IN ('drama', 'thriller', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'shining-for-one-thing' AND g.`slug` IN ('romance', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'johnny-keep-walking' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'creation-of-gods-1' AND g.`slug` IN ('fantasy', 'action', 'wuxia');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'deep-sea' AND g.`slug` IN ('animation', 'fantasy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'post-truth' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'born-to-fly' AND g.`slug` IN ('action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'lost-in-the-stars' AND g.`slug` IN ('thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'home-coming' AND g.`slug` IN ('war', 'drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'godspeed' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'hidden-blade' AND g.`slug` IN ('drama', 'thriller', 'war');

-- 5.2 好莱坞热映 (15部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'avatar-fire-and-ash' AND g.`slug` IN ('sci-fi', 'action', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'oppenheimer' AND g.`slug` IN ('drama', 'thriller', 'war');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'spider-verse-2' AND g.`slug` IN ('animation', 'action', 'sci-fi');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'mi7' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'barbie' AND g.`slug` IN ('comedy', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'mario-movie' AND g.`slug` IN ('animation', 'comedy', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'gotg3' AND g.`slug` IN ('sci-fi', 'action', 'comedy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'john-wick-4' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'elemental' AND g.`slug` IN ('animation', 'comedy', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'wonka' AND g.`slug` IN ('comedy', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'aquaman-2' AND g.`slug` IN ('action', 'fantasy', 'sci-fi');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'transformers-rotb' AND g.`slug` IN ('action', 'sci-fi');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'the-flash' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'fast-x' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'little-mermaid-live' AND g.`slug` IN ('fantasy', 'romance');

-- 5.3 日本热映 (5部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'suzume' AND g.`slug` IN ('animation', 'fantasy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'first-slam-dunk' AND g.`slug` IN ('animation', 'action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'boy-and-heron' AND g.`slug` IN ('animation', 'fantasy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'conan-2024' AND g.`slug` IN ('animation', 'thriller', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'heron-and-boy' AND g.`slug` IN ('animation', 'fantasy', 'drama');

-- 5.4 韩国热映 (5部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'seoul-spring' AND g.`slug` IN ('drama', 'thriller', 'war');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'roundup-4' AND g.`slug` IN ('action', 'comedy', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'exhuma' AND g.`slug` IN ('horror', 'thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'veteran-2' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'alienoid-2' AND g.`slug` IN ('sci-fi', 'action', 'fantasy');

-- 5.5 印度热映 (3部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'pathaan' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'dangal-2' AND g.`slug` IN ('drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'rrr' AND g.`slug` IN ('action', 'drama', 'war');

-- 5.6 欧洲热映 (2部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'anatomy-of-a-fall' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'zone-of-interest' AND g.`slug` IN ('drama', 'war');

-- 5.7 国产即将上映 (30部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'wandering-earth-3' AND g.`slug` IN ('sci-fi', 'action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'nezha-2' AND g.`slug` IN ('animation', 'fantasy', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'creation-of-gods-2' AND g.`slug` IN ('fantasy', 'action', 'wuxia');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'crossing-four-times' AND g.`slug` IN ('war', 'drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'dont-want-lose-you' AND g.`slug` IN ('romance', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'maverick-cn' AND g.`slug` IN ('action', 'thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'annual-party-2' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'cold-arrow-wind' AND g.`slug` IN ('thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'king-of-wuxia' AND g.`slug` IN ('documentary', 'wuxia');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'deep-sea-2' AND g.`slug` IN ('animation', 'fantasy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'desert-storm' AND g.`slug` IN ('action', 'thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'family-reunion' AND g.`slug` IN ('drama', 'comedy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'against-wind' AND g.`slug` IN ('drama', 'romance');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'mars-project' AND g.`slug` IN ('sci-fi', 'drama', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'memories-jinling' AND g.`slug` IN ('drama', 'war');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'light-chaser' AND g.`slug` IN ('drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'chess-game' AND g.`slug` IN ('thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'island-book' AND g.`slug` IN ('drama', 'animation');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'endless-climb' AND g.`slug` IN ('documentary', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'zhaoge-storm' AND g.`slug` IN ('fantasy', 'action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'winter-sun' AND g.`slug` IN ('drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'ride-on-2' AND g.`slug` IN ('comedy', 'action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'midnight-melody' AND g.`slug` IN ('horror', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'young-style-2' AND g.`slug` IN ('comedy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'last-ride' AND g.`slug` IN ('action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'city-of-miracles' AND g.`slug` IN ('drama', 'romance');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'star-trek-china' AND g.`slug` IN ('sci-fi', 'action', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'that-summer' AND g.`slug` IN ('drama', 'romance');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'wild-survival-cn' AND g.`slug` IN ('action', 'thriller', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'step-into-past' AND g.`slug` IN ('action', 'fantasy', 'drama');

-- 5.8 好莱坞即将上映 (15部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'spiderman-brand-new-day' AND g.`slug` IN ('action', 'animation', 'sci-fi');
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
WHERE m.`slug` = 'supergirl-wot' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'avatar-4' AND g.`slug` IN ('sci-fi', 'action', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'avengers-secret-wars' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'superman-legacy' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'fantastic-four-mcu' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'john-wick-5' AND g.`slug` IN ('action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'mufasa' AND g.`slug` IN ('animation', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'godzilla-kong-3' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'flash-2' AND g.`slug` IN ('action', 'sci-fi', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'warcraft-2' AND g.`slug` IN ('fantasy', 'action');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'silent-hill-rebirth' AND g.`slug` IN ('horror', 'thriller');

-- 5.9 日本即将上映 (5部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'your-name-2' AND g.`slug` IN ('animation', 'romance', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'demon-slayer-infinity' AND g.`slug` IN ('animation', 'action', 'fantasy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'evangelion-final' AND g.`slug` IN ('animation', 'sci-fi', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'git-rebirth' AND g.`slug` IN ('animation', 'sci-fi', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'totoro-2' AND g.`slug` IN ('animation', 'fantasy');

-- 5.10 韩国即将上映 (5部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'train-to-busan-3' AND g.`slug` IN ('horror', 'action', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'roundup-5' AND g.`slug` IN ('action', 'thriller', 'comedy');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'parasite-2' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'kingmaker-kr' AND g.`slug` IN ('drama', 'thriller');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'hunt-kr' AND g.`slug` IN ('thriller', 'action');

-- 5.11 印度即将上映 (3部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'baahubali-3' AND g.`slug` IN ('action', 'fantasy', 'drama');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'wanderer-in' AND g.`slug` IN ('drama', 'romance');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'spark-in' AND g.`slug` IN ('drama', 'action');

-- 5.12 欧洲即将上映 (2部)
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'paris-nights' AND g.`slug` IN ('drama', 'romance');
INSERT IGNORE INTO `mv_movie_genres` (`movie_id`, `genre_id`)
SELECT m.`id`, g.`id` FROM `mv_movies` m JOIN `mv_genres` g
WHERE m.`slug` = 'last-mohican-eu' AND g.`slug` IN ('drama', 'war');

-- ============================================================================
-- 6. 影城数据 (50家, 10城市: 北京10/上海8/广州6/深圳6/杭州5/成都5/武汉4/南京3/重庆3)
-- ============================================================================
-- bcrypt('123456') = $2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe

-- 6.1 北京 (10家)
INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_shuangjin', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(双井店)', 'wanda-shuangjing', 'https://picsum.photos/seed/wanda-shuangjing/400/600', '北京市朝阳区广渠路31号双井家乐福4层', '010-67718888', 116.4612000, 39.8965000, 110105, '09:30:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('jinyi_xidan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(西单大悦城店)', 'jinyi-xidan-joycity', 'https://picsum.photos/seed/jinyi-xidan-joycity/400/600', '北京市西城区西单北大街131号大悦城10层', '010-58306666', 116.3766000, 39.9134000, 110102, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","VIP厅","停车","无障碍"]', 1, 1),
('cgv_yizhuang', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(亦庄店)', 'cgv-yizhuang', 'https://picsum.photos/seed/cgv-yizhuang/400/600', '北京市大兴区荣华中路8号力宝广场4层', '010-67896666', 116.5040000, 39.7902000, 110115, '10:00:00', '23:00:00', '["4DX","ScreenX","杜比全景声","3D","停车"]', 1, 1),
('broadway_dongzhimen', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '百老汇影城(东直门店)', 'broadway-dongzhimen', 'https://picsum.photos/seed/broadway-dongzhimen/400/600', '北京市东城区东直门外大街48号银座MALL 5层', '010-84478888', 116.4360000, 39.9388000, 110101, '10:00:00', '22:30:00', '["杜比全景声","4K","VIP厅","文艺厅","停车"]', 1, 1),
('zhongying_wangjing', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(望京店)', 'zhongying-wangjing', 'https://picsum.photos/seed/zhongying-wangjing/400/600', '北京市朝阳区望京街9号望京国际商业中心4层', '010-84727777', 116.4862000, 39.9876000, 110105, '09:30:00', '23:00:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('bona_tongzhou', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(通州万达店)', 'bona-tongzhou', 'https://picsum.photos/seed/bona-tongzhou/400/600', '北京市通州区新华西街58号万达广场4层', '010-80886666', 116.6530000, 39.9052000, 110112, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('dadi_huilongguan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '大地影院(回龙观店)', 'dadi-huilongguan', 'https://picsum.photos/seed/dadi-huilongguan/400/600', '北京市昌平区回龙观西大街35号院华联商厦3层', '010-80779999', 116.3317000, 40.0679000, 110114, '10:00:00', '22:30:00', '["4K","3D","停车","无障碍"]', 1, 1),
('lumiere_shijingshan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '卢米埃影城(石景山万达店)', 'lumiere-shijingshan', 'https://picsum.photos/seed/lumiere-shijingshan/400/600', '北京市石景山区石景山路乙18号万达广场3层', '010-68861111', 116.1865000, 39.9059000, 110107, '10:00:00', '23:00:00', '["杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('xingyi_fengtai', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '星轶影城(丰台万达店)', 'xingyi-fengtai', 'https://picsum.photos/seed/xingyi-fengtai/400/600', '北京市丰台区丰科路6号万达广场5层', '010-63728888', 116.2902000, 39.8301000, 110106, '09:30:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('happiness_shunyi', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '幸福蓝海国际影城(顺义店)', 'happiness-shunyi', 'https://picsum.photos/seed/happiness-shunyi/400/600', '北京市顺义区新顺南大街18号新世界百货6层', '010-69406666', 116.6598000, 40.1280000, 110113, '10:00:00', '22:00:00', '["杜比全景声","4K","3D","停车"]', 1, 1);
