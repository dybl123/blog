package com.yuan.service.impl;

import com.yuan.mapper.PhotoMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.PhotoCreateDTO;
import com.yuan.model.dto.admin.PhotoUpdateDTO;
import com.yuan.model.dto.common.PhotoListQueryDTO;
import com.yuan.model.entity.Photo;
import com.yuan.model.vo.common.PhotoVO;
import com.yuan.service.PhotoService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class PhotoServiceImpl implements PhotoService {

    private final PhotoMapper photoMapper;

    @Override
    public PageResult<PhotoVO> queryPage(PhotoListQueryDTO query) {
        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Photo> photos = photoMapper.queryPage(query);
        if (photos == null || photos.isEmpty()) {
            return PageResult.<PhotoVO>builder()
                    .total(0)
                    .page(query.getPage())
                    .size(query.getSize())
                    .records(new ArrayList<>())
                    .build();
        }
        Integer total = photoMapper.countByCondition(query);
        List<PhotoVO> records = photos.stream()
                .map(p -> PhotoVO.builder()
                        .id(p.getId())
                        .albumId(p.getAlbumId())
                        .title(p.getTitle())
                        .imageUrl(p.getImageUrl())
                        .sort(p.getSort())
                        .uploadTime(p.getUploadTime())
                        .build())
                .toList();
        return PageResult.<PhotoVO>builder()
                .total(total)
                .page(query.getPage())
                .size(query.getSize())
                .records(records)
                .build();
    }

    @Override
    public void create(PhotoCreateDTO photoCreateDTO) {
        Photo photo = Photo.builder()
                .albumId(photoCreateDTO.getAlbumId())
                .title(photoCreateDTO.getTitle())
                .imageUrl(photoCreateDTO.getImageUrl())
                .sort(photoCreateDTO.getSort())
                .build();
        photoMapper.insert(photo);
        log.info("【后台】照片添加成功，photoId={}，albumId={}，title={}", photo.getId(), photo.getAlbumId(), photo.getTitle());
    }

    @Override
    public void update(Integer id, PhotoUpdateDTO photoUpdateDTO) {
        Photo photo = Photo.builder()
                .id(id)
                .albumId(photoUpdateDTO.getAlbumId())
                .title(photoUpdateDTO.getTitle())
                .imageUrl(photoUpdateDTO.getImageUrl())
                .sort(photoUpdateDTO.getSort())
                .build();
        photoMapper.update(photo);
        log.info("【后台】照片更新成功，photoId={}，albumId={}", id, photo.getAlbumId());
    }

    @Override
    public void delete(Integer id) {
        photoMapper.deleteById(id);
        log.info("【后台】照片删除成功，photoId={}", id);
    }

}
