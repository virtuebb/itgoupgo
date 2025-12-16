package com.itgoupgo.community.main.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.ui.Model;

import com.itgoupgo.community.it.model.service.ItService;
import com.itgoupgo.community.it.model.vo.ItBbs;
import com.itgoupgo.community.notice.model.service.NoticeService;
import com.itgoupgo.community.notice.model.vo.NoticeBbs;
import com.itgoupgo.community.main.model.vo.RecentPost;
import com.itgoupgo.community.main.model.service.MainService;

@Controller
public class MainController {

    @Autowired
    private ItService itService;
    
    @Autowired
    private NoticeService noticeService;
    
    @Autowired
    private MainService mainService;

    @GetMapping(value = {"", "/", "/index"})
    public String main(Model model) {
        try {
            // IT 게시판의 최신 글(1페이지)을 모델에 담아 JSP에서 렌더링할 수 있도록 전달
            List<ItBbs> itList = itService.selectList(1);
            model.addAttribute("itList", itList);
            
            // 모든 게시판의 오늘의 인기글 상위 5개 추가 (자유, 스터디, 지식, 정보, IT뉴스)
            List<RecentPost> hotPosts = mainService.selectHotPostsAllBoardsToday();
            model.addAttribute("hotPosts", hotPosts);
            
            // 메인 페이지용 공지사항 최신 3개 추가
            List<NoticeBbs> mainNoticeList = noticeService.selectMainNoticeList();
            model.addAttribute("mainNoticeList", mainNoticeList);
            
            // 모든 게시판의 최신글 10개 추가
            List<RecentPost> recentPostList = mainService.selectRecentPostList();
            model.addAttribute("recentPostList", recentPostList);
        } catch (Exception e) {
            // 예외 발생 시 로그 출력 및 빈 리스트로 설정
            e.printStackTrace();
            System.err.println("메인 페이지 로드 중 오류 발생: " + e.getMessage());
            e.printStackTrace();
        }
        
        return "index";   // ViewResolver가 prefix/suffix 자동으로 추가
    }

    // 모든 게시판의 오늘의 인기글 목록 조회 (AJAX)
    @GetMapping("/main/hotPosts")
    @ResponseBody
    public List<RecentPost> getHotPosts() {
        List<RecentPost> hotPosts = mainService.selectHotPostsAllBoardsToday();
        return hotPosts;
    }
}