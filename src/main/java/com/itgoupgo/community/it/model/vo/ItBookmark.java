package com.itgoupgo.community.it.model.vo;

/**
 * IT 뉴스 북마크 VO
 */
public class ItBookmark {
    private int itNo;       // IT_NO
    private int memberNo;   // MEMBER_NO
    
    // 기본 생성자
    public ItBookmark() {}
    
    // 전체 필드 생성자
    public ItBookmark(int itNo, int memberNo) {
        this.itNo = itNo;
        this.memberNo = memberNo;
    }
    
    // Getter & Setter
    public int getItNo() {
        return itNo;
    }
    
    public void setItNo(int itNo) {
        this.itNo = itNo;
    }
    
    public int getMemberNo() {
        return memberNo;
    }
    
    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }
    
    @Override
    public String toString() {
        return "ItBookmark [itNo=" + itNo + ", memberNo=" + memberNo + "]";
    }
}