package com.itgoupgo.community.knowledge.model.vo;

import java.sql.Date;

public class KnowledgeAttachment {

	private int fileNo;	
	private int refBno;  // DB 컬럼: KNOWLEDGE_NO (참조 게시글 번호)
	private String originName;
	private String changeName;
	private String filePath;
	private Date uploadDate;
	private int fileLevel;
	private String status;
	private int memberNo;
	
	public int getMemberNo() {
		return memberNo;
	}
	public void setMemberNo(int memberNo) {
		this.memberNo = memberNo;
	}
	public int getFileNo() {
		return fileNo;
	}
	public void setFileNo(int fileNo) {
		this.fileNo = fileNo;
	}
	
	// ⭐ refBno 관련 메서드
	public int getRefBno() {
		return refBno;
	}
	public void setRefBno(int refBno) {
		this.refBno = refBno;
	}
	
	// ⭐ 추가: Service에서 setRefNo()를 호출하므로 별칭 메서드 추가
	// refNo와 refBno는 같은 필드를 가리킵니다
	public int getRefNo() {
		return refBno;
	}
	public void setRefNo(int refNo) {
		this.refBno = refNo;
	}
	
	public String getOriginName() {
		return originName;
	}
	public void setOriginName(String originName) {
		this.originName = originName;
	}
	public String getChangeName() {
		return changeName;
	}
	public void setChangeName(String changeName) {
		this.changeName = changeName;
	}
	public String getFilePath() {
		return filePath;
	}
	public void setFilePath(String filePath) {
		this.filePath = filePath;
	}
	public Date getUploadDate() {
		return uploadDate;
	}
	public void setUploadDate(Date uploadDate) {
		this.uploadDate = uploadDate;
	}
	public int getFileLevel() {
		return fileLevel;
	}
	public void setFileLevel(int fileLevel) {
		this.fileLevel = fileLevel;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	
	@Override
	public String toString() {
		return "KnowledgeAttachment [fileNo=" + fileNo + ", refBno=" + refBno + ", originName=" + originName
				+ ", changeName=" + changeName + ", filePath=" + filePath + ", uploadDate=" + uploadDate
				+ ", fileLevel=" + fileLevel + ", status=" + status + ", memberNo=" + memberNo + "]";
	}
}