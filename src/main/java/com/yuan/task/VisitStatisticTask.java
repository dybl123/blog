package com.yuan.task;

import com.yuan.mapper.VisitStatisticMapper;
import com.yuan.mapper.VisitorLogMapper;
import com.yuan.model.entity.VisitStatistic;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.LocalDate;

@Slf4j
@Component
@RequiredArgsConstructor
public class VisitStatisticTask {

    private final VisitStatisticMapper visitStatisticMapper;
    private final VisitorLogMapper visitorLogMapper;

    @Scheduled(cron = "0 0 0 * * ?")
    public void initDailyStatistic() {
        try {
            LocalDate today = LocalDate.now();
            log.info("【后台】开始初始化今日访问统计，日期：{}", today);

            VisitStatistic existing = visitStatisticMapper.findByDate(today);
            if (existing == null) {
                VisitStatistic statistic = VisitStatistic.builder()
                        .visitDate(today)
                        .pvCount(0)
                        .uvCount(0)
                        .build();
                visitStatisticMapper.insert(statistic);
                log.info("【后台】成功创建今日访问统计记录，日期：{}", today);
            } else {
                log.info("【后台】今日访问统计记录已存在，日期：{}，跳过创建", today);
            }
        } catch (Exception e) {
            log.error("【后台】初始化今日访问统计失败", e);
        }
    }

    @Scheduled(cron = "0 5 0 * * ?")
    public void calibrateYesterdayUv() {
        try {
            LocalDate yesterday = LocalDate.now().minusDays(1);
            LocalDate today = LocalDate.now();
            log.info("【后台】开始校准昨日UV数据，日期：{}", yesterday);

            int actualUvCount = visitorLogMapper.countByDate(yesterday);
            VisitStatistic statistic = visitStatisticMapper.findByDate(yesterday);

            if (statistic != null) {
                if (statistic.getUvCount() != actualUvCount) {
                    log.info("【后台】UV数不一致，更新UV数，日期：{}，原UV：{}，实际UV：{}",
                            yesterday, statistic.getUvCount(), actualUvCount);
                    visitStatisticMapper.updateUvCount(yesterday, actualUvCount);
                } else {
                    log.info("【后台】UV数一致，无需更新，日期：{}，UV：{}", yesterday, actualUvCount);
                }
            } else {
                log.warn("【后台】未找到昨日访问统计记录，日期：{}", yesterday);
            }

            visitorLogMapper.deleteNotToday(today);
            log.info("【后台】清理visitor_log完成，已删除非今日数据");
        } catch (Exception e) {
            log.error("【后台】校准昨日UV数据失败", e);
        }
    }

}
