package com.yuan.service.impl;

import com.yuan.mapper.CategoryMapper;
import com.yuan.model.entity.Category;
import com.yuan.model.vo.common.CategoryDetailVO;
import com.yuan.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CategoryServiceImpl implements CategoryService {

    private final CategoryMapper categoryMapper;

    @Override
    public List<CategoryDetailVO> queryCategoryDetailList() {
        List<Category> categories = categoryMapper.queryAll();
        return categories.stream()
                .map(c -> CategoryDetailVO.builder()
                        .id(c.getId())
                        .name(c.getName())
                        .description(c.getDescription())
                        .sort(c.getSort())
                        .createdTime(c.getCreatedTime())
                        .build())
                .toList();
    }
}
