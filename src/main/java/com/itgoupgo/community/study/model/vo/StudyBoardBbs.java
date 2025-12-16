package com.itgoupgo.community.study.model.vo;

/**
 * 스터디 모집 게시글 VO
 * STUDY_BBS 테이블과 맵핑됩니다.
 * (InfoBoardBbs.java 구조 준수)
 */
public class StudyBoardBbs {

    private int studyNo;            // STUDY_NO (PK)
    private String studyTitle;      // STUDY_TITLE
    private String studyContent;    // STUDY_CONTENT
    private int studyView;          // STUDY_VIEW
    private String studyCreateDate; // STUDY_CREATE_DATE (날짜 형식은 String으로 처리)
    private String studyDeleteStatus; // STUDY_DELETE_STATUS ('Y'/'N')
    private int memberNo;           // MEMBER_NO (FK, 작성자 번호)
    private String studyCategory;   // STUDY_CATEGORY (카테고리: Frontend, Backend 등)
    
    // JOIN 결과 필드
    private String writerNickName;  // 작성자 닉네임 (MEMBER.MEMBER_NICK)
    private int replyCount;         // 댓글 수
    
    // 스터디 관련 추가 필드 (필요에 따라 주석 해제하여 사용)
    // private String studyEndDate; // 스터디 모집 마감일
    // private int currentCount;    // 현재 모집 인원
    // private int maxCount;        // 최대 모집 인원
    
    public StudyBoardBbs() {}

    // 매개변수 생성자 (필요 시 추가)
    // public StudyBoardBbs(int studyNo, String studyTitle, ...) { ... }

    // Getter and Setter
    public int getStudyNo() {
        return studyNo;
    }

    public void setStudyNo(int studyNo) {
        this.studyNo = studyNo;
    }

    public String getStudyTitle() {
        return studyTitle;
    }

    public void setStudyTitle(String studyTitle) {
        this.studyTitle = studyTitle;
    }

    public String getStudyContent() {
        return studyContent;
    }

    public void setStudyContent(String studyContent) {
        this.studyContent = studyContent;
    }

    public int getStudyView() {
        return studyView;
    }

    public void setStudyView(int studyView) {
        this.studyView = studyView;
    }

    public String getStudyCreateDate() {
        return studyCreateDate;
    }

    public void setStudyCreateDate(String studyCreateDate) {
        this.studyCreateDate = studyCreateDate;
    }

    public String getStudyDeleteStatus() {
        return studyDeleteStatus;
    }

    public void setStudyDeleteStatus(String studyDeleteStatus) {
        this.studyDeleteStatus = studyDeleteStatus;
    }

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public String getStudyCategory() {
        return studyCategory;
    }

    public void setStudyCategory(String studyCategory) {
        this.studyCategory = studyCategory;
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

    // toString() 메서드
    @Override
    public String toString() {
        return "StudyBoardBbs [studyNo=" + studyNo + ", studyTitle=" + studyTitle + ", studyContent=" + studyContent
                + ", studyView=" + studyView + ", studyCreateDate=" + studyCreateDate + ", studyDeleteStatus="
                + studyDeleteStatus + ", memberNo=" + memberNo + ", studyCategory=" + studyCategory
                + ", writerNickName=" + writerNickName + ", replyCount=" + replyCount + "]";
    }
}