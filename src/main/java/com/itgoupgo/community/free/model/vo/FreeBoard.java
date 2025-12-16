package com.itgoupgo.community.free.model.vo;

import java.sql.Date;
import java.util.List;


public class FreeBoard {
	
	private int freeNo;             	// 글번호 (FREE_NO)
    private int memberNo;           	// 회원 고유번호 (MEMBER_NO) - 작성자
    private String freeTitle;       	// 제목 (FREE_TITLE)
    private String freeContent;     	// 내용 (FREE_CONTENT)
    private Date freeCreateDate;    	// 작성일 (FREE_CREATE_DATE)
    private int freeView;           	// 조회수 (FREE_VIEW)
    private String freeDeleteStatus;	// 삭제 여부 (FREE_DELETE_STATUS) - 'Y' 또는 'N'
    
    // 추가: 작성자 ID (JOIN으로 가져온 값을 담기 위한 필드)
    private String writerId;
    
    // 댓글 목록을 담기 위한 필드 추가
    private List<FreeBoardReply> replyList;
	// 좋아요 수 (목록용)
	private int likeCount;
    // 댓글 수 (목록용)
    private int replyCount;
    
    public FreeBoard() {};
    
    public FreeBoard(int freeNo, int memberNo, String freeTitle, String freeContent, Date freeCreateDate, int freeView,
			String freeDeleteStatus, String writerId, List<FreeBoardReply> replyList) {
		super();
		this.freeNo = freeNo;
		this.memberNo = memberNo;
		this.freeTitle = freeTitle;
		this.freeContent = freeContent;
		this.freeCreateDate = freeCreateDate;
		this.freeView = freeView;
		this.freeDeleteStatus = freeDeleteStatus;
		this.writerId = writerId;
		this.replyList = replyList;
		this.likeCount = 0;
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

	public String getFreeTitle() {
		return freeTitle;
	}

    // HTML이 포함된 제목을 가져오는 메소드
    public String getDecodedFreeTitle() {
        if (freeTitle == null) return "";
        return com.itgoupgo.community.common.template.XssDefencePolicy.restore(freeTitle);
    }

	public void setFreeTitle(String freeTitle) {
		this.freeTitle = freeTitle;
	}

	public String getFreeContent() {
		return freeContent;
	}

	public void setFreeContent(String freeContent) {
		this.freeContent = freeContent;
	}

	public Date getFreeCreateDate() {
		return freeCreateDate;
	}

	public void setFreeCreateDate(Date freeCreateDate) {
		this.freeCreateDate = freeCreateDate;
	}

	public int getFreeView() {
		return freeView;
	}

	public void setFreeView(int freeView) {
		this.freeView = freeView;
	}

	public String getFreeDeleteStatus() {
		return freeDeleteStatus;
	}

	public void setFreeDeleteStatus(String freeDeleteStatus) {
		this.freeDeleteStatus = freeDeleteStatus;
	}

	public String getWriterId() {
		return writerId;
	}

	

	public void setWriterId(String writerId) {
		this.writerId = writerId;
	}

	public List<FreeBoardReply> getReplyList() {
		return replyList;
	}

	public void setReplyList(List<FreeBoardReply> replyList) {
		this.replyList = replyList;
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
    
}