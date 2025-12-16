package com.itgoupgo.community.free.model.service;

import java.util.List;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.free.model.dao.FreeDao;
import com.itgoupgo.community.free.model.vo.FreeBbs;

/**
 * 자유 게시판 Service Layer
 * 비즈니스 로직을 처리하고 트랜잭션을 관리합니다.
 */
@Service
public class FreeService {
	
	@Autowired
	private SqlSessionTemplate sqlSession; // MyBatis 쿼리 실행을 위한 SqlSessionTemplate
	
	@Autowired
	private FreeDao freeDao; // 데이터베이스 접근을 위한 DAO 주입

    // 게시글 목록 페이징 처리를 위한 상수 설정 (일반적으로 별도의 VO/클래스에서 관리됨)
    private static final int BOARD_LIMIT = 10; 
    
	
	/**
	 * 전체 게시글 개수 조회
	 * @return 전체 게시글 수
	 */
	public int selectListCount() {
		return freeDao.selectListCount(sqlSession);
	}
	
	/**
	 * 게시글 목록 조회 (페이징 적용)
	 * @param currentPage 현재 페이지 번호
	 * @return 현재 페이지에 해당하는 게시글 목록
	 */
	public List<FreeBbs> selectList(int currentPage) {
        // 페이징 처리를 위한 offset 계산
        int offset = (currentPage - 1) * BOARD_LIMIT;
        
        // RowBounds 객체 생성 (offset: 건너뛸 행 수, limit: 가져올 행 수)
        RowBounds rowBounds = new RowBounds(offset, BOARD_LIMIT);
        
		return freeDao.selectList(sqlSession, rowBounds);
	}

    /**
     * 게시글 상세 조회 및 조회수 증가 처리 (트랜잭션 적용)
     * 조회수 증가와 게시글 조회가 하나의 단위 작업으로 묶여야 함 (둘 중 하나라도 실패하면 롤백)
     * @param freeNo 조회할 게시글 번호
     * @return 조회된 FreeBbs 객체
     */
    @Transactional
    public FreeBbs selectFreeBbs(int freeNo) {
        
        // 1. 조회수 증가
        int result = freeDao.increaseFreeBbsCount(sqlSession, freeNo);
        
        FreeBbs f = null;
        
        // 2. 조회수 증가 성공 시 게시글 조회
        if(result > 0) {
            f = freeDao.selectFreeBbs(sqlSession, freeNo);
        }
        
        return f; // 게시글 조회 실패 시 (result == 0 또는 DB 오류) null 반환
    }

    /**
     * 새로운 게시글 등록 (트랜잭션 적용)
     * @param f 등록할 FreeBbs 객체
     * @return 처리된 행의 수
     */
    @Transactional
    public int insertFreeBbs(FreeBbs f) {
        return freeDao.insertFreeBbs(sqlSession, f);
    }
    
    /**
     * 게시글 삭제 (댓글도 함께 삭제)
     */
    @Transactional
    public int deleteFreeBbs(int freeNo) {
        // 1. 해당 게시글의 모든 댓글 삭제
        freeDao.deleteReplyByFreeNo(sqlSession, freeNo);
        
        // 2. 게시글 삭제
        return freeDao.deleteFreeBbs(sqlSession, freeNo);
    }
    
    @Transactional
    public int deleteFreeBbsCheck(List<Integer> bbsNoList) {
        return freeDao.deleteFreeBbsCheck(sqlSession, bbsNoList);
    }
    
}
