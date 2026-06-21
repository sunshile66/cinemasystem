package com.cinevault.common.config;

import com.baomidou.mybatisplus.annotation.DbType;
import com.baomidou.mybatisplus.core.handlers.MetaObjectHandler;
import com.baomidou.mybatisplus.extension.plugins.MybatisPlusInterceptor;
import com.baomidou.mybatisplus.extension.plugins.inner.BlockAttackInnerInterceptor;
import com.baomidou.mybatisplus.extension.plugins.inner.OptimisticLockerInnerInterceptor;
import com.baomidou.mybatisplus.extension.plugins.inner.PaginationInnerInterceptor;
import org.apache.ibatis.reflection.MetaObject;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.time.LocalDateTime;

@Configuration
@MapperScan("com.cinevault.**.mapper")
public class MyBatisPlusConfig {

    @Bean
    public MybatisPlusInterceptor mybatisPlusInterceptor() {
        MybatisPlusInterceptor interceptor = new MybatisPlusInterceptor();

        // Pagination
        PaginationInnerInterceptor pagination = new PaginationInnerInterceptor(DbType.MYSQL);
        pagination.setMaxLimit(200L);
        interceptor.addInnerInterceptor(pagination);

        // Optimistic lock
        interceptor.addInnerInterceptor(new OptimisticLockerInnerInterceptor());

        // Block full-table update/delete
        interceptor.addInnerInterceptor(new BlockAttackInnerInterceptor());

        return interceptor;
    }

    @Bean
    public MetaObjectHandler metaObjectHandler() {
        return new MetaObjectHandler() {
            @Override
            public void insertFill(MetaObject metaObject) {
                LocalDateTime now = LocalDateTime.now();

                // BaseEntity style (camelCase)
                setFieldValByNameIfExists(metaObject, "createTime", now);
                setFieldValByNameIfExists(metaObject, "updateTime", now);
                setFieldValByNameIfExists(metaObject, "deleted", 0);

                // mv_users style (createdAt/updatedAt/deletedAt)
                setFieldValByNameIfExists(metaObject, "createdAt", now);
                setFieldValByNameIfExists(metaObject, "updatedAt", now);
                setFieldValByNameIfExists(metaObject, "deletedAt", null);
            }

            @Override
            public void updateFill(MetaObject metaObject) {
                LocalDateTime now = LocalDateTime.now();
                setFieldValByNameIfExists(metaObject, "updateTime", now);
                setFieldValByNameIfExists(metaObject, "updatedAt", now);
            }

            private void setFieldValByNameIfExists(MetaObject metaObject, String fieldName, Object value) {
                if (metaObject.hasSetter(fieldName)) {
                    this.setFieldValByName(fieldName, value, metaObject);
                }
            }
        };
    }
}
