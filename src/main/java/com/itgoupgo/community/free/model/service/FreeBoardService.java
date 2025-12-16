package com.itgoupgo.community.free.model.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.free.model.dao.FreeBoardDao;
import com.itgoupgo.community.free.model.vo.FreeBoard;
import com.itgoupgo.community.free.model.vo.FreeBoardReply;
import com.itgoupgo.community.main.model.vo.RecentPost;
import java.util.HashMap;

@Service
public class FreeBoardService {

	@Autowired
	private FreeBoardDao boardDao;
	
	private static final int BOARD_LIMIT = 10;	// 한 페이지당 게시글 수
	private static final int PAGE_LIMIT = 10;	// 페이지바에 보여질 페이지 수
	
	// 자유게시글 총 개수 조회
	public Pagination getPageInfo(int currentPage) {
		int listCount = boardDao.getListCount();
		// 생성자를 직접 사용 (deprecated 경고 없음)
		return new Pagination(currentPage, listCount, PAGE_LIMIT, BOARD_LIMIT);
	}
	
	// 자유게시글 여러행 조회
	public List<FreeBoard> selectFreeBoardList(Pagination pi) {
		return boardDao.selectFreeBoardList(pi);
	}

	// 검색된 게시글의 갯수를 조회
    public int getSearchCount(HashMap<String, String> map) {
		return boardDao.getSearchCount(map);
    }

	public Pagination getPageInfo(int currentPage, HashMap<String, String> map) {
		int searchCount = boardDao.getSearchCount(map);
		// 생성자를 직접 사용 (deprecated 경고 없음)
		return new Pagination(currentPage, searchCount, PAGE_LIMIT, BOARD_LIMIT);
	}

	// 검색 결과 페이징 적용한 목록 조회
	public List<FreeBoard> selectSearchList(int currentPage, HashMap<String, String> map) {
		Pagination pi = getPageInfo(currentPage, map);
		// DAO 메서드는 HashMap<String, Object> 타입을 기대하므로 변환
		HashMap<String, Object> paramMap = new HashMap<>();
		paramMap.putAll(map);
		return boardDao.selectSearchList(paramMap, pi);
	}

	// 자유게시글 등록 
    public int insertFreeBoard(FreeBoard fb) {
		int result = boardDao.insertFreeBoard(fb);
		return result;
    }

	// 자유게시글 상세조회 (조회수증가 + 게시글조회)
	@Transactional
	public FreeBoard selectFreeBoard(int freeNo) {
		boardDao.increaseCount(freeNo);
		FreeBoard fb = boardDao.selectFreeBoard(freeNo);
		return fb;
	}

	public int updateFreeBoard(FreeBoard fb) {
		return boardDao.updateFreeBoard(fb);
	}

	@Transactional
	public int deleteFreeBoard(int freeNo) {
	    // 1. 먼저 해당 게시글의 모든 댓글 상태를 'Y'로 변경
	    boardDao.deleteReplyByFreeNo(freeNo);
	    
	    // 2. 게시글 삭제 상태를 'Y'로 변경
	    return boardDao.deleteFreeBoard(freeNo);
	}

	public List<FreeBoardReply> selectReplyList(int freeNo) {
		return boardDao.selectReplyList(freeNo);
	}

    public int insertReply(FreeBoardReply reply) {
		return boardDao.insertReply(reply);
    }

	// 좋아요/싫어요 서비스
	public int selectLikeCount(int freeNo) {
		return boardDao.selectLikeCount(freeNo);
	}

	public int selectDislikeCount(int freeNo) {
		return boardDao.selectDislikeCount(freeNo);
	}

	public int selectUserLike(int freeNo, int memberNo) {
		return boardDao.selectUserLike(freeNo, memberNo);
	}

	public int selectUserDislike(int freeNo, int memberNo) {
		return boardDao.selectUserDislike(freeNo, memberNo);
	}

	public int insertLike(int freeNo, int memberNo) {
		return boardDao.insertLike(freeNo, memberNo);
	}

	public int deleteLike(int freeNo, int memberNo) {
		return boardDao.deleteLike(freeNo, memberNo);
	}

	public int insertDislike(int freeNo, int memberNo) {
		return boardDao.insertDislike(freeNo, memberNo);
	}

	public int deleteDislike(int freeNo, int memberNo) {
		return boardDao.deleteDislike(freeNo, memberNo);
	}

    public int updateReply(int freeReplyNo, int memberNo, String freeReplyContent) {
		return boardDao.updateReply(freeReplyNo, memberNo, freeReplyContent);
    }
    
    public int deleteReply(int freeReplyNo, int memberNo) {
		return boardDao.deleteReply(freeReplyNo, memberNo);
    }

    // 오늘의 인기글 상위 5개 조회
    public List<FreeBoard> selectHotFreeBoardToday() {
        return boardDao.selectHotFreeBoardToday();
    }

    // 모든 게시판의 오늘의 인기글 상위 5개 조회
    public List<RecentPost> selectHotPostsAllBoardsToday() {
        return boardDao.selectHotPostsAllBoardsToday();
    }

    // 모든 게시판의 최신글 10개 조회 (공지사항 제외)
    public List<RecentPost> selectRecentPostList() {
        return boardDao.selectRecentPostList();
    }

}