package com.cinevault.common.base;

import com.cinevault.common.response.ApiResponse;
import com.cinevault.common.response.PageResponse;
import org.springframework.beans.factory.annotation.Autowired;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Base controller providing common response helpers.
 */
public abstract class BaseController {

    @Autowired(required = false)
    protected HttpServletRequest request;

    @Autowired(required = false)
    protected HttpServletResponse response;

    // ---- Response helpers ----

    protected <T> ApiResponse<T> ok(T data) {
        return ApiResponse.ok(data);
    }

    protected <T> ApiResponse<T> ok(String message, T data) {
        return ApiResponse.ok(message, data);
    }

    protected <T> ApiResponse<T> fail(String message) {
        return ApiResponse.fail(message);
    }

    protected <T> ApiResponse<T> fail(int code, String message) {
        return ApiResponse.fail(code, message);
    }

    protected <T> PageResponse<T> page(long page, long size, long total, java.util.List<T> records) {
        return PageResponse.of(page, size, total, records);
    }

}
