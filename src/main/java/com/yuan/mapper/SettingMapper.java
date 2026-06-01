package com.yuan.mapper;

import com.yuan.model.dto.common.SettingListQueryDTO;
import com.yuan.model.entity.Setting;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface SettingMapper {

    List<Setting> queryPage(SettingListQueryDTO query);

    Integer countByCondition(SettingListQueryDTO query);

    void insert(Setting setting);

    void update(Setting setting);

    void deleteById(Integer id);

}
