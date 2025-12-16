package com.itgoupgo.community.info.model.vo;

/*
	bookmarkNo (PK):
	필수성: DAO/Mapper가 InfoBookmark 테이블의 모든 컬럼을 맵핑하고 관리하기 위해서는 Primary Key 필드가 필요합니다. 만약 나중에 북마크 테이블을 참조하는 다른 테이블이 생긴다면, 단일 PK인 BOOKMARK_NO를 사용하는 것이 훨씬 간단하고 효율적입니다.

	markDate:
	유용성: 북마크한 시점을 기록하는 필드입니다.
	"내가 최근에 북마크한 게시글 목록"을 보여줄 때 정렬 기준으로 사용되므로,
	VO에 포함시켜 관리하는 것이 좋음.
	
	애매하면 삭제하지 뭐.. erd에 추가해야하는 대상인가?
*/

/**
 * 정보나눔 게시판 북마크 VO
 * - INFO_BOOKMARK 테이블과 맵핑됩니다.
 */
public class InfoBookmark {

	private int memberNo; // 북마크한 회원 번호
    private int infoNo;   // 북마크된 게시글 번호
    
    // 기본 생성자
    public InfoBookmark() {}

    // Getter/Setter (memberNo, infoNo에 대해서만 유지)

    public int getMemberNo() {
        return memberNo;
    }

    public void setMemberNo(int memberNo) {
        this.memberNo = memberNo;
    }

    public int getInfoNo() {
        return infoNo;
    }

    public void setInfoNo(int infoNo) {
        this.infoNo = infoNo;
    }
    
    // toString() 수정
    @Override
    public String toString() {
        return "InfoBookmark [memberNo=" + memberNo + ", infoNo=" + infoNo + "]";
    }
}