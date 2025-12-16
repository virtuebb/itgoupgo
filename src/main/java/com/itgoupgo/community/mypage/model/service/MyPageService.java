package com.itgoupgo.community.mypage.model.service;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.model.vo.MyAllPost;
import com.itgoupgo.community.common.model.vo.MyComment;
import com.itgoupgo.community.common.model.vo.PageInfo;
import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.mypage.model.dao.MyPageDao;

@Service
public class MyPageService {
	
	@Autowired
	private MyPageDao myPageDao;
	
	@Autowired
	private BCryptPasswordEncoder passwordEncoder;
	
	@Autowired
	private SqlSessionTemplate sqlSession;
	
	// 마이페이지 조회
	public Member selectMember(Member m) {
		return myPageDao.selectMember(sqlSession, m);
	}
	
	// 마이페이지 정보 수정
	public int updateMember(Member m) {
		return myPageDao.updateMember(sqlSession, m);
	}
	
	// 비밀번호 수정 요청
	public int updatePassword(int memberNo, String curPwd, String newPwd1) {
		Member member = myPageDao.selectMemberByNo(sqlSession, memberNo);

		if (member == null) return 0;
		
		// 현재 비밀번호 확인
		if (!passwordEncoder.matches(curPwd, member.getMemberPwd())) return 0;       
		
		// 새 비밀번호 암호화
		String encPwd = passwordEncoder.encode(newPwd1);
		
		// Member 객체에 새 비밀번호 세팅
		member.setMemberPwd(encPwd);

		// DB에 업데이트
		return myPageDao.updatePassword(sqlSession, member);
	}
	
	// 내 글 조회 요청 (페이징 추가)
	public List<MyAllPost> getAllPosts(String searchType, String keyword, String orderBy, String memberId, PageInfo pi) {
		return myPageDao.getAllPosts(sqlSession, searchType, keyword, orderBy, memberId, pi);
	}
	
	// 내 글 전체 개수 조회
	public int getPostCount(String searchType, String keyword, String memberId) {
		return myPageDao.getPostCount(sqlSession, searchType, keyword, memberId);
	}
	
	// 내 글 삭제 요청 (댓글까지)
	@Transactional
	public boolean deletePost(int memberNo, int postNo, String boardType) {
	    // 1. 게시글에 달린 모든 댓글 삭제
	    myPageDao.deleteAllRepliesByPost(sqlSession, postNo, boardType);
	    
	    // 2. 게시글 삭제
	    return myPageDao.deletePost(sqlSession, memberNo, postNo, boardType);
	}

	
	// 내 댓글 조회 (페이징 추가)
	public List<MyComment> selectReply(int memberNo, PageInfo pi, String orderBy) {
		return myPageDao.selectReply(sqlSession, memberNo, pi, orderBy);
	}
	
	// 내 댓글 전체 개수 조회
	public int getReplyCount(int memberNo) {
		return myPageDao.getReplyCount(sqlSession, memberNo);
	}
	
	// 댓글 삭제
	public boolean deleteReply(int memberNo, int replyNo, String boardType) {
		return myPageDao.deleteReply(sqlSession, memberNo, replyNo, boardType);
	}
	
	// 내 북마크 전체 개수 조회
	public int selectBookmarkCount(int memberNo) {
		return myPageDao.selectBookmarkCount(sqlSession, memberNo);
	}
	// 내 북마크 조회
	public List<MyAllPost> selectBookmark(int memberNo, PageInfo pi) {
		return myPageDao.selectBookmark(sqlSession, memberNo, pi);
	}
	
	// 북마크 삭제
	public boolean deleteBookmark(int memberNo, int postNo, String boardType) {
		return myPageDao.deleteBookmark(sqlSession, memberNo, postNo, boardType);
	}
	
	// 내 좋아요 전체 개수 조회
	public int selectLikeCount(int memberNo) {
		return myPageDao.selectLikeCount(sqlSession, memberNo);
	}
	
	// 내 좋아요 조회
	public List<MyAllPost> selectLike(int memberNo, PageInfo pi) {
		return myPageDao.selectLike(sqlSession, memberNo, pi);
	}
	
	// 좋아요 삭제
	public boolean deleteLike(int memberNo, int postNo, String boardType) {
		return myPageDao.deleteLike(sqlSession, memberNo, postNo, boardType);
	}
}