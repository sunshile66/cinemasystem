package com.cinevault.modules.ai.service;

import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.ai.config.DeepSeekConfig;
import com.cinevault.modules.ai.dto.ChatResponse;
import com.cinevault.modules.ai.dto.RecommendResult;
import com.cinevault.modules.genre.entity.MovieGenre;
import com.cinevault.modules.genre.mapper.MovieGenreMapper;
import com.cinevault.modules.genre.entity.Genre;
import com.cinevault.modules.genre.mapper.GenreMapper;
import com.cinevault.modules.interaction.entity.UserAction;
import com.cinevault.modules.interaction.mapper.UserActionMapper;
import com.cinevault.modules.movie.entity.Movie;
import com.cinevault.modules.movie.entity.MovieRating;
import com.cinevault.modules.movie.mapper.MovieMapper;
import com.cinevault.modules.movie.mapper.MovieRatingMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import java.util.*;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class AiService {

    private final UserActionMapper userActionMapper;
    private final MovieMapper movieMapper;
    private final MovieRatingMapper movieRatingMapper;
    private final MovieGenreMapper movieGenreMapper;
    private final GenreMapper genreMapper;
    private final DeepSeekConfig deepSeekConfig;
    private final RestTemplate restTemplate;

    private static final int MIN_USER_ACTIONS = 2;
    private static final int MAX_RECOMMENDATIONS = 10;
    private static final int MAX_SIMILAR_USERS = 20;

    // Action types: 1=收藏, 2=关注, 3=点赞, 4=想看, 5=已看
    private static final Set<Integer> POSITIVE_ACTIONS = Set.of(1, 3, 4, 5);

    /**
     * Collaborative filtering based recommendation.
     */
    public List<RecommendResult> recommendMovies(Long userId) {
        // 1. Get current user's interacted movie IDs
        List<UserAction> myActions = userActionMapper.selectList(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getUserId, userId)
                        .in(UserAction::getActionType, POSITIVE_ACTIONS));

        Set<Long> myMovieIds = myActions.stream()
                .map(UserAction::getMovieId)
                .collect(Collectors.toSet());

        if (myMovieIds.isEmpty()) {
            // No history: fallback to popular
            return getPopularRecommendations();
        }

        // 2. Find users who liked the same movies
        List<UserAction> similarUserActions = userActionMapper.selectList(
                new LambdaQueryWrapper<UserAction>()
                        .in(UserAction::getMovieId, myMovieIds)
                        .in(UserAction::getActionType, POSITIVE_ACTIONS)
                        .ne(UserAction::getUserId, userId));

        if (similarUserActions.isEmpty()) {
            return getPopularRecommendations();
        }

        // 3. Calculate similarity scores: count of overlapping movies
        Map<Long, Long> userOverlapCount = similarUserActions.stream()
                .collect(Collectors.groupingBy(UserAction::getUserId, Collectors.counting()));

        // Sort and take top similar users
        List<Map.Entry<Long, Long>> topSimilarUsers = userOverlapCount.entrySet().stream()
                .sorted(Map.Entry.<Long, Long>comparingByValue().reversed())
                .limit(MAX_SIMILAR_USERS)
                .toList();

        if (topSimilarUsers.size() < MIN_USER_ACTIONS) {
            return getPopularRecommendations();
        }

        Set<Long> similarUserIds = topSimilarUsers.stream()
                .map(Map.Entry::getKey)
                .collect(Collectors.toSet());

        Map<Long, Double> similarityScoreMap = topSimilarUsers.stream()
                .collect(Collectors.toMap(Map.Entry::getKey, e -> e.getValue().doubleValue()));

        // 4. Get movies those similar users liked but current user hasn't seen
        List<UserAction> candidateActions = userActionMapper.selectList(
                new LambdaQueryWrapper<UserAction>()
                        .in(UserAction::getUserId, similarUserIds)
                        .in(UserAction::getActionType, POSITIVE_ACTIONS)
                        .notIn(UserAction::getMovieId, myMovieIds));

        if (candidateActions.isEmpty()) {
            return getPopularRecommendations();
        }

        // 5. Aggregate scores weighted by similarity
        Map<Long, Double> movieScores = new HashMap<>();
        for (UserAction action : candidateActions) {
            Double userSimilarity = similarityScoreMap.getOrDefault(action.getUserId(), 0.0);
            movieScores.merge(action.getMovieId(), userSimilarity, Double::sum);
        }

        // 6. Sort by score, get top movies
        List<Long> topMovieIds = movieScores.entrySet().stream()
                .sorted(Map.Entry.<Long, Double>comparingByValue().reversed())
                .limit(MAX_RECOMMENDATIONS)
                .map(Map.Entry::getKey)
                .toList();

        if (topMovieIds.isEmpty()) {
            return getPopularRecommendations();
        }

        // 7. Load movie details and genres
        List<Movie> movies = movieMapper.selectBatchIds(topMovieIds);
        Map<Long, List<String>> genreMap = loadGenreMap(topMovieIds);

        List<RecommendResult> results = new ArrayList<>();
        for (Movie movie : movies) {
            Double score = movieScores.get(movie.getId());
            RecommendResult result = RecommendResult.builder()
                    .movieId(movie.getId())
                    .title(movie.getTitle())
                    .coverUrl(movie.getCoverUrl())
                    .avgRating(movie.getAvgRating())
                    .genres(genreMap.getOrDefault(movie.getId(), Collections.emptyList()))
                    .score(score)
                    .reason("相似用户也喜欢")
                    .build();
            results.add(result);
        }

        // Keep sort order by score
        Map<Long, Double> finalScores = movieScores;
        results.sort(Comparator.comparingDouble(r -> -finalScores.getOrDefault(r.getMovieId(), 0.0)));

        return results;
    }

    /**
     * Chat with DeepSeek AI about movies. Falls back to collaborative filtering
     * if the API key is not configured or the API call fails.
     */
    public ChatResponse chatWithAI(String message, Long userId) {
        // Gather user context
        List<UserAction> myActions = userActionMapper.selectList(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getUserId, userId)
                        .in(UserAction::getActionType, POSITIVE_ACTIONS));

        Set<Long> myMovieIds = myActions.stream()
                .map(UserAction::getMovieId)
                .collect(Collectors.toSet());

        List<Movie> watchedMovies = myMovieIds.isEmpty()
                ? Collections.emptyList()
                : movieMapper.selectBatchIds(myMovieIds);

        // Get user's top rated movies
        List<MovieRating> myRatings = movieRatingMapper.selectList(
                new LambdaQueryWrapper<MovieRating>()
                        .eq(MovieRating::getUserId, userId)
                        .orderByDesc(MovieRating::getScore)
                        .last("LIMIT 5"));

        // Get genre preferences from watched movies
        Set<Long> genreIds = new HashSet<>();
        if (!myMovieIds.isEmpty()) {
            List<MovieGenre> movieGenres = movieGenreMapper.selectList(
                    new LambdaQueryWrapper<MovieGenre>()
                            .in(MovieGenre::getMovieId, myMovieIds));
            genreIds = movieGenres.stream().map(MovieGenre::getGenreId).collect(Collectors.toSet());
        }
        List<Genre> preferredGenres = genreIds.isEmpty()
                ? Collections.emptyList()
                : genreMapper.selectBatchIds(genreIds);

        // Build the prompt
        String prompt = buildChatPrompt(message, watchedMovies, preferredGenres, myRatings, movieMapper);

        // Try DeepSeek API first
        String aiReply = null;
        if (deepSeekConfig.getApiKey() != null && !deepSeekConfig.getApiKey().isBlank()
                && !"sk-placeholder".equals(deepSeekConfig.getApiKey())) {
            try {
                aiReply = callDeepSeekApi(prompt);
            } catch (Exception e) {
                log.warn("DeepSeek API call failed, falling back to local recommendations: {}", e.getMessage());
            }
        } else {
            log.info("DeepSeek API key not configured, using local fallback");
        }

        // Fallback: generate recommendation-based reply
        List<RecommendResult> recommendations = recommendMovies(userId);

        if (aiReply == null || aiReply.isBlank()) {
            aiReply = buildFallbackReply(message, recommendations, watchedMovies, preferredGenres);
        }

        return ChatResponse.builder()
                .reply(aiReply)
                .recommendations(recommendations)
                .build();
    }

    /**
     * Get popular/highly-rated movies as fallback recommendations.
     */
    public List<RecommendResult> getPopularRecommendations() {
        List<Movie> movies = movieMapper.selectList(
                new LambdaQueryWrapper<Movie>()
                        .eq(Movie::getAuditStatus, 2)
                        .orderByDesc(Movie::getAvgRating)
                        .last("LIMIT " + MAX_RECOMMENDATIONS));

        Set<Long> movieIds = movies.stream().map(Movie::getId).collect(Collectors.toSet());
        Map<Long, List<String>> genreMap = loadGenreMap(movieIds);

        return movies.stream().map(movie -> RecommendResult.builder()
                .movieId(movie.getId())
                .title(movie.getTitle())
                .coverUrl(movie.getCoverUrl())
                .avgRating(movie.getAvgRating())
                .genres(genreMap.getOrDefault(movie.getId(), Collections.emptyList()))
                .score(movie.getAvgRating() != null ? movie.getAvgRating().doubleValue() : 0.0)
                .reason("热门高分推荐")
                .build()).collect(Collectors.toList());
    }

    // ---- Private helpers ----

    private Map<Long, List<String>> loadGenreMap(Collection<Long> movieIds) {
        if (movieIds.isEmpty()) return Collections.emptyMap();
        List<MovieGenre> movieGenres = movieGenreMapper.selectList(
                new LambdaQueryWrapper<MovieGenre>().in(MovieGenre::getMovieId, movieIds));
        Set<Long> genreIdSet = movieGenres.stream().map(MovieGenre::getGenreId).collect(Collectors.toSet());
        Map<Long, String> genreNameMap = genreIdSet.isEmpty()
                ? Collections.emptyMap()
                : genreMapper.selectBatchIds(genreIdSet).stream()
                        .collect(Collectors.toMap(Genre::getId, Genre::getName));

        Map<Long, List<String>> result = new HashMap<>();
        for (MovieGenre mg : movieGenres) {
            String genreName = genreNameMap.get(mg.getGenreId());
            if (genreName != null) {
                result.computeIfAbsent(mg.getMovieId(), k -> new ArrayList<>()).add(genreName);
            }
        }
        return result;
    }

    private String buildChatPrompt(String userMessage, List<Movie> watchedMovies,
                                   List<Genre> preferredGenres, List<MovieRating> myRatings,
                                   MovieMapper movieMapper) {
        StringBuilder sb = new StringBuilder();
        sb.append("你是一个电影推荐助手。用户信息：\n");

        // Watched movies
        sb.append("- 已看过的电影：");
        if (watchedMovies.isEmpty()) {
            sb.append("暂无记录\n");
        } else {
            sb.append(watchedMovies.stream()
                    .map(Movie::getTitle)
                    .collect(Collectors.joining("、")));
            sb.append("\n");
        }

        // Preferred genres
        sb.append("- 喜欢的类型：");
        if (preferredGenres.isEmpty()) {
            sb.append("暂无记录\n");
        } else {
            sb.append(preferredGenres.stream()
                    .map(Genre::getName)
                    .collect(Collectors.joining("、")));
            sb.append("\n");
        }

        // Top rated movies
        sb.append("- 评分最高的电影：");
        if (myRatings.isEmpty()) {
            sb.append("暂无记录\n");
        } else {
            Set<Long> ratedMovieIds = myRatings.stream().map(MovieRating::getMovieId).collect(Collectors.toSet());
            Map<Long, Movie> movieMap = ratedMovieIds.isEmpty()
                    ? Collections.emptyMap()
                    : movieMapper.selectBatchIds(ratedMovieIds).stream()
                            .collect(Collectors.toMap(Movie::getId, m -> m));
            for (MovieRating rating : myRatings) {
                Movie m = movieMap.get(rating.getMovieId());
                if (m != null) {
                    sb.append(m.getTitle()).append("(").append(rating.getScore()).append("分)").append("、");
                }
            }
            if (sb.charAt(sb.length() - 1) == '、') {
                sb.setLength(sb.length() - 1);
            }
            sb.append("\n");
        }

        sb.append("\n用户问题：").append(userMessage).append("\n\n");
        sb.append("请推荐3-5部电影，每部给出简短理由（50字以内）。用中文回答。");

        return sb.toString();
    }

    private String callDeepSeekApi(String prompt) {
        String url = deepSeekConfig.getBaseUrl() + "/chat/completions";
        if (!url.startsWith("http")) {
            url = "https://" + url;
        }

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBearerAuth(deepSeekConfig.getApiKey());

        JSONObject requestBody = new JSONObject();
        requestBody.set("model", deepSeekConfig.getModel());
        requestBody.set("temperature", 0.7);
        requestBody.set("max_tokens", 1000);

        JSONArray messages = new JSONArray();
        JSONObject systemMsg = new JSONObject();
        systemMsg.set("role", "system");
        systemMsg.set("content", "You are a helpful movie recommendation assistant. Always respond in Chinese.");
        messages.add(systemMsg);

        JSONObject userMsg = new JSONObject();
        userMsg.set("role", "user");
        userMsg.set("content", prompt);
        messages.add(userMsg);

        requestBody.set("messages", messages);

        HttpEntity<String> request = new HttpEntity<>(requestBody.toString(), headers);

        try {
            ResponseEntity<String> response = restTemplate.postForEntity(url, request, String.class);
            if (response.getBody() != null) {
                JSONObject json = JSONUtil.parseObj(response.getBody());
                JSONArray choices = json.getJSONArray("choices");
                if (choices != null && !choices.isEmpty()) {
                    JSONObject firstChoice = choices.getJSONObject(0);
                    JSONObject messageObj = firstChoice.getJSONObject("message");
                    if (messageObj != null) {
                        return messageObj.getStr("content");
                    }
                }
            }
        } catch (RestClientException e) {
            log.error("DeepSeek API request failed: {}", e.getMessage());
            throw new BusinessException("AI service temporarily unavailable, showing local recommendations");
        }

        throw new BusinessException("AI service returned empty response");
    }

    private String buildFallbackReply(String userMessage, List<RecommendResult> recommendations,
                                      List<Movie> watchedMovies, List<Genre> preferredGenres) {
        StringBuilder sb = new StringBuilder();
        sb.append("您好！我是CineVault智能推荐助手。\n\n");

        if (!recommendations.isEmpty()) {
            sb.append("根据您的观影偏好，为您推荐以下电影：\n\n");
            for (int i = 0; i < Math.min(recommendations.size(), 5); i++) {
                RecommendResult r = recommendations.get(i);
                sb.append(i + 1).append(". **").append(r.getTitle()).append("**");
                if (r.getAvgRating() != null) {
                    sb.append(" (评分 ").append(r.getAvgRating()).append(")");
                }
                if (r.getGenres() != null && !r.getGenres().isEmpty()) {
                    sb.append(" [").append(String.join("/", r.getGenres())).append("]");
                }
                sb.append("\n");
            }
            sb.append("\n以上推荐基于与您口味相似的用户数据分析得出。");
        } else {
            sb.append("抱歉，目前没有足够的推荐数据。请先对更多电影进行评分或收藏，系统将为您提供更精准的推荐。");
        }

        if (!watchedMovies.isEmpty()) {
            sb.append("\n\n您已看过 ").append(watchedMovies.size()).append(" 部电影。");
        }
        if (!preferredGenres.isEmpty()) {
            sb.append("\n您偏好的类型：").append(preferredGenres.stream()
                    .map(Genre::getName).collect(Collectors.joining("、")));
        }

        return sb.toString();
    }
}
