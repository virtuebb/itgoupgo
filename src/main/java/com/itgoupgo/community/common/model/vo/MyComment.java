package com.itgoupgo.community.common.model.vo;

import java.util.Date;

public class MyComment {

	private int replyNo;          // 댓글 번호
    private String replyContent;  // 댓글 내용
    private Date replyDate;       // 댓글 생성일
    private int memberNo;         // 작성자 번호
    private int postNo;           // 게시글 번호 (다양한 게시판을 구분하는데 사용)
	private String postTitle;	  // 게시글 제목
    private String memberId;
    private String boardType;     // ✅ 추가: 게시판 타입 (자유, 지식인, 스터디 등)

	// Getters and Setters
    
    public String getPostTitle() {
		return postTitle;
	}

	public void setPostTitle(String postTitle) {
		this.postTitle = postTitle;
	}

	public String getMemberId() {
		return memberId;
	}

	public void setMemberId(String memberId) {
		this.memberId = memberId;
	}
	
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

    public Date getReplyDate() {
        return replyDate;
    }

    public void setReplyDate(Date replyDate) {
        this.replyDate = replyDate;
    }

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public int getPostNo() {
        return postNo;
    }

    public void setPostNo(int postNo) {
        this.postNo = postNo;
    }
    
    // ✅ 추가: boardType getter/setter
    public String getBoardType() {
        return boardType;
    }

    public void setBoardType(String boardType) {
        this.boardType = boardType;
    }
    
    @Override
	public String toString() {
		return "MyComment [replyNo=" + replyNo + ", replyContent=" + replyContent + ", replyDate=" + replyDate
				+ ", memberNo=" + memberNo + ", postNo=" + postNo + ", postTitle=" + postTitle + ", memberId="
				+ memberId + ", boardType=" + boardType + "]";
	}
}