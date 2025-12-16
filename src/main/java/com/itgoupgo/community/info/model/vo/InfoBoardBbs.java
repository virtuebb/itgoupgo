package com.itgoupgo.community.info.model.vo;

import java.util.List;

/**
 * 정보나눔 게시판 게시글 VO (사용자 측)
 * - 기존 InfoBbs.java와 분리하여 사용합니다.
 * - infoMapper.xml의 infoResultMap과 맵핑됩니다.
 */
public class InfoBoardBbs {

    // 1. INFO_BBS 테이블 필드
    private int infoNo;
    private String infoTitle;
    private String infoContent;
    private int infoView;
    private String infoCreateDate;
    private String infoDeleteStatus;
    private int memberNo;
    private String infoCategory; // INFO_CATEGORY

    // 2. JOIN 또는 서브쿼리 결과 필드
    private String writerNickName; // MEMBER_NICK
    private int replyCount;       // REPLY_COUNT

    // 3. 편의를 위한 필드 (상세 조회 시 파일 목록을 담기 위함)
    private List<InfoBoardFile> fileList; 
    // 파일 VO도 분리된 InfoBoardFile 사용 예정

    // 기본 생성자
    public InfoBoardBbs() {}

    // 모든 필드를 받는 생성자 (생략 - 필요 시 추가)
    // ...

    // Getter/Setter
    public int getInfoNo() {
        return infoNo;
    }

    public void setInfoNo(int infoNo) {
        this.infoNo = infoNo;
    }

    public String getInfoTitle() {
        return infoTitle;
    }

    public void setInfoTitle(String infoTitle) {
        this.infoTitle = infoTitle;
    }

    public String getInfoContent() {
        return infoContent;
    }

    public void setInfoContent(String infoContent) {
        this.infoContent = infoContent;
    }

    public int getInfoView() {
        return infoView;
    }

    public void setInfoView(int infoView) {
        this.infoView = infoView;
    }

    public String getInfoCreateDate() {
        return infoCreateDate;
    }

    public void setInfoCreateDate(String infoCreateDate) {
        this.infoCreateDate = infoCreateDate;
    }

    public String getInfoDeleteStatus() {
        return infoDeleteStatus;
    }

    public void setInfoDeleteStatus(String infoDeleteStatus) {
        this.infoDeleteStatus = infoDeleteStatus;
    }

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public String getInfoCategory() {
        return infoCategory;
    }

    public void setInfoCategory(String infoCategory) {
        this.infoCategory = infoCategory;
    }

    public String getWriterNickName() {
        return writerNickName;
    }

    public void setWriterNickName(String writerNickName) {
        this.writerNickName = writerNickName;
    }

    public int getReplyCount() {
        return replyCount;
    }

    public void setReplyCount(int replyCount) {
        this.replyCount = replyCount;
    }
    
    public List<InfoBoardFile> getFileList() {
        return fileList;
    }

    public void setFileList(List<InfoBoardFile> fileList) {
        this.fileList = fileList;
    }

    // toString()
    @Override
    public String toString() {
        return "InfoBoardBbs [infoNo=" + infoNo + ", infoTitle=" + infoTitle + ", infoContent=" + infoContent
                + ", infoView=" + infoView + ", infoCreateDate=" + infoCreateDate + ", infoDeleteStatus="
                + infoDeleteStatus + ", memberNo=" + memberNo + ", infoCategory=" + infoCategory 
                + ", writerNickName=" + writerNickName + ", replyCount=" + replyCount 
                + ", fileList=" + fileList + "]";
    }
}