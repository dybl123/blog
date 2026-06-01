package com.yuan.mapper;

import com.yuan.model.entity.Category;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Set;

@Mapper
public interface CategoryMapper {

    Category queryById(@Param("id") Integer id);

    List<Category> queryByIds(@Param("ids") Set<Integer> ids);

    List<Category> queryAll();
}
