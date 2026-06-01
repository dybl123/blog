package com.yuan.service;

import com.yuan.model.dto.admin.TagCreateDTO;
import com.yuan.model.dto.admin.TagUpdateDTO;
import com.yuan.model.vo.common.TagVO;

import java.util.List;

public interface TagService {
    List<TagVO> queryTagList();

    void create(TagCreateDTO tagCreateDTO);

    void update(Integer id, TagUpdateDTO tagUpdateDTO);

    void delete(Integer id);
}
