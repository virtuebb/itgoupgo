package com.itgoupgo.community.notice.model.dao;

import java.util.List;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.notice.model.vo.NoticeBbs;

/**
 * 공지사항 게시판 Data Access Object (DAO)
 * MyBatis를 이용해 DB에 직접 접근하여 CRUD 작업을 수행합니다.
 */
@Repository
public class NoticeDao {

	/**
	 * 전체 게시글 개수 조회 (페이징용, 삭제되지 않은 것만)
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @return 전체 게시글 수
	 */
	public int selectListCount(SqlSessionTemplate sqlSession) {
		return sqlSession.selectOne("noticeMapper.selectListCount");
	}

	/**
	 * 게시글 목록 조회 (페이징 적용, 삭제되지 않은 것만)
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param rowBounds 페이징 정보 (offset, limit)
	 * @return 게시글 목록
	 */
	public List<NoticeBbs> selectList(SqlSessionTemplate sqlSession, RowBounds rowBounds) {
		return sqlSession.selectList("noticeMapper.selectList", null, rowBounds);
	}
	
	public List<NoticeBbs> selectListForAdmin(SqlSessionTemplate sqlSession, RowBounds rowBounds) {
		return sqlSession.selectList("noticeMapper.selectListForAdmin", null, rowBounds);
	}
	
	
	/**
	 * 게시글 조회수 증가
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param noticeNo 조회할 게시글 번호
	 * @return 처리된 행의 수
	 */
	public int increaseNoticeBbsCount(SqlSessionTemplate sqlSession, int noticeNo) {
		return sqlSession.update("noticeMapper.increaseNoticeBbsCount", noticeNo);
	}
	
	/**
	 * 게시글 상세 조회
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param noticeNo 조회할 게시글 번호
	 * @return 조회된 NoticeBbs 객체
	 */
	public NoticeBbs selectNoticeBbs(SqlSessionTemplate sqlSession, int noticeNo) {
		return sqlSession.selectOne("noticeMapper.selectNoticeBbs", noticeNo);
	}

	/**
	 * 새로운 게시글 등록
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param notice 등록할 NoticeBbs 객체
	 * @return 처리된 행의 수
	 */
	public int insertNoticeBbs(SqlSessionTemplate sqlSession, NoticeBbs notice) {
		return sqlSession.insert("noticeMapper.insertNoticeBbs", notice);
	}
	
	/**
	 * 게시글 수정
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param notice 수정할 NoticeBbs 객체
	 * @return 처리된 행의 수
	 */
	public int updateNoticeBbs(SqlSessionTemplate sqlSession, NoticeBbs notice) {
		return sqlSession.update("noticeMapper.updateNoticeBbs", notice);
	}
	
	/**
	 * 게시글 삭제 (DELETE_STATUS 업데이트)
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param noticeNo 삭제할 게시글 번호
	 * @return 처리된 행의 수
	 */
	public int deleteNoticeBbs(SqlSessionTemplate sqlSession, int noticeNo) {
		return sqlSession.update("adminMapper.deleteNoticeBbs", noticeNo);
	}
	
	/**
	 * 여러 게시글 일괄 삭제 (관리자 기능)
	 * @param sqlSession MyBatis 쿼리 실행 객체
	 * @param bbsNoList 삭제할 게시글 번호 리스트
	 * @return 처리된 행의 수
	 */
	public int deleteNoticeBbsCheck(SqlSessionTemplate sqlSession, List<Integer> bbsNoList) {
		return sqlSession.update("adminMapper.deleteNoticeBbsCheck", bbsNoList);
    }
}