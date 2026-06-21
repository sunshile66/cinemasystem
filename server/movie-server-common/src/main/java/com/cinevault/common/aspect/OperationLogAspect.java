package com.cinevault.common.aspect;

import com.cinevault.common.annotation.OperationLog;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.lang.reflect.Method;
import java.util.Optional;

@Slf4j
@Aspect
@Component
@Order(50)
@RequiredArgsConstructor
public class OperationLogAspect {

    private final ObjectMapper objectMapper;

    @Around("@annotation(com.cinevault.common.annotation.OperationLog)")
    public Object around(ProceedingJoinPoint joinPoint) throws Throwable {
        long start = System.currentTimeMillis();

        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();
        OperationLog annotation = method.getAnnotation(OperationLog.class);

        String description = annotation.value().isBlank() ? method.getName() : annotation.value();
        String requestInfo = buildRequestInfo(joinPoint, annotation);

        log.info("[Operation] {} | started | {}", description, requestInfo);

        Object result;
        try {
            result = joinPoint.proceed();
            long elapsed = System.currentTimeMillis() - start;

            String resultInfo = "";
            if (annotation.recordResult() && result != null) {
                try {
                    resultInfo = objectMapper.writeValueAsString(result);
                } catch (Exception ignored) {
                    resultInfo = "[non-serializable]";
                }
            }

            log.info("[Operation] {} | completed | {}ms | result={}",
                    description, elapsed, resultInfo);
        } catch (Throwable t) {
            long elapsed = System.currentTimeMillis() - start;
            log.error("[Operation] {} | failed | {}ms | error={}",
                    description, elapsed, t.getMessage());
            throw t;
        }

        return result;
    }

    private String buildRequestInfo(ProceedingJoinPoint joinPoint, OperationLog annotation) {
        StringBuilder sb = new StringBuilder();
        sb.append("method=").append(joinPoint.getSignature().toShortString());

        ServletRequestAttributes attrs =
                (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            HttpServletRequest request = attrs.getRequest();
            sb.append(", url=").append(request.getRequestURI());
            sb.append(", ip=").append(getClientIp(request));
        }

        if (annotation.recordParams() && joinPoint.getArgs() != null) {
            sb.append(", args=");
            try {
                sb.append(objectMapper.writeValueAsString(joinPoint.getArgs()));
            } catch (Exception e) {
                sb.append("[non-serializable]");
            }
        }

        return sb.toString();
    }

    private String getClientIp(HttpServletRequest request) {
        String ip = Optional.ofNullable(request.getHeader("X-Forwarded-For"))
                .map(v -> v.split(",")[0].trim())
                .orElse(request.getRemoteAddr());
        return ip;
    }
}
