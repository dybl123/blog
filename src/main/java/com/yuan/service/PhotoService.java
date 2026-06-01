package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.PhotoCreateDTO;
import com.yuan.model.dto.admin.PhotoUpdateDTO;
import com.yuan.model.dto.common.PhotoListQueryDTO;
import com.yuan.model.vo.common.PhotoVO;

public interface PhotoService {

    PageResult<PhotoVO> queryPage(PhotoListQueryDTO query);

    void create(PhotoCreateDTO photoCreateDTO);

    void update(Integer id, PhotoUpdateDTO photoUpdateDTO);

    void delete(Integer id);

}
