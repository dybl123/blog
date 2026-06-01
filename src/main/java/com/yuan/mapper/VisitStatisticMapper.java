package com.yuan.mapper;

import com.yuan.model.dto.common.StatisticListQueryDTO;
import com.yuan.model.entity.VisitStatistic;
import org.apache.ibatis.annotations.Mapper;

import java.time.LocalDate;
import java.util.List;

@Mapper
public interface VisitStatisticMapper {

    List<VisitStatistic> queryList(StatisticListQueryDTO query);

    VisitStatistic findByDate(LocalDate date);

    void insert(VisitStatistic visitStatistic);

    void incrementPv(LocalDate date);

    void incrementUv(LocalDate date);

    void updateUvCount(LocalDate date, Integer uvCount);

}
