package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.ImageUpdateRemarkDTO;
import com.yuan.model.dto.common.ImageListQueryDTO;
import com.yuan.model.vo.common.ImageVO;
import org.springframework.web.multipart.MultipartFile;

public interface ImageService {

    PageResult<ImageVO> queryPage(ImageListQueryDTO query);

    String upload(MultipartFile file, String remark);

    void delete(Integer id);

    void updateRemark(Integer id, ImageUpdateRemarkDTO imageUpdateRemarkDTO);
}
