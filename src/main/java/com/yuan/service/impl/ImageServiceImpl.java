package com.yuan.service.impl;

import com.aliyun.oss.OSS;
import com.aliyun.oss.model.ObjectMetadata;
import com.yuan.config.OssProperties;
import com.yuan.mapper.ImageMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.ImageUpdateRemarkDTO;
import com.yuan.model.dto.common.ImageListQueryDTO;
import com.yuan.model.entity.Image;
import com.yuan.model.vo.common.ImageVO;
import com.yuan.service.ImageService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class ImageServiceImpl implements ImageService {

    private final ImageMapper imageMapper;

    private final OSS ossClient;

    private final OssProperties ossProperties;

    @Override
    public PageResult<ImageVO> queryPage(ImageListQueryDTO query) {
        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Image> images = imageMapper.queryPage(query);
        if (images == null || images.isEmpty()) {
            return PageResult.<ImageVO>builder()
                    .total(0)
                    .page(query.getPage())
                    .size(query.getSize())
                    .records(new ArrayList<>())
                    .build();
        }
        Integer total = imageMapper.countByCondition(query);
        List<ImageVO> records = images.stream()
                .map(img -> ImageVO.builder()
                        .id(img.getId())
                        .imageUrl(img.getImageUrl())
                        .remark(img.getRemark())
                        .createdTime(img.getCreatedTime())
                        .build())
                .toList();
        return PageResult.<ImageVO>builder()
                .total(total)
                .page(query.getPage())
                .size(query.getSize())
                .records(records)
                .build();
    }

    @Override
    public String upload(MultipartFile file, String remark) {
        String originalFilename = file.getOriginalFilename();
        String extension = originalFilename != null && originalFilename.contains(".")
                ? originalFilename.substring(originalFilename.lastIndexOf("."))
                : "";
        String objectName = UUID.randomUUID().toString().replace("-", "") + extension;

        try (InputStream inputStream = file.getInputStream()) {
            ObjectMetadata metadata = new ObjectMetadata();
            metadata.setContentLength(file.getSize());
            metadata.setContentType(file.getContentType());
            ossClient.putObject(ossProperties.getBucketName(), objectName, inputStream, metadata);
        } catch (IOException e) {
            throw new RuntimeException("文件上传失败", e);
        }

        String imageUrl = "https://" + ossProperties.getBucketName() + "." + ossProperties.getEndpoint() + "/" + objectName;

        Image image = Image.builder()
                .imageUrl(imageUrl)
                .remark(remark)
                .build();
        imageMapper.insert(image);
        log.info("【后台】图片上传成功，imageId={}，imageUrl={}", image.getId(), imageUrl);
        return imageUrl;
    }

    @Override
    public void delete(Integer id) {
        Image image = imageMapper.selectById(id);
        if (image != null) {
            String imageUrl = image.getImageUrl();
            String objectName = imageUrl.substring(imageUrl.indexOf(".com/") + 5);
            imageMapper.deleteById(id);
            ossClient.deleteObject(ossProperties.getBucketName(), objectName);
            log.info("【后台】图片删除成功，imageId={}", id);
        }
    }

    @Override
    public void updateRemark(Integer id, ImageUpdateRemarkDTO imageUpdateRemarkDTO) {
        imageMapper.updateRemark(id, imageUpdateRemarkDTO.getRemark());
        log.info("【后台】图片备注更新成功，imageId={}", id);
    }
}
