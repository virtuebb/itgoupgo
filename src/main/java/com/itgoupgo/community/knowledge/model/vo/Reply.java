package com.itgoupgo.community.knowledge.model.vo;

public class Reply {
	
    private int replyNo;
    private int knowledgeNo;
    private int memberNo;
    private String memberNick;
    private String replyContent;
    private String replyDate;
    private String replyCreateDate;  // ✅ 추가: 포맷된 날짜 표시용
    private int replyCount;
     
    public int getReplyCount() {
        return replyCount;
    }
    
    public void setReplyCount(int replyCount) {
        this.replyCount = replyCount;
    }
    
    public int getReplyNo() {
        return replyNo;
    }
    
    public void setReplyNo(int replyNo) {
        this.replyNo = replyNo;
    }
    
    public int getKnowledgeNo() {
        return knowledgeNo;
    }
    
    public void setKnowledgeNo(int knowledgeNo) {
        this.knowledgeNo = knowledgeNo;
    }
    
    public int getMemberNo() {
        return memberNo;
    }
    
    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }
    
    public String getMemberNick() {
        return memberNick;
    }
    
    public void setMemberNick(String memberNick) {
        this.memberNick = memberNick;
    }
    
    public String getReplyContent() {
        return replyContent;
    }
    
    public void setReplyContent(String replyContent) {
        this.replyContent = replyContent;
    }
    
    public String getReplyDate() {
        return replyDate;
    }
    
    public void setReplyDate(String replyDate) {
        this.replyDate = replyDate;
    }
    
    // ✅ 추가된 getter/setter
    public String getReplyCreateDate() {
        return replyCreateDate;
    }
    
    public void setReplyCreateDate(String replyCreateDate) {
        this.replyCreateDate = replyCreateDate;
    }
    
    @Override
    public String toString() {
        return "Reply [replyNo=" + replyNo + ", knowledgeNo=" + knowledgeNo + ", memberNo=" + memberNo 
            + ", memberNick=" + memberNick + ", replyContent=" + replyContent + ", replyDate=" + replyDate 
            + ", replyCreateDate=" + replyCreateDate + ", replyCount=" + replyCount + "]";
    } 
}