package com.itgoupgo.community.free.model.vo;

import java.util.Date;

public class FreeBoardReply {

    private int freeReplyNo;            // 댓글 번호 (FREE_REPLY_NO)
    private int freeNo;                 // 게시글 번호 (FREE_NO)
    private int memberNo;               // 작성자 번호 (MEMBER_NO)
    private String freeReplyContent;    // 댓글 내용 (FREE_REPLY_CONTENT)
    private String status;              // Y/N 삭제 여부 (FREE_REPLY_DELETE_STATUS)
    private Date freeReplyDate;         // 작성일 (FREE_REPLY_DATE)
    
    // ✅ 목록 조회 시 작성자 닉네임을 담기 위해 추가
    private String writerId;    // 작성자 닉네임 (M.MEMBER_NICK)

    // 기본 생성자
    public FreeBoardReply() {}

    // Getter / Setter

    public int getFreeReplyNo() {
        return freeReplyNo;
    }

    public void setFreeReplyNo(int freeReplyNo) {
        this.freeReplyNo = freeReplyNo;
    }

    public int getFreeNo() {
        return freeNo;
    }

    public void setFreeNo(int freeNo) {
        this.freeNo = freeNo;
    }

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public String getFreeReplyContent() {
        return freeReplyContent;
    }

    public void setFreeReplyContent(String freeReplyContent) {
        this.freeReplyContent = freeReplyContent;
    }

    // 작성일
    public Date getFreeReplyDate() {
        return freeReplyDate;
    }

    public void setFreeReplyDate(Date freeReplyDate) {
        this.freeReplyDate = freeReplyDate;
    }

    // ✅ DB 컬럼 FREE_REPLY_DELETE_STATUS와 매핑되는 필드
    public String getStatus() { 
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    // ✅ 목록 조회용
    public String getWriterId() {
        return writerId;
    }

    public void setWriterId(String writerId) {
        this.writerId = writerId;
    }
}