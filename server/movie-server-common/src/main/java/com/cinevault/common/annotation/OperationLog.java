package com.cinevault.common.annotation;

import java.lang.annotation.*;

/**
 * Automatically logs annotated controller method calls.
 */
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface OperationLog {

    /** Human-readable description of the operation */
    String value() default "";

    /** Whether to record request parameters */
    boolean recordParams() default true;

    /** Whether to record the response body */
    boolean recordResult() default false;
}
