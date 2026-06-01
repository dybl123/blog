package com.yuan.mapper;

import com.yuan.model.dto.common.AlbumListQueryDTO;
import com.yuan.model.entity.Album;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AlbumMapper {

    List<Album> queryPage(AlbumListQueryDTO query);

    Integer countByCondition(AlbumListQueryDTO query);

    void insert(Album album);

    void update(Album album);

    void deleteById(Integer id);

}
