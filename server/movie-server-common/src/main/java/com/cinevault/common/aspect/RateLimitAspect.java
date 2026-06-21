package com.cinevault.common.aspect;

import com.cinevault.common.annotation.RateLimit;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.common.security.SecurityUtils;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.lang.reflect.Method;
import java.util.Optional;
import java.util.concurrent.TimeUnit;

@Slf4j
@Aspect
@Component
@Order(10)
@RequiredArgsConstructor
public class RateLimitAspect {

    private final RedisTemplate<String, Object> redisTemplate;

    @Around("@annotation(com.cinevault.common.annotation.RateLimit)")
    public Object around(ProceedingJoinPoint joinPoint) throws Throwable {
        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();
        RateLimit annotation = method.getAnnotation(RateLimit.class);

        String key = buildKey(annotation);
        long expireSeconds = annotation.unit().toSeconds(annotation.time());

        Long current = redisTemplate.opsForValue().increment(key);
        if (current == null) {
            current = 1L;
        }

        if (current == 1) {
            redisTemplate.expire(key, expireSeconds, TimeUnit.SECONDS);
        }

        if (current > annotation.limit()) {
            log.warn("Rate limit exceeded for key={}, current={}, limit={}", key, current, annotation.limit());
            throw BusinessException.badRequest(annotation.message());
        }

        return joinPoint.proceed();
    }

    private String buildKey(RateLimit annotation) {
        String userOrIp = getUserOrIp();
        return "rate_limit:" + annotation.key() + ":" + userOrIp;
    }

    private String getUserOrIp() {
        // Try authenticated user id first
        Long userId = SecurityUtils.getCurrentUserId();
        if (userId != null) {
            return "uid:" + userId;
        }

        // Fall back to client IP
        ServletRequestAttributes attrs =
                (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            HttpServletRequest request = attrs.getRequest();
            return "ip:" + Optional.ofNullable(request.getHeader("X-Forwarded-For"))
                    .map(v -> v.split(",")[0].trim())
                    .orElse(request.getRemoteAddr());
        }

        return "unknown";
    }
}
