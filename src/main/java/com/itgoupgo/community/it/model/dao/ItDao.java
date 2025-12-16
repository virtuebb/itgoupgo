package com.itgoupgo.community.it.model.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.it.model.vo.ItBbs;

@Repository
public class ItDao {

	/**
	 * 전체 게시글 개수 조회 (삭제되지 않은 것만)
	 */
	public int selectListCount(SqlSessionTemplate sqlSession) {
		return sqlSession.selectOne("itMapper.selectListCount");
	}

	/**
	 * 게시글 목록 조회 (RowBounds 페이징)
	 */
	public List<ItBbs> selectList(SqlSessionTemplate sqlSession, RowBounds rowBounds) {
		return sqlSession.selectList("itMapper.selectList", null, rowBounds);
	}
	
	/**
	 * 게시글 목록 조회 - 관리자용(RowBounds 페이징)
	 */
	public List<ItBbs> selectListAdmin(SqlSessionTemplate sqlSession, RowBounds rowBounds) {
		return sqlSession.selectList("itMapper.selectListAdmin", null, rowBounds);
	}
	
	/**
	 * 조회수 증가
	 */
	public int increaseItBbsCount(SqlSessionTemplate sqlSession, int itNo) {
		return sqlSession.update("itMapper.increaseItBbsCount", itNo);
	}
	
	/**
	 * 게시글 상세 조회
	 */
	public ItBbs selectItBbs(SqlSessionTemplate sqlSession, int itNo) {
		return sqlSession.selectOne("itMapper.selectItBbs", itNo);
	}

	/**
	 * 게시글 등록 (크롤링된 뉴스 저장)
	 */
	public int insertItBbs(SqlSessionTemplate sqlSession, ItBbs it) {
		return sqlSession.insert("itMapper.insertItBbs", it);
	}
	
	/**
	 * 게시글 삭제 (상태 변경)
	 */
	public int deleteItBbs(SqlSessionTemplate sqlSession, int itNo) {
		return sqlSession.update("itMapper.deleteItBbs", itNo);
	}
	
	/**
	 * 게시글 일괄 삭제 (관리자용)
	 */
	public int deleteItBbsCheck(SqlSessionTemplate sqlSession, List<Integer> bbsNoList) {
		return sqlSession.update("itMapper.deleteItBbsCheck", bbsNoList);
	}
	
	/**
	 * 중복 뉴스 체크 (같은 제목이 이미 있는지)
	 */
	public int isDuplicateNews(SqlSessionTemplate sqlSession, String itTitle) {
		return sqlSession.selectOne("itMapper.isDuplicateNews", itTitle);
	}
	
	// ========== 북마크 관련 메서드 ==========
	
	/**
	 * 북마크 추가
	 */
	public int insertBookmark(SqlSessionTemplate sqlSession, int itNo, int memberNo) {
		Map<String, Integer> params = new HashMap<>();
		params.put("itNo", itNo);
		params.put("memberNo", memberNo);
		return sqlSession.insert("itMapper.insertBookmark", params);
	}
	
	/**
	 * 북마크 삭제
	 */
	public int deleteBookmark(SqlSessionTemplate sqlSession, int itNo, int memberNo) {
		Map<String, Integer> params = new HashMap<>();
		params.put("itNo", itNo);
		params.put("memberNo", memberNo);
		return sqlSession.delete("itMapper.deleteBookmark", params);
	}
	
	/**
	 * 북마크 여부 확인
	 */
	public int isBookmarked(SqlSessionTemplate sqlSession, int itNo, int memberNo) {
		Map<String, Integer> params = new HashMap<>();
		params.put("itNo", itNo);
		params.put("memberNo", memberNo);
		return sqlSession.selectOne("itMapper.isBookmarked", params);
	}
	
	/**
	 * 특정 회원의 북마크 목록 조회
	 */
	public List<ItBbs> selectBookmarkList(SqlSessionTemplate sqlSession, int memberNo) {
		return sqlSession.selectList("itMapper.selectBookmarkList", memberNo);
	}
	
	/**
	 * 특정 뉴스의 북마크 수 조회
	 */
	public int getBookmarkCount(SqlSessionTemplate sqlSession, int itNo) {
		return sqlSession.selectOne("itMapper.getBookmarkCount", itNo);
	}
}