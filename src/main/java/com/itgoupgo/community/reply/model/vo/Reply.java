package com.itgoupgo.community.reply.model.vo;

import java.sql.Date;

public class Reply {

	private int replyNo; // XX_REPLY_NO	NUMBER
	private String replyContent; // XX_REPLY_CONTENT	VARCHAR2(1000 BYTE)
	private Date replyDate; // XX_REPLY_DATE	DATE
	private String replyDeleteStatus; // XX_REPLY_DELETE_STATUS CHAR(1)
	private int memberNo; // MEMBER_NO	NUMBER
	private int boardNo; // KNOWLEDGE_NO	NUMBER
	private String memberNick; // ✅ [추가] 댓글 작성자의 닉네임
	
	// ==========================================================
	// ✅ [추가] 통합 댓글 관리를 위해 필요한 필드 (DAO에서 JOIN하여 조회해야 함)
	// ==========================================================
	private String boardType;   // 게시판 타입 (free, info, knowledge, study 등)
	private String boardTitle;  // 원본 게시글 제목
	private String boardLink;   // 원본 게시글 링크 (View 페이지 URL)
	
	
	public Reply() {}

	// 기존 생성자 (MyBatis가 주로 기본 생성자+Setter를 사용하므로 필수는 아님)
	public Reply(int replyNo, String replyContent, Date replyDate, String replyDeleteStatus, int memberNo, int boardNo) {
		super();
		this.replyNo = replyNo;
		this.replyContent = replyContent;
		this.replyDate = replyDate;
		this.replyDeleteStatus = replyDeleteStatus;
		this.memberNo = memberNo;
		this.boardNo = boardNo;
	}
	
	// 모든 필드를 포함하는 생성자 (선택 사항)
	public Reply(int replyNo, String replyContent, Date replyDate, String replyDeleteStatus, int memberNo, int boardNo,
			String memberNick, String boardType, String boardTitle, String boardLink) {
		super();
		this.replyNo = replyNo;
		this.replyContent = replyContent;
		this.replyDate = replyDate;
		this.replyDeleteStatus = replyDeleteStatus;
		this.memberNo = memberNo;
		this.boardNo = boardNo;
		this.memberNick = memberNick;
		this.boardType = boardType;
		this.boardTitle = boardTitle;
		this.boardLink = boardLink;
	}


	// ==========================================================
	// Getter/Setter for existing fields
	// ==========================================================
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

	public int getBoardNo() {
		return boardNo;
	}

	public void setBoardNo(int boardNo) {
		this.boardNo = boardNo;
	}
	
	// ==========================================================
	// Getter/Setter for NEW field: memberNick
	// ==========================================================
	public String getMemberNick() {
		return memberNick;
	}

	public void setMemberNick(String memberNick) {
		this.memberNick = memberNick;
	}


	// ==========================================================
	// Getter/Setter for NEW fields: boardType, boardTitle, boardLink
	// ==========================================================
	public String getBoardType() {
		return boardType;
	}

	public void setBoardType(String boardType) {
		this.boardType = boardType;
	}

	public String getBoardTitle() {
		return boardTitle;
	}

	public void setBoardTitle(String boardTitle) {
		this.boardTitle = boardTitle;
	}

	public String getBoardLink() {
		return boardLink;
	}

	public void setBoardLink(String boardLink) {
		this.boardLink = boardLink;
	}

	// toString() 메서드 (선택 사항이지만 디버깅에 유용)
	@Override
	public String toString() {
		return "Reply [replyNo=" + replyNo + ", replyContent=" + replyContent + ", replyDate=" + replyDate
				+ ", replyDeleteStatus=" + replyDeleteStatus + ", memberNo=" + memberNo + ", boardNo=" + boardNo
				+ ", memberNick=" + memberNick + ", boardType=" + boardType + ", boardTitle=" + boardTitle + ", boardLink=" + boardLink + "]";
	}
}
