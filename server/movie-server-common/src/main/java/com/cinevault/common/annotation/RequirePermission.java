package com.cinevault.common.annotation;

import java.lang.annotation.*;

/**
 * Declares required permission(s) for method access.
 * The user must hold ALL specified values.
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface RequirePermission {

    /** Permission key(s) required, e.g. "movie:delete" */
    String[] value() default {};

    /** Logical operator: AND (all required) or OR (any one sufficient) */
    Logical logical() default Logical.AND;

    enum Logical {
        AND, OR
    }
}
