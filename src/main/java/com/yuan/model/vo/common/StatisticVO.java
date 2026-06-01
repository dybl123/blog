package com.yuan.model.vo.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class StatisticVO {

    private Integer id;

    private LocalDate visitDate;

    private Integer pvCount;

    private Integer uvCount;

    private LocalDateTime createdTime;

    private LocalDateTime updatedTime;

}
