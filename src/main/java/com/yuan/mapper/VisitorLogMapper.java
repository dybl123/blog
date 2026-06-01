package com.yuan.mapper;

import com.yuan.model.entity.VisitorLog;
import org.apache.ibatis.annotations.Mapper;

import java.time.LocalDate;

@Mapper
public interface VisitorLogMapper {

    int insert(VisitorLog visitorLog);

    int countByDate(LocalDate date);

    void deleteNotToday(LocalDate today);
}
