package com.yuan.service.impl;

import com.yuan.mapper.TagMapper;
import com.yuan.model.dto.admin.TagCreateDTO;
import com.yuan.model.dto.admin.TagUpdateDTO;
import com.yuan.model.entity.Tag;
import com.yuan.model.vo.common.TagVO;
import com.yuan.service.TagService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private final TagMapper tagMapper;

    @Override
    public List<TagVO> queryTagList() {
        List<Tag> tags = tagMapper.queryAll();
        return tags.stream().map(t ->
                TagVO.builder().id(t.getId()).name(t.getName()).color(t.getColor()).build()
        ).toList();
    }

    @Override
    public void create(TagCreateDTO tagCreateDTO) {
        Tag tag = Tag.builder()
                .name(tagCreateDTO.getName())
                .color(tagCreateDTO.getColor())
                .build();
        tagMapper.insert(tag);
        log.info("【后台】标签创建成功，tagId={}，name={}", tag.getId(), tag.getName());
    }

    @Override
    public void update(Integer id, TagUpdateDTO tagUpdateDTO) {
        Tag tag = Tag.builder()
                .id(id)
                .name(tagUpdateDTO.getName())
                .color(tagUpdateDTO.getColor())
                .build();
        tagMapper.update(tag);
        log.info("【后台】标签更新成功，tagId={}，name={}", id, tag.getName());
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void delete(Integer id) {
        tagMapper.deleteById(id);
        tagMapper.deleteTagArticleByTagId(id);
        log.info("【后台】标签删除成功，tagId={}", id);
    }
}
