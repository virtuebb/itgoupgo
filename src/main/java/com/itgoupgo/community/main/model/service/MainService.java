package com.itgoupgo.community.main.model.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.itgoupgo.community.free.model.service.FreeBoardService;
import com.itgoupgo.community.main.model.vo.RecentPost;

/**
 * 메인 페이지 통합 서비스
 * 여러 게시판에서 최신글을 조회하는 로직을 통합 관리
 */
@Service
public class MainService {
    
    @Autowired
    private FreeBoardService freeBoardService;
    
    /**
     * 모든 게시판(공지사항 제외)에서 최신글 10개 조회
     * @return 최신글 목록 (RecentPost 객체 리스트)
     */
    public List<RecentPost> selectRecentPostList() {
        return freeBoardService.selectRecentPostList();
    }

    /**
     * 모든 게시판(공지사항 제외)의 오늘의 인기글 상위 5개 조회
     * @return 인기글 목록 (RecentPost 객체 리스트)
     */
    public List<RecentPost> selectHotPostsAllBoardsToday() {
        return freeBoardService.selectHotPostsAllBoardsToday();
    }
}
