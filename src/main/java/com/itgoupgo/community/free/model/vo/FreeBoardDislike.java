package com.itgoupgo.community.free.model.vo;

import lombok.Data;

@Data
public class FreeBoardDislike {
    private int memberNo; // 누가 눌렀는지
    private int freeNo;   // 어떤 게시글에 눌렀는지
}
