package com.itgoupgo.community.notice.model.service;

import java.util.List;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.notice.model.dao.NoticeDao;
import com.itgoupgo.community.notice.model.vo.NoticeBbs;

/**
 * 공지사항 Service Layer
 * 비즈니스 로직을 처리하고 트랜잭션을 관리합니다.
 */
@Service
public class NoticeService {
	
	@Autowired
	private SqlSessionTemplate sqlSession;
	
	@Autowired
	private NoticeDao noticeDao;

    private static final int BOARD_LIMIT = 10; 
	
	/**
	 * 전체 게시글 개수 조회
	 * @return 전체 게시글 수
	 */
	public int selectListCount() {
		return noticeDao.selectListCount(sqlSession);
	}
	
	/**
	 * 게시글 목록 조회 (페이징 적용)
	 * @param currentPage 현재 페이지 번호
	 * @return 현재 페이지에 해당하는 게시글 목록
	 */
	public List<NoticeBbs> selectList(int currentPage) {
        int offset = (currentPage - 1) * BOARD_LIMIT;
        RowBounds rowBounds = new RowBounds(offset, BOARD_LIMIT);
        
		return noticeDao.selectList(sqlSession, rowBounds);
	}
	
	public List<NoticeBbs> selectListForAdmin(int currentPage) {
        int offset = (currentPage - 1) * BOARD_LIMIT;
        RowBounds rowBounds = new RowBounds(offset, BOARD_LIMIT);
        
		return noticeDao.selectListForAdmin(sqlSession, rowBounds);
	}
	
	/**
	 * 메인 페이지용 공지사항 최신 3개 조회
	 * @return 최신 공지사항 3개
	 */
	public List<NoticeBbs> selectMainNoticeList() {
		RowBounds rowBounds = new RowBounds(0, 3);
		return noticeDao.selectList(sqlSession, rowBounds);
	}

    /**
     * 게시글 상세 조회 및 조회수 증가 처리 (트랜잭션 적용)
     * @param noticeNo 조회할 게시글 번호
     * @return 조회된 NoticeBbs 객체
     */
    @Transactional
    public NoticeBbs selectNoticeBbs(int noticeNo) {
        
        // 1. 조회수 증가
        int result = noticeDao.increaseNoticeBbsCount(sqlSession, noticeNo);
        
        NoticeBbs notice = null;
        
        // 2. 조회수 증가 성공 시 게시글 조회
        if(result > 0) {
        	notice = noticeDao.selectNoticeBbs(sqlSession, noticeNo);
        }
        
        return notice;
    }
    
    /**
     * 게시글 조회 (수정용 - 조회수 증가 없음)
     * @param noticeNo 조회할 게시글 번호
     * @return 조회된 NoticeBbs 객체
     */
    public NoticeBbs selectNoticeBbsForEdit(int noticeNo) {
        return noticeDao.selectNoticeBbs(sqlSession, noticeNo);
    }

    /**
     * 새로운 게시글 등록 (트랜잭션 적용)
     * @param notice 등록할 NoticeBbs 객체
     * @return 처리된 행의 수
     */
    @Transactional
    public int insertNoticeBbs(NoticeBbs notice) {
        return noticeDao.insertNoticeBbs(sqlSession, notice);
    }
    
    /**
     * 게시글 수정 (트랜잭션 적용)
     * @param notice 수정할 NoticeBbs 객체
     * @return 처리된 행의 수
     */
    @Transactional
    public int updateNoticeBbs(NoticeBbs notice) {
        return noticeDao.updateNoticeBbs(sqlSession, notice);
    }
    
    /**
     * 게시글 삭제 (삭제 상태 업데이트) (트랜잭션 적용)
     * @param noticeNo 삭제할 게시글 번호
     * @return 처리된 행의 수
     */
    @Transactional
    public int deleteNoticeBbs(int noticeNo) {
        return noticeDao.deleteNoticeBbs(sqlSession, noticeNo);
    }
    
    /**
     * 여러 게시글 일괄 삭제 (관리자 기능)
     * @param bbsNoList 삭제할 게시글 번호 리스트
     * @return 처리된 행의 수
     */
    @Transactional
    public int deleteNoticeBbsCheck(List<Integer> bbsNoList) {
        return noticeDao.deleteNoticeBbsCheck(sqlSession, bbsNoList);
    }
}