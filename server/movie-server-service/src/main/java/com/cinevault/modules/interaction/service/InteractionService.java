package com.cinevault.modules.interaction.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.modules.interaction.dto.ActionSaveDTO;
import com.cinevault.modules.interaction.dto.MovieStatsVO;
import com.cinevault.modules.interaction.entity.UserAction;
import com.cinevault.modules.interaction.mapper.UserActionMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Slf4j
@Service
@RequiredArgsConstructor
public class InteractionService {

    private final UserActionMapper userActionMapper;

    @Transactional
    public UserAction addAction(Long userId, ActionSaveDTO dto) {
        Integer actionTypeInt = dto.getActionTypeInt();
        Long count = userActionMapper.selectCount(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getUserId, userId)
                        .eq(UserAction::getMovieId, dto.getMovieId())
                        .eq(UserAction::getActionType, actionTypeInt));

        if (count > 0) {
            throw BusinessException.badRequest("Action already exists for this movie");
        }

        UserAction action = new UserAction();
        action.setUserId(userId);
        action.setMovieId(dto.getMovieId());
        action.setActionType(actionTypeInt);

        userActionMapper.insert(action);
        log.info("Action added: userId={}, movieId={}, type={}", userId, dto.getMovieId(), dto.getActionType());
        return action;
    }

    @Transactional
    public void removeAction(Long userId, Long actionId) {
        UserAction action = userActionMapper.selectById(actionId);
        if (action == null) {
            throw BusinessException.notFound("Action not found: " + actionId);
        }
        if (!action.getUserId().equals(userId)) {
            throw BusinessException.forbidden("Access denied: not your action");
        }

        userActionMapper.deleteById(actionId);
        log.info("Action removed: id={}, userId={}", actionId, userId);
    }

    public java.util.List<UserAction> getUserActions(Long userId, String targetType, Long targetId, String actionType) {
        var wrapper = new LambdaQueryWrapper<UserAction>().eq(UserAction::getUserId, userId);
        if (targetId != null) wrapper.eq(UserAction::getMovieId, targetId);
        if (actionType != null) {
            try { wrapper.eq(UserAction::getActionType, Integer.parseInt(actionType)); } catch (NumberFormatException ignored) {}
        }
        return userActionMapper.selectList(wrapper);
    }

    public MovieStatsVO getMovieStats(Long movieId) {
        Long likeCount = userActionMapper.selectCount(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getMovieId, movieId)
                        .eq(UserAction::getActionType, 3));

        Long wantCount = userActionMapper.selectCount(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getMovieId, movieId)
                        .eq(UserAction::getActionType, 4));

        Long favoriteCount = userActionMapper.selectCount(
                new LambdaQueryWrapper<UserAction>()
                        .eq(UserAction::getMovieId, movieId)
                        .eq(UserAction::getActionType, 1));

        MovieStatsVO vo = new MovieStatsVO();
        vo.setMovieId(movieId);
        vo.setLikeCount(likeCount);
        vo.setWantCount(wantCount);
        vo.setFavoriteCount(favoriteCount);
        return vo;
    }
}
