package com.itgoupgo.community.member.model.vo;

import java.sql.Date;

import jakarta.validation.constraints.NotBlank;

public class Member {
	
	// 필드부
	private int memberNo; // MEMBER_NO	NUMBER
	private String memberId; // MEMBER_ID	VARCHAR2(20 BYTE)
	private String memberPwd; // MEMBER_PWD	VARCHAR2(100 BYTE)
	private String memberName; // MEMBER_NAME	VARCHAR2(20 BYTE)
	private String memberNick; // MEMBER_NICK	VARCHAR2(24 BYTE)
	private Date memberBirthDate; // MEMBER_BIRTH_DATE	DATE
	private String gender; // GENDER	CHAR(1 BYTE)
	private String email; // EMAIL	VARCHAR2(30 BYTE)
	private String phone; // PHONE	VARCHAR2(13 BYTE)
	private Date enrollDate; //ENROLL_DATE	DATE
	private String memberStatus; // MEMBER_STATUS	CHAR(1 BYTE)
	
	@NotBlank(message = "우편번호는 필수 입력 값입니다.")
	private String postCode; // POSTCODE VARCHAR(5)
	private String addrMain; // ADDR_MAIN VARCHAR(100)
	
	private String addrDetail; // ADDR_DETAIL VARCHAR(100) 
	// 생성자부
	public Member() {}
	
	public Member(int memberNo, String memberId, String memberPwd, String memberName, String memberNick,
			Date memberBirthDate, String gender, String email, String phone, Date enrollDate, String memberStatus,
			String postCode, String addrMain, String addrDetail) {
		super();
		this.memberNo = memberNo;
		this.memberId = memberId;
		this.memberPwd = memberPwd;
		this.memberName = memberName;
		this.memberNick = memberNick;
		this.memberBirthDate = memberBirthDate;
		this.gender = gender;
		this.email = email;
		this.phone = phone;
		this.enrollDate = enrollDate;
		this.memberStatus = memberStatus;
		this.postCode = postCode;
		this.addrMain = addrMain;
		this.addrDetail = addrDetail;
	}

	public int getMemberNo() {
		return memberNo;
	}
	public void setMemberNo(int memberNo) {
		this.memberNo = memberNo;
	}
	public String getMemberId() {
		return memberId;
	}
	public void setMemberId(String memberId) {
		this.memberId = memberId;
	}
	public String getMemberPwd() {
		return memberPwd;
	}
	public void setMemberPwd(String memberPwd) {
		this.memberPwd = memberPwd;
	}
	public String getMemberName() {
		return memberName;
	}
	public void setMemberName(String memberName) {
		this.memberName = memberName;
	}
	public String getMemberNick() {
		return memberNick;
	}
	public void setMemberNick(String memberNick) {
		this.memberNick = memberNick;
	}
	public Date getMemberBirthDate() {
		return memberBirthDate;
	}
	public void setMemberBirthDate(Date memberBirthDate) {
		this.memberBirthDate = memberBirthDate;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public Date getEnrollDate() {
		return enrollDate;
	}
	public void setEnrollDate(Date enrollDate) {
		this.enrollDate = enrollDate;
	}
	public String getMemberStatus() {
		return memberStatus;
	}
	public void setMemberStatus(String memberStatus) {
		this.memberStatus = memberStatus;
	}
	public String getPostCode() {
		return postCode;
	}
	public void setPostCode(String postCode) {
		this.postCode = postCode;
	}
	public String getAddrMain() {
		return addrMain;
	}
	public void setAddrMain(String addrMain) {
		this.addrMain = addrMain;
	}
	public String getAddrDetail() {
		return addrDetail;
	}
	public void setAddrDetail(String addrDetail) {
		this.addrDetail = addrDetail;
	}

	@Override
	public String toString() {
		return "Member [memberNo=" + memberNo + ", memberId=" + memberId + ", memberPwd=" + memberPwd + ", memberName="
				+ memberName + ", memberNick=" + memberNick + ", memberBirthDate=" + memberBirthDate + ", gender="
				+ gender + ", email=" + email + ", phone=" + phone + ", enrollDate=" + enrollDate + ", memberStatus="
				+ memberStatus + ", postCode=" + postCode + ", addrMain=" + addrMain + ", addrDetail=" + addrDetail
				+ "]";
	}
	
}