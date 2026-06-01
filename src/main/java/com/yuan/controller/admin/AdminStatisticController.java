package com.yuan.controller.admin;

import com.yuan.model.common.Result;
import com.yuan.model.dto.common.StatisticListQueryDTO;
import com.yuan.model.vo.common.StatisticVO;
import com.yuan.service.StatisticService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/admin/statistic")
@RequiredArgsConstructor
public class AdminStatisticController {

    private final StatisticService statisticService;

    @GetMapping
    public Result<List<StatisticVO>> queryList(StatisticListQueryDTO query) {
        return Result.success(statisticService.queryList(query));
    }

}
