package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.AlbumCreateDTO;
import com.yuan.model.dto.admin.AlbumUpdateDTO;
import com.yuan.model.dto.common.AlbumListQueryDTO;
import com.yuan.model.vo.common.AlbumVO;

public interface AlbumService {

    PageResult<AlbumVO> queryPage(AlbumListQueryDTO query);

    void create(AlbumCreateDTO albumCreateDTO);

    void update(Integer id, AlbumUpdateDTO albumUpdateDTO);

    void delete(Integer id);

}
