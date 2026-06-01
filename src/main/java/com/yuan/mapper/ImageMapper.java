package com.yuan.mapper;

import com.yuan.model.dto.common.ImageListQueryDTO;
import com.yuan.model.entity.Image;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface ImageMapper {

    List<Image> queryPage(ImageListQueryDTO query);

    Integer countByCondition(ImageListQueryDTO query);

    void insert(Image image);

    void deleteById(@Param("id") Integer id);

    Image selectById(@Param("id") Integer id);

    void updateRemark(@Param("id") Integer id, @Param("remark") String remark);
}
