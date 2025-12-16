package com.itgoupgo.community.notice.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.notice.model.service.NoticeService;
import com.itgoupgo.community.notice.model.vo.NoticeBbs;

import jakarta.servlet.http.HttpSession;

@Controller
public class NoticeController {
    
    @Autowired
    private NoticeService noticeService;
    
    private static final int BOARD_LIMIT = 10;
    private static final int PAGE_LIMIT = 10;
    
    @GetMapping("/notice/list")
    public String noticeList(@RequestParam(value = "cpage", defaultValue = "1") int currentPage,
                            Model model,
                            HttpSession session) {
        
        int listCount = noticeService.selectListCount();
        
        // Pagination 클래스 사용
        Pagination pi = new Pagination(currentPage, listCount, PAGE_LIMIT, BOARD_LIMIT);
        
        List<NoticeBbs> noticeList = noticeService.selectList(currentPage);
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        
        // 디버깅용 로그
        System.out.println("============ Notice List Debug ============");
        System.out.println("loginUser: " + loginUser);
        if (loginUser != null) {
            System.out.println("memberStatus: " + loginUser.getMemberStatus());
        }
        
        model.addAttribute("noticeList", noticeList);
        model.addAttribute("listCount", listCount);
        model.addAttribute("pi", pi);
        
        // 페이징바를 위한 변수 설정
        model.addAttribute("isNoticeSearch", ""); // 검색 기능 없음
        Map<String, Object> queryParams = new HashMap<>();
        model.addAttribute("noticeSearchParams", queryParams);
        
        boolean isAdmin = false;
        if (loginUser != null && 
            ("ADMIN".equals(loginUser.getMemberStatus()) || "admin".equals(loginUser.getMemberId()))) {
            isAdmin = true;
        }
        model.addAttribute("isAdmin", isAdmin);
        System.out.println("isAdmin: " + isAdmin);
        System.out.println("==========================================");
        
        return "notice/noticeListView";
    }
    
    @GetMapping("/notice/detail")
    public String noticeDetail(@RequestParam("noticeNo") int noticeNo,
                              Model model,
                              HttpSession session) {
        
        NoticeBbs notice = noticeService.selectNoticeBbs(noticeNo);
        
        if (notice != null) {
            model.addAttribute("notice", notice);
            
            // 관리자 여부 확인 추가
            Member loginUser = (Member) session.getAttribute("loginUser");
            boolean isAdmin = false;
            if (loginUser != null && 
                ("ADMIN".equals(loginUser.getMemberStatus()) || "admin".equals(loginUser.getMemberId()))) {
                isAdmin = true;
            }
            model.addAttribute("isAdmin", isAdmin);
            
            return "notice/noticeDetailView";
        } else {
            model.addAttribute("errorMsg", "공지사항 조회에 실패했습니다.");
            return "common/errorPage";
        }
    }
    
    @GetMapping("/notice/write")
    public String noticeWriteForm(HttpSession session, Model model) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null || 
            (!"ADMIN".equals(loginUser.getMemberStatus()) && !"admin".equals(loginUser.getMemberId()))) {
            model.addAttribute("errorMsg", "관리자만 접근 가능합니다.");
            return "common/errorPage";
        }
        
        return "notice/noticeEnrollForm";
    }
    
    @PostMapping("/notice/insert")
    public String insertNotice(NoticeBbs notice, 
                              HttpSession session, 
                              RedirectAttributes redirectAttributes,
                              Model model) {
        
        System.out.println("============ Notice Insert ============");
        System.out.println("notice: " + notice);
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null || 
            (!"ADMIN".equals(loginUser.getMemberStatus()) && !"admin".equals(loginUser.getMemberId()))) {
            model.addAttribute("errorMsg", "관리자만 접근 가능합니다.");
            return "common/errorPage";
        }
        
        int result = noticeService.insertNoticeBbs(notice);
        
        System.out.println("insert result: " + result);
        System.out.println("=======================================");
        
        if (result > 0) {
            redirectAttributes.addFlashAttribute("alertMsg", "공지사항이 등록되었습니다.");
            return "redirect:/notice/list";
        } else {
            model.addAttribute("errorMsg", "공지사항 등록에 실패했습니다.");
            return "common/errorPage";
        }
    }
    
    @GetMapping("/notice/edit")
    public String noticeEditForm(@RequestParam("noticeNo") int noticeNo,
                                 HttpSession session,
                                 Model model) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null || 
            (!"ADMIN".equals(loginUser.getMemberStatus()) && !"admin".equals(loginUser.getMemberId()))) {
            model.addAttribute("errorMsg", "관리자만 접근 가능합니다.");
            return "common/errorPage";
        }
        
        NoticeBbs notice = noticeService.selectNoticeBbsForEdit(noticeNo);
        
        if (notice != null) {
            model.addAttribute("notice", notice);
            return "notice/noticeEditForm";
        } else {
            model.addAttribute("errorMsg", "공지사항을 찾을 수 없습니다.");
            return "common/errorPage";
        }
    }
    
    @PostMapping("/notice/update")
    public String updateNotice(NoticeBbs notice,
                              HttpSession session,
                              RedirectAttributes redirectAttributes,
                              Model model) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null || 
            (!"ADMIN".equals(loginUser.getMemberStatus()) && !"admin".equals(loginUser.getMemberId()))) {
            model.addAttribute("errorMsg", "관리자만 접근 가능합니다.");
            return "common/errorPage";
        }
        
        int result = noticeService.updateNoticeBbs(notice);
        
        if (result > 0) {
            redirectAttributes.addFlashAttribute("alertMsg", "공지사항이 수정되었습니다.");
            return "redirect:/notice/detail?noticeNo=" + notice.getNoticeNo();
        } else {
            model.addAttribute("errorMsg", "공지사항 수정에 실패했습니다.");
            return "common/errorPage";
        }
    }
    
    @PostMapping("/notice/delete")
    @ResponseBody
    public Map<String, Object> deleteNotice(@RequestBody Map<String, Integer> requestData,
                                            HttpSession session) {
        
        Map<String, Object> response = new HashMap<>();
        
        System.out.println("============ Notice Delete ============");
        System.out.println("requestData: " + requestData);
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        System.out.println("loginUser: " + loginUser);
        
        // 이 부분을 수정!
        if (loginUser == null || 
            (!"ADMIN".equals(loginUser.getMemberStatus()) && !"admin".equals(loginUser.getMemberId()))) {
            response.put("success", false);
            response.put("message", "관리자만 삭제할 수 있습니다.");
            System.out.println("권한 없음");
            return response;
        }
        
        int noticeNo = requestData.get("noticeNo");
        System.out.println("noticeNo: " + noticeNo);
        
        int result = noticeService.deleteNoticeBbs(noticeNo);
        System.out.println("delete result: " + result);
        System.out.println("======================================");
        
        if (result > 0) {
            response.put("success", true);
            response.put("message", "공지사항이 삭제되었습니다.");
        } else {
            response.put("success", false);
            response.put("message", "공지사항 삭제에 실패했습니다.");
        }
        
        return response;
    }
}