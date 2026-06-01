package com.yuan.service.impl;

import com.yuan.mapper.VisitStatisticMapper;
import com.yuan.model.dto.common.StatisticListQueryDTO;
import com.yuan.model.entity.VisitStatistic;
import com.yuan.model.vo.common.StatisticVO;
import com.yuan.service.StatisticService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;

@Service
@RequiredArgsConstructor
public class StatisticServiceImpl implements StatisticService {

    private final VisitStatisticMapper visitStatisticMapper;

    @Override
    public List<StatisticVO> queryList(StatisticListQueryDTO query) {
        List<VisitStatistic> statistics = visitStatisticMapper.queryList(query);
        if (statistics == null || statistics.isEmpty()) {
            return Collections.emptyList();
        }
        return statistics.stream()
                .map(s -> StatisticVO.builder()
                        .id(s.getId())
                        .visitDate(s.getVisitDate())
                        .pvCount(s.getPvCount())
                        .uvCount(s.getUvCount())
                        .createdTime(s.getCreatedTime())
                        .updatedTime(s.getUpdatedTime())
                        .build())
                .toList();
    }

}
