package com.yuan.service.impl;

import com.yuan.mapper.SettingMapper;
import com.yuan.model.common.PageResult;
import com.yuan.model.dto.admin.SettingCreateDTO;
import com.yuan.model.dto.admin.SettingUpdateDTO;
import com.yuan.model.dto.common.SettingListQueryDTO;
import com.yuan.model.entity.Setting;
import com.yuan.model.vo.common.SettingVO;
import com.yuan.service.SettingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class SettingServiceImpl implements SettingService {

    private final SettingMapper settingMapper;

    @Override
    public PageResult<SettingVO> queryPage(SettingListQueryDTO query) {
        int offset = (query.getPage() - 1) * query.getSize();
        query.setOffset(offset);
        List<Setting> settings = settingMapper.queryPage(query);
        if (settings == null || settings.isEmpty()) {
            return PageResult.<SettingVO>builder()
                    .total(0)
                    .page(query.getPage())
                    .size(query.getSize())
                    .records(new ArrayList<>())
                    .build();
        }
        Integer total = settingMapper.countByCondition(query);
        List<SettingVO> records = settings.stream()
                .map(s -> SettingVO.builder()
                        .id(s.getId())
                        .settingKey(s.getSettingKey())
                        .settingValue(s.getSettingValue())
                        .description(s.getDescription())
                        .updatedTime(s.getUpdatedTime())
                        .build())
                .toList();
        return PageResult.<SettingVO>builder()
                .total(total)
                .page(query.getPage())
                .size(query.getSize())
                .records(records)
                .build();
    }

    @Override
    public void create(SettingCreateDTO settingCreateDTO) {
        Setting setting = Setting.builder()
                .settingKey(settingCreateDTO.getSettingKey())
                .settingValue(settingCreateDTO.getSettingValue())
                .description(settingCreateDTO.getDescription())
                .build();
        settingMapper.insert(setting);
        log.info("【后台】配置创建成功，settingId={}，key={}", setting.getId(), setting.getSettingKey());
    }

    @Override
    public void update(Integer id, SettingUpdateDTO settingUpdateDTO) {
        Setting setting = Setting.builder()
                .id(id)
                .settingKey(settingUpdateDTO.getSettingKey())
                .settingValue(settingUpdateDTO.getSettingValue())
                .description(settingUpdateDTO.getDescription())
                .build();
        settingMapper.update(setting);
        log.info("【后台】配置更新成功，settingId={}，key={}", id, setting.getSettingKey());
    }

    @Override
    public void delete(Integer id) {
        settingMapper.deleteById(id);
        log.info("【后台】配置删除成功，settingId={}", id);
    }

}
