-- ============================================================================
-- CineVault AI Recommendation Module — Seed Data for Collaborative Filtering
-- Database: cinevault
-- Prerequisites: Run seed.sql first (users, movies, genres must exist)
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- User Actions (mv_user_actions) — action_type: 1=收藏 2=关注 3=点赞 4=想看 5=已看
-- ============================================================================

-- User 2 (testuser@cinevault.com, customer) — sci-fi fan
-- Likes: 星际穿越, 流浪地球, 盗梦空间
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 3
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` IN ('interstellar', 'the-wandering-earth', 'inception');

-- Favorites: 星际穿越
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 1
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` = 'interstellar';

-- Want-to-see: 肖申克的救赎
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 4
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` = 'shawshank-redemption';

-- Has watched: 星际穿越, 流浪地球
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 5
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` IN ('interstellar', 'the-wandering-earth');

-- ============================================================================
-- User 3 (testcinema@cinevault.com, cinema_operator) — diverse taste, likes anime and comedy
-- Likes: 流浪地球, 千与千寻, 你好，李焕英
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 3
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` IN ('the-wandering-earth', 'spirited-away', 'hi-mom');

-- Favorites: 千与千寻
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 1
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` = 'spirited-away';

-- Want-to-see: 盗梦空间
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 4
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` = 'inception';

-- Has watched: 流浪地球, 千与千寻
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 5
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` IN ('the-wandering-earth', 'spirited-away');

-- ============================================================================
-- User 1 (admin@cinevault.com, super_admin) — drama/thriller fan
-- Likes: 星际穿越, 千与千寻, 盗梦空间, 肖申克的救赎
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 3
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` IN ('interstellar', 'spirited-away', 'inception', 'shawshank-redemption');

-- Favorites: 肖申克的救赎
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 1
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` = 'shawshank-redemption';

-- Want-to-see: 流浪地球, 你好，李焕英
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 4
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` IN ('the-wandering-earth', 'hi-mom');

-- Has watched: 星际穿越, 千与千寻, 肖申克的救赎
INSERT INTO `mv_user_actions` (`user_id`, `movie_id`, `action_type`)
SELECT u.`id`, m.`id`, 5
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` IN ('interstellar', 'spirited-away', 'shawshank-redemption');

-- ============================================================================
-- Movie Ratings (mv_movie_ratings) — scores 1.0-10.0
-- ============================================================================

-- User 2 (testuser) ratings
INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 9.5, '震撼的太空史诗，诺兰的又一神作'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` = 'interstellar';

INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 8.0, '中国科幻的里程碑之作'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testuser@cinevault.com'
  AND m.`slug` = 'the-wandering-earth';

-- User 3 (testcinema) ratings
INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 7.5, '场面宏大，特效出色'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` = 'the-wandering-earth';

INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 9.8, '宫崎骏的经典，百看不厌'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'testcinema@cinevault.com'
  AND m.`slug` = 'spirited-away';

-- User 1 (admin) ratings
INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 9.0, '科幻与情感的完美结合'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` = 'interstellar';

INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 9.0, '想象力无限的动画经典'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` = 'spirited-away';

INSERT INTO `mv_movie_ratings` (`movie_id`, `user_id`, `score`, `review_text`)
SELECT m.`id`, u.`id`, 10.0, '影史第一实至名归，希望与自由的赞歌'
FROM `mv_users` u
CROSS JOIN `mv_movies` m
WHERE u.`email` = 'admin@cinevault.com'
  AND m.`slug` = 'shawshank-redemption';

-- ============================================================================
-- Seed data for AI module complete
-- ============================================================================
