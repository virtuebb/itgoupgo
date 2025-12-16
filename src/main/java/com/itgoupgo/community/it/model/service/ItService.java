package com.itgoupgo.community.it.model.service;

import java.util.List;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.it.model.crawler.NaverItNewsCrawler;
import com.itgoupgo.community.it.model.dao.ItDao;
import com.itgoupgo.community.it.model.vo.ItBbs;

@Service
public class ItService {
	
	@Autowired
	private SqlSessionTemplate sqlSession;
	
	@Autowired
	private ItDao itDao;

    private static final int BOARD_LIMIT = 10;
	
	/**
	 * 전체 게시글 개수 조회
	 */
	public int selectListCount() {
		return itDao.selectListCount(sqlSession);
	}
	
	/**
	 * 게시글 목록 조회 (페이징)
	 */
	public List<ItBbs> selectList(int currentPage) {
        int offset = (currentPage - 1) * BOARD_LIMIT;
        RowBounds rowBounds = new RowBounds(offset, BOARD_LIMIT);
		return itDao.selectList(sqlSession, rowBounds);
	}
	
	/**
	 * 게시글 목록 조회 - 관리자용(페이징)
	 */
	public List<ItBbs> selectListAdmin(int currentPage) {
        int offset = (currentPage - 1) * BOARD_LIMIT;
        RowBounds rowBounds = new RowBounds(offset, BOARD_LIMIT);
		return itDao.selectListAdmin(sqlSession, rowBounds);
	}

    /**
     * 게시글 상세 조회 및 조회수 증가
     */
    @Transactional
    public ItBbs selectItBbs(int itNo) {
        // 1. 조회수 증가
        int result = itDao.increaseItBbsCount(sqlSession, itNo);
        
        // 2. 조회수 증가 성공 시 게시글 조회
        if(result > 0) {
            return itDao.selectItBbs(sqlSession, itNo);
        }
        
        return null;
    }

    /**
     * 게시글 등록
     */
    @Transactional
    public int insertItBbs(ItBbs it) {
        return itDao.insertItBbs(sqlSession, it);
    }
    
    /**
     * 게시글 삭제 (상태 변경)
     */
    @Transactional
    public int deleteItBbs(int itNo) {
        return itDao.deleteItBbs(sqlSession, itNo);
    }
    
    /**
     * 게시글 일괄 삭제
     */
    @Transactional
    public int deleteItBbsCheck(List<Integer> bbsNoList) {
        return itDao.deleteItBbsCheck(sqlSession, bbsNoList);
    }
   
    /**
     * 크롤링 실행 및 DB 저장 (중복 체크 포함)
     */
    @Transactional
    public int crawlAndSaveNews() {
        NaverItNewsCrawler crawler = new NaverItNewsCrawler();
        List<ItBbs> crawledNews = crawler.crawlLatestNews();

        int savedCount = 0;
        
        for (ItBbs news : crawledNews) {
            // 중복 체크: 같은 제목이 이미 있는지 확인
            int duplicateCount = itDao.isDuplicateNews(sqlSession, news.getItTitle());
            
            if (duplicateCount == 0) {
                // 중복이 아니면 저장
                int result = itDao.insertItBbs(sqlSession, news);
                if (result > 0) {
                    savedCount++;
                }
            } else {
                System.out.println("중복 뉴스 스킵: " + news.getItTitle());
            }
        }

        return savedCount;
    }
    
    // ========== 북마크 관련 메서드 ==========
    
    /**
     * 북마크 토글 (추가/삭제)
     */
    @Transactional
    public boolean toggleBookmark(int itNo, int memberNo) {
        int isBookmarked = itDao.isBookmarked(sqlSession, itNo, memberNo);
        
        if (isBookmarked > 0) {
            // 이미 북마크되어 있으면 삭제
            itDao.deleteBookmark(sqlSession, itNo, memberNo);
            return false; // 북마크 해제
        } else {
            // 북마크되어 있지 않으면 추가
            itDao.insertBookmark(sqlSession, itNo, memberNo);
            return true; // 북마크 추가
        }
    }
    
    /**
     * 북마크 여부 확인
     */
    public boolean isBookmarked(int itNo, int memberNo) {
        return itDao.isBookmarked(sqlSession, itNo, memberNo) > 0;
    }
    
    /**
     * 특정 회원의 북마크 목록 조회
     */
    public List<ItBbs> getBookmarkList(int memberNo) {
        return itDao.selectBookmarkList(sqlSession, memberNo);
    }
    
    /**
     * 특정 뉴스의 북마크 수 조회
     */
    public int getBookmarkCount(int itNo) {
        return itDao.getBookmarkCount(sqlSession, itNo);
    }
}