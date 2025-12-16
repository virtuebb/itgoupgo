package com.itgoupgo.community.common.model.vo;

import java.sql.Date;

public class MyAllPost {
	
	
	
	private int postNo;
	private String postTitle; 
	private String postContent; 
	private Date postCreateDate; 
	private int postView; 
	private String postDeleteStatus;   
	private String boardType;
	private int memberNo; 
	private String memberId;
	private String memberNick;
	private String replyCount;
	private String writer;

	
	public MyAllPost() {}
	
	public String getReplyCount() {
		return replyCount;
	}

	public void setReplyCount(String replyCount) {
		this.replyCount = replyCount;
	}

	public String getMemberNick() {
		return memberNick;
	}

	public void setMemberNick(String memberNick) {
		this.memberNick = memberNick;
	}

	public String getWriter() {
		return writer;
	}

	public void setWriter(String writer) {
		this.writer = writer;
	}

	public String getMemberId() {
		return memberId;
	}

	public void setMemberId(String memberId) {
		this.memberId = memberId;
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


	public String getPostContent() {
		return postContent;
	}


	public void setPostContent(String postContent) {
		this.postContent = postContent;
	}


	public Date getPostCreateDate() {
		return postCreateDate;
	}


	public void setPostCreateDate(Date postCreateDate) {
		this.postCreateDate = postCreateDate;
	}


	public int getPostView() {
		return postView;
	}


	public void setPostView(int postView) {
		this.postView = postView;
	}


	public String getPostDeleteStatus() {
		return postDeleteStatus;
	}


	public void setPostDeleteStatus(String postDeleteStatus) {
		this.postDeleteStatus = postDeleteStatus;
	}


	public String getBoardType() {
		return boardType;
	}


	public void setBoardType(String boardType) {
		this.boardType = boardType;
	}


	public int getMemberNo() {
		return memberNo;
	}


	public void setMemberNo(int memberNo) {
		this.memberNo = memberNo;
	}

	@Override
	public String toString() {
		return "MyAllPost [postNo=" + postNo + ", postTitle=" + postTitle + ", postContent=" + postContent
				+ ", postCreateDate=" + postCreateDate + ", postView=" + postView + ", postDeleteStatus="
				+ postDeleteStatus + ", boardType=" + boardType + ", memberNo=" + memberNo + ", memberId=" + memberId
				+ ", memberNick=" + memberNick + ", replyCount=" + replyCount + ", writer=" + writer + "]";
	}
	
}
