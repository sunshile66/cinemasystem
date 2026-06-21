package com.cinevault.common.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Collections;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PageResponse<T> {

    private long page;
    private long size;
    private long total;
    private long pages;
    private List<T> records;

    public static <T> PageResponse<T> of(long page, long size, long total, List<T> records) {
        long pages = (total + size - 1) / size;
        return new PageResponse<>(page, size, total, pages, records);
    }

    public static <T> PageResponse<T> empty(long page, long size) {
        return new PageResponse<>(page, size, 0, 0, Collections.emptyList());
    }

    public boolean getHasNext() {
        return page < pages;
    }

    public boolean getHasPrevious() {
        return page > 1;
    }

}
