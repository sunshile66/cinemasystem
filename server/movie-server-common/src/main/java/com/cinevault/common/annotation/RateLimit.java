package com.cinevault.common.annotation;

import java.lang.annotation.*;
import java.util.concurrent.TimeUnit;

/**
 * Rate-limits controller methods. Applied per user (via token) or per IP.
 */
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface RateLimit {

    /** Maximum number of calls within the time window */
    int limit() default 30;

    /** Time window */
    long time() default 60;

    /** Time unit (default: seconds) */
    TimeUnit unit() default TimeUnit.SECONDS;

    /** Key prefix in Redis */
    String key() default "rate_limit";

    /** Human-readable warning when limit exceeded */
    String message() default "Too many requests, please try again later";
}
