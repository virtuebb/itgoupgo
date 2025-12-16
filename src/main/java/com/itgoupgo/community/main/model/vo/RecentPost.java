package com.itgoupgo.community.main.model.vo;

import java.sql.Date;

/**
 * 메인 페이지 최신글 통합 조회 VO
 * 모든 게시판(공지사항 제외)에서 조회한 최신글을 표시하기 위한 VO
 */
public class RecentPost {
    
    private int postNo;              // 게시글 번호 (각 게시판별 고유 번호)
    private String postTitle;        // 게시글 제목
    private Date postCreateDate;     // 작성일 (java.sql.Date)
    private String postCreateDateStr; // 작성일 문자열 (YYYY-MM-DD HH24:MI:SS 형식)
    private String boardType;        // 게시판 타입 (FREE, STUDY, KNOWLEDGE, INFO, IT)
    private String boardLabel;       // 게시판 라벨 (자유, 스터디, 지식, 정보, IT뉴스)
    private String writerNick;       // 작성자 닉네임
    private int likeCount;           // 좋아요 수 (인기글 조회용)
    private int replyCount;          // 댓글 수 (인기글 조회용)
    private int viewCount;           // 조회수 (인기글 조회용)
    private int score;               // 인기도 점수 (인기글 조회용)
    
    public RecentPost() {}
    
    public RecentPost(int postNo, String postTitle, Date postCreateDate, String boardType, 
                      String boardLabel, String writerNick) {
        super();
        this.postNo = postNo;
        this.postTitle = postTitle;
        this.postCreateDate = postCreateDate;
        this.boardType = boardType;
        this.boardLabel = boardLabel;
        this.writerNick = writerNick;
        this.likeCount = 0;
        this.replyCount = 0;
        this.viewCount = 0;
        this.score = 0;
    }

    public RecentPost(int postNo, String postTitle, Date postCreateDate, String boardType, 
                      String boardLabel, String writerNick, int likeCount, int replyCount, int viewCount, int score) {
        super();
        this.postNo = postNo;
        this.postTitle = postTitle;
        this.postCreateDate = postCreateDate;
        this.boardType = boardType;
        this.boardLabel = boardLabel;
        this.writerNick = writerNick;
        this.likeCount = likeCount;
        this.replyCount = replyCount;
        this.viewCount = viewCount;
        this.score = score;
    }
    
    public int getPostNo() {
        return postNo;
    }
    
    public void setPostNo(int postNo) {
        this.postNo = postNo;
    }
    
    public String getPostTitle() {
        return postTitle;
    }
    
    public void setPostTitle(String postTitle) {
        this.postTitle = postTitle;
    }
    
    public Date getPostCreateDate() {
        return postCreateDate;
    }
    
    public void setPostCreateDate(Date postCreateDate) {
        this.postCreateDate = postCreateDate;
    }
    
    public String getPostCreateDateStr() {
        return postCreateDateStr;
    }

    public void setPostCreateDateStr(String postCreateDateStr) {
        this.postCreateDateStr = postCreateDateStr;
    }
    
    public String getBoardType() {
        return boardType;
    }
    
    public void setBoardType(String boardType) {
        this.boardType = boardType;
    }
    
    public String getBoardLabel() {
        return boardLabel;
    }
    
    public void setBoardLabel(String boardLabel) {
        this.boardLabel = boardLabel;
    }
    
    public String getWriterNick() {
        return writerNick;
    }
    
    public void setWriterNick(String writerNick) {
        this.writerNick = writerNick;
    }
    
    public int getLikeCount() {
        return likeCount;
    }

    public void setLikeCount(int likeCount) {
        this.likeCount = likeCount;
    }

    public int getReplyCount() {
        return replyCount;
    }

    public void setReplyCount(int replyCount) {
        this.replyCount = replyCount;
    }

    public int getViewCount() {
        return viewCount;
    }

    public void setViewCount(int viewCount) {
        this.viewCount = viewCount;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }
    
    @Override
    public String toString() {
        return "RecentPost [postNo=" + postNo + ", postTitle=" + postTitle + ", postCreateDate=" + postCreateDate
                + ", boardType=" + boardType + ", boardLabel=" + boardLabel + ", writerNick=" + writerNick 
                + ", likeCount=" + likeCount + ", replyCount=" + replyCount + ", viewCount=" + viewCount + ", score=" + score + "]";
    }
}
