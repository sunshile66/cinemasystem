package com.cinevault.common.aspect;

import com.cinevault.common.annotation.RequirePermission;
import com.cinevault.common.exception.BusinessException;
import com.cinevault.common.security.SecurityUtils;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Collection;
import java.util.Set;

@Aspect
@Component
@Order(100)
public class PermissionAspect {

    @Before("@annotation(com.cinevault.common.annotation.RequirePermission) || " +
            "@within(com.cinevault.common.annotation.RequirePermission)")
    public void checkPermission(JoinPoint joinPoint) {
        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();

        // Try method-level first, then class-level
        RequirePermission annotation = method.getAnnotation(RequirePermission.class);
        if (annotation == null) {
            annotation = joinPoint.getTarget().getClass().getAnnotation(RequirePermission.class);
        }

        if (annotation == null || annotation.value().length == 0) {
            return;
        }

        Collection<String> userPermissions = SecurityUtils.getCurrentUserPermissions();

        if (userPermissions == null || userPermissions.isEmpty()) {
            throw BusinessException.forbidden("No permissions assigned");
        }

        Set<String> required = Set.of(annotation.value());

        boolean hasPermission;
        if (annotation.logical() == RequirePermission.Logical.OR) {
            hasPermission = required.stream().anyMatch(userPermissions::contains);
        } else {
            // AND: user must hold ALL required permissions
            hasPermission = userPermissions.containsAll(required);
        }

        if (!hasPermission) {
            throw BusinessException.forbidden(
                    "Insufficient permissions. Required: " + Arrays.toString(annotation.value()));
        }
    }
}
