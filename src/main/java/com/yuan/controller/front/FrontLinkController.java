package com.yuan.controller.front;

import com.yuan.model.common.Result;
import com.yuan.model.vo.common.LinkApplicationVO;
import com.yuan.service.LinkService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/front/link")
@RequiredArgsConstructor
public class FrontLinkController {

    private final LinkService linkService;

    @GetMapping
    public Result<List<LinkApplicationVO>> queryVisible() {
        return Result.success(linkService.queryByStatus(true));
    }

    @PostMapping
    public Result<Void> apply(@RequestParam("nickname") String nickname,
                              @RequestParam(value = "email", required = false) String email,
                              @RequestParam(value = "avatar", required = false) MultipartFile avatar,
                              @RequestParam("blogUrl") String blogUrl,
                              @RequestParam("description") String description) {
        linkService.apply(nickname, email, avatar, blogUrl, description);
        return Result.success();
    }
}
