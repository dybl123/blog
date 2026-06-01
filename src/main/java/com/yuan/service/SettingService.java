package com.yuan.service;

import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.SettingCreateDTO;
import com.yuan.model.dto.admin.SettingUpdateDTO;
import com.yuan.model.dto.common.SettingListQueryDTO;
import com.yuan.model.vo.common.SettingVO;

public interface SettingService {

    PageResult<SettingVO> queryPage(SettingListQueryDTO query);

    void create(SettingCreateDTO settingCreateDTO);

    void update(Integer id, SettingUpdateDTO settingUpdateDTO);

    void delete(Integer id);

}
