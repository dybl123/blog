package com.yuan.service;

import com.yuan.model.vo.common.LinkApplicationVO;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

public interface LinkService {

    List<LinkApplicationVO> queryByStatus(Boolean status);

    void setVisible(Integer id);

    void setHidden(Integer id);

    void delete(Integer id);

    void apply(String nickname, String email, MultipartFile avatar, String blogUrl, String description);
}
