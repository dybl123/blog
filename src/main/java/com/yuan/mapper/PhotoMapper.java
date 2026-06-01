package com.yuan.mapper;

import com.yuan.model.dto.common.PhotoListQueryDTO;
import com.yuan.model.entity.Photo;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface PhotoMapper {

    List<Photo> queryPage(PhotoListQueryDTO query);

    Integer countByCondition(PhotoListQueryDTO query);

    void insert(Photo photo);

    void update(Photo photo);

    void deleteById(Integer id);

    void deleteByAlbumId(Integer albumId);

}
