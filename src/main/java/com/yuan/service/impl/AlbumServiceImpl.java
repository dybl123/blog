package com.yuan.service.impl;

import com.yuan.mapper.AlbumMapper;
import com.yuan.mapper.PhotoMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.AlbumCreateDTO;
import com.yuan.model.dto.admin.AlbumUpdateDTO;
import com.yuan.model.dto.common.AlbumListQueryDTO;
import com.yuan.model.entity.Album;
import com.yuan.model.vo.common.AlbumVO;
import com.yuan.service.AlbumService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class AlbumServiceImpl implements AlbumService {

    private final AlbumMapper albumMapper;

    private final PhotoMapper photoMapper;

    @Override
    public PageResult<AlbumVO> queryPage(AlbumListQueryDTO query) {
        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Album> albums = albumMapper.queryPage(query);
        if (albums == null || albums.isEmpty()) {
            return PageResult.<AlbumVO>builder()
                    .total(0)
                    .page(query.getPage())
                    .size(query.getSize())
                    .records(new ArrayList<>())
                    .build();
        }
        Integer total = albumMapper.countByCondition(query);
        List<AlbumVO> records = albums.stream()
                .map(a -> AlbumVO.builder()
                        .id(a.getId())
                        .name(a.getName())
                        .description(a.getDescription())
                        .coverImage(a.getCoverImage())
                        .sort(a.getSort())
                        .createdTime(a.getCreatedTime())
                        .updatedTime(a.getUpdatedTime())
                        .build())
                .toList();
        return PageResult.<AlbumVO>builder()
                .total(total)
                .page(query.getPage())
                .size(query.getSize())
                .records(records)
                .build();
    }

    @Override
    public void create(AlbumCreateDTO albumCreateDTO) {
        Album album = Album.builder()
                .name(albumCreateDTO.getName())
                .description(albumCreateDTO.getDescription())
                .coverImage(albumCreateDTO.getCoverImage())
                .sort(albumCreateDTO.getSort())
                .build();
        albumMapper.insert(album);
        log.info("【后台】相册创建成功，albumId={}，name={}", album.getId(), album.getName());
    }

    @Override
    public void update(Integer id, AlbumUpdateDTO albumUpdateDTO) {
        Album album = Album.builder()
                .id(id)
                .name(albumUpdateDTO.getName())
                .description(albumUpdateDTO.getDescription())
                .coverImage(albumUpdateDTO.getCoverImage())
                .sort(albumUpdateDTO.getSort())
                .build();
        albumMapper.update(album);
        log.info("【后台】相册更新成功，albumId={}，name={}", id, album.getName());
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void delete(Integer id) {
        photoMapper.deleteByAlbumId(id);
        albumMapper.deleteById(id);
        log.info("【后台】相册删除成功，albumId={}", id);
    }

}
