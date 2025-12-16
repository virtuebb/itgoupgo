package com.itgoupgo.community.it.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.it.model.service.ItService;
import com.itgoupgo.community.it.model.vo.ItBbs;
import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/it")
public class ItController {

    @Autowired
    private ItService itService;
    
    /**
     * 1. IT 뉴스 목록 조회 (DB에서 가져오기)
     * URL: /community/it/list
     */
    @GetMapping("/list")
    public String selectItNewsList(@RequestParam(value = "cpage", defaultValue = "1") int currentPage,
                                   Model model,
                                   HttpSession session) {
        
        // 1. 전체 게시글 수 조회
        int listCount = itService.selectListCount();
        
        // 2. 페이징 정보 생성 (한 페이지 10개, 페이징바 5개)
        Pagination pageInfo = new Pagination(currentPage, listCount, 5, 10);
        
        // 3. 현재 페이지의 게시글 목록 조회
        List<ItBbs> list = itService.selectList(currentPage);
        
        // 4. 로그인한 사용자 정보 (관리자 판별용)
        Member loginUser = (Member) session.getAttribute("loginUser");
        boolean isAdmin = (loginUser != null && "admin".equalsIgnoreCase(loginUser.getMemberId()));
        
        model.addAttribute("list", list);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("isAdmin", isAdmin);
        
        return "it/itListView";
    }

    /**
     * 2. IT 뉴스 상세 조회 (조회수 증가)
     * URL: /community/it/detail?no=123
     */
    @GetMapping("/detail")
    public String selectItNewsDetail(@RequestParam("no") int itNo, Model model, HttpSession session) {
        
        ItBbs itDetail = itService.selectItBbs(itNo);
        if (itDetail == null) {
            model.addAttribute("errorMsg", "존재하지 않는 뉴스입니다.");
            return "common/errorPage";
        }

        // 로그인 여부 전달
        Member loginUser = (Member) session.getAttribute("loginUser");
        model.addAttribute("isLogin", loginUser != null);
        
        int bookmarkCount = itService.getBookmarkCount(itNo);
        boolean isBookmarked = false;
        
        if (loginUser != null) {
            // 로그인한 사용자일 경우, 북마크 여부를 확인합니다.
            isBookmarked = itService.isBookmarked(itNo, loginUser.getMemberNo());
        }

        model.addAttribute("isBookmarked", isBookmarked); // JSP에 전달
        model.addAttribute("bookmarkCount", bookmarkCount); // JSP에 전달
        
        
        model.addAttribute("itDetail", itDetail);
        return "it/itNewsDetailView";
    }

    /**
     * 3. 크롤링 실행 및 DB 저장 (관리자 전용)
     * URL: /community/it/crawl
     */
    @GetMapping("/crawl")
    public String crawlAndSaveNews(HttpSession session, RedirectAttributes ra) {
        
        System.out.println("========== /it/crawl 호출됨 ==========");
        
        // 관리자 체크
        Member loginUser = (Member) session.getAttribute("loginUser");
        System.out.println("로그인 사용자: " + (loginUser != null ? loginUser.getMemberId() : "없음"));
        
        if (loginUser == null || !"admin".equalsIgnoreCase(loginUser.getMemberId())) {
            System.out.println("권한 없음 - 관리자가 아님");
            ra.addFlashAttribute("alertMsg", "관리자만 크롤링을 실행할 수 있습니다.");
            return "redirect:/it/list";
        }
        
        System.out.println("관리자 확인 완료 - 크롤링 시작");
        
        // 크롤링 실행 및 DB 저장
        int savedCount = itService.crawlAndSaveNews();
        
        System.out.println("크롤링 결과: " + savedCount + "개 저장됨");
        
        ra.addFlashAttribute("alertMsg", savedCount + "개의 IT 뉴스가 등록되었습니다.");
        return "redirect:/it/list";
    }
    
    // ========== 북마크 관련 기능 ==========
    
    /**
     * 4. 북마크 토글 (추가/삭제)
     * URL: /community/it/bookmark?no=123
     */
    @GetMapping("/bookmark")
    public String toggleBookmark(@RequestParam("no") int itNo,
                                 @RequestParam(value = "redirect", defaultValue = "list") String redirect,
                                 HttpSession session,
                                 RedirectAttributes ra) {            
    	
    	System.out.println("==== [북마크 호출됨] ====");
        System.out.println("세션 ID: " + session.getId());
        System.out.println("loginUser: " + session.getAttribute("loginUser"));

        Member loginUser = (Member) session.getAttribute("loginUser");

        if (loginUser == null) {
            System.out.println("로그인 안 되어 있음!");
            ra.addFlashAttribute("alertMsg", "로그인 후 북마크를 사용할 수 있습니다.");
            return "redirect:/member/login";
        }
        
        try {
            // 북마크 토글
            boolean isAdded = itService.toggleBookmark(itNo, loginUser.getMemberNo());
            
            if (isAdded) {
                ra.addFlashAttribute("alertMsg", "북마크에 추가되었습니다.");
            } else {
                ra.addFlashAttribute("alertMsg", "북마크가 해제되었습니다.");
            }
        } catch (Exception e) {
            System.err.println("북마크 처리 오류: " + e.getMessage());
            e.printStackTrace();
            ra.addFlashAttribute("alertMsg", "북마크 처리 중 오류가 발생했습니다.");
        }
        
        // 리다이렉트 경로 결정
        if ("detail".equals(redirect)) {
            return "redirect:/it/detail?no=" + itNo;
        } else {
            return "redirect:/it/list";
        }
    }
    
    /**
     * 5. 내 북마크 목록 조회
     * URL: /community/it/myBookmarks
     */
    @GetMapping("/myBookmarks")
    public String myBookmarks(HttpSession session, Model model, RedirectAttributes ra) {
        
        // 로그인 체크
        Member loginUser = (Member) session.getAttribute("loginUser");
        
        if (loginUser == null) {
            ra.addFlashAttribute("alertMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/member/login";
        }
        
        try {
            // 내 북마크 목록 조회
            List<ItBbs> bookmarkList = itService.getBookmarkList(loginUser.getMemberNo());
            
            model.addAttribute("bookmarkList", bookmarkList);
            model.addAttribute("isAdmin", "admin".equalsIgnoreCase(loginUser.getMemberId()));
            
            return "it/itBookmarkList";
        } catch (Exception e) {
            System.err.println("북마크 목록 조회 오류: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMsg", "북마크 목록을 불러오는 중 오류가 발생했습니다.");
            return "common/errorPage";
        }
    }
}