package com.yuan.service.impl;

import com.yuan.mapper.VisitStatisticMapper;
import com.yuan.mapper.VisitorLogMapper;
import com.yuan.model.entity.VisitorLog;
import com.yuan.model.entity.VisitStatistic;
import com.yuan.service.VisitService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;

@Slf4j
@Service
@RequiredArgsConstructor
public class VisitServiceImpl implements VisitService {

    private final VisitorLogMapper visitorLogMapper;
    private final VisitStatisticMapper visitStatisticMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void recordVisit(String visitorId) {
        LocalDate today = LocalDate.now();

        VisitorLog visitorLog = VisitorLog.builder()
                .visitDate(today)
                .visitorId(visitorId)
                .build();
        int rows = visitorLogMapper.insert(visitorLog);
        boolean isNewVisitor = rows > 0;

        VisitStatistic statistic = visitStatisticMapper.findByDate(today);
        if (statistic == null) {
            VisitStatistic newStatistic = VisitStatistic.builder()
                    .visitDate(today)
                    .pvCount(1)
                    .uvCount(isNewVisitor ? 1 : 0)
                    .build();
            visitStatisticMapper.insert(newStatistic);
            log.info("【前台】创建当日访问统计，date={}，pv=1，uv={}", today, isNewVisitor ? 1 : 0);
        } else {
            visitStatisticMapper.incrementPv(today);
            if (isNewVisitor) {
                visitStatisticMapper.incrementUv(today);
            }
            log.info("【前台】更新当日访问统计，date={}，isNewVisitor={}", today, isNewVisitor);
        }
    }
}
