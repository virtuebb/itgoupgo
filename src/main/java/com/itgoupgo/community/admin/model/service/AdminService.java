package com.itgoupgo.community.admin.model.service;

import java.util.List;

import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.admin.model.dao.AdminDao;
import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.member.model.vo.Member;

@Service
public class AdminService {

	@Autowired
	private SqlSessionTemplate sqlSession;
	
	@Autowired
	private AdminDao adminDao; 
	
	/**
     * 1. 전체 회원 수 조회 (페이징용)
     */
    public int selectListCount() {
        return adminDao.selectListCount(sqlSession);
    }
    
    /**
     * 2. Pagination 객체 생성 (로직은 Service에서 처리하는 것이 일반적)
     */
    public Pagination getPagination(int currentPage, int listCount) {
        // 한 페이지 목록 수 10개, 페이징 버튼 수 10개로 고정
        int pageLimit = 10;
        int boardLimit = 10; 
        
        // Pagination 생성자가 자동으로 maxPage, startPage, endPage를 계산
        return new Pagination(currentPage, listCount, pageLimit, boardLimit);
    }
	
    /**
     * 3. 회원 전체 목록 조회
     */
	public List<Member> selectMemberList(Pagination pageInfo) {
		
		return adminDao.selectMemberList(sqlSession, pageInfo);
	}
	
    /**
     * 4. 회원 단일 탈퇴 (트랜잭션 적용)
     */
	@Transactional
	public int deleteMemberAdmin(String userId) {
		
		return adminDao.deleteMemberAdmin(sqlSession, userId);
	}
    
    /**
     * 5. 일괄 회원 탈퇴 (트랜잭션 적용)
     */
    @Transactional
    public int deleteCheckMember(List<Integer> memberNoList) {
        
        return adminDao.deleteCheckMember(sqlSession, memberNoList);
    }
    
    /**
     * 6. 회원 이름으로 검색
     */
    public List<Member> searchMemberByName(String memberName) {
        return adminDao.searchMemberByName(sqlSession, memberName);
    }

    /**
     * 7. 회원 아이디로 검색
     */
    public Member searchMemberById(String memberId) {
        return adminDao.searchMemberById(sqlSession, memberId);
    }
    
    // ----------------------------------------------------
    // 🟢 6. 회원 상세 조회 기능 추가
    // ----------------------------------------------------
    /**
     * 회원 상세 조회: Member 단일 객체 반환
     */
    public Member selectMemberDetail(int memberNo) {
        return adminDao.selectMemberDetail(sqlSession, memberNo);
    }
    
 // ----------------------------------------------------------------------------------
    // 📊 통계 (Dashboard) 관련 메서드 추가
    // ----------------------------------------------------------------------------------

    /**
     * 8. 총 회원 수 조회 (통계용)
     */
    public long getTotalMemberCount() {
        // DAO에서 long 타입으로 결과를 받아옴
        return adminDao.getTotalMemberCount(sqlSession);
    }

    /**
     * 9. 총 게시글 수 조회 (통계용)
     */
    public long getTotalPostCount() {
        // DAO에서 long 타입으로 결과를 받아옴
        return adminDao.getTotalPostCount(sqlSession);
    }

    /**
     * 10. 좋아요 많은 게시글 TOP 5 조회
     */
    public List<Map<String, Object>> getTopLikePosts() {
        // SQL 결과(게시글 번호, 제목, 게시판 이름, 좋아요 수 등)를 Map 리스트 형태로 받아옴
        return adminDao.getTopLikePosts(sqlSession);
    }

    /**
     * 11. 댓글 많은 게시글 TOP 5 조회
     */
    
   public List<Map<String, Object>> getTopReplyPosts() {
        // SQL 결과(게시글 번호, 제목, 게시판 이름, 댓글 수 등)를 Map 리스트 형태로 받아옴
       return adminDao.getTopReplyPosts(sqlSession);
   }
    
    
    
}