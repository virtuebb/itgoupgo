package com.itgoupgo.community.study.model.vo;

//import com.itgoupgo.community.member.model.vo.Member; // Member VO import (작성자 정보 포함용)

/**
 * 스터디 모집 게시글 댓글 VO
 * STUDY_REPLY 테이블과 맵핑됩니다.
 * (InfoBoardReply.java 구조 준수)
 */
public class StudyBoardReply {

    private int replyNo;            // STUDY_REPLY_NO (PK)
    private String replyContent;    // STUDY_REPLY_CONTENT
    private String replyCreateDate; // STUDY_REPLY_DATE (날짜 형식은 String으로 처리)
    private String replyDeleteStatus; // STUDY_REPLY_DELETE_STATUS ('Y'/'N')
    private int memberNo;           // MEMBER_NO (FK, 작성자 번호)
    private int studyNo;            // STUDY_NO (FK, 댓글이 달린 게시글 번호)

    // 댓글 목록 조회 시 작성자 닉네임을 담기 위한 필드 (JOIN 결과)
    private String writerNickName; 
    
    // 추가: Member 객체 자체를 포함하여 작성자 정보를 구조적으로 관리할 수도 있습니다.
    // private Member writer; 

    public StudyBoardReply() {}

    // Getter and Setter
    public int getReplyNo() {
        return replyNo;
    }

    public void setReplyNo(int replyNo) {
        this.replyNo = replyNo;
    }

    public String getReplyContent() {
        return replyContent;
    }

    public void setReplyContent(String replyContent) {
        this.replyContent = replyContent;
    }

    public String getReplyCreateDate() {
        return replyCreateDate;
    }

    public void setReplyCreateDate(String replyCreateDate) {
        this.replyCreateDate = replyCreateDate;
    }

    public String getReplyDeleteStatus() {
        return replyDeleteStatus;
    }

    public void setReplyDeleteStatus(String replyDeleteStatus) {
        this.replyDeleteStatus = replyDeleteStatus;
    }

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public int getStudyNo() {
        return studyNo;
    }

    public void setStudyNo(int studyNo) {
        this.studyNo = studyNo;
    }

    public String getWriterNickName() {
        return writerNickName;
    }

    public void setWriterNickName(String writerNickName) {
        this.writerNickName = writerNickName;
    }

    @Override
    public String toString() {
        return "StudyReply [replyNo=" + replyNo + ", replyContent=" + replyContent + ", replyCreateDate="
                + replyCreateDate + ", replyDeleteStatus=" + replyDeleteStatus + ", memberNo=" + memberNo
                + ", studyNo=" + studyNo + ", writerNickName=" + writerNickName + "]";
    }
}