package com.itgoupgo.community.admin.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.admin.model.service.AdminService;
import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.common.template.XssDefencePolicy;
// 참고: PageInfo.java의 package를 따라 'com.itgoupgo.community.common.model.vo.PageInfo'로 가정합니다.
import com.itgoupgo.community.free.model.service.FreeService;
import com.itgoupgo.community.free.model.vo.FreeBbs;
import com.itgoupgo.community.info.model.service.InfoService;
import com.itgoupgo.community.info.model.vo.InfoBbs;
import com.itgoupgo.community.it.model.service.ItService;
import com.itgoupgo.community.it.model.vo.ItBbs;
import com.itgoupgo.community.knowledge.model.service.KnowledgeService;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeBbs;
import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.notice.model.service.NoticeService;
import com.itgoupgo.community.notice.model.vo.NoticeBbs;
import com.itgoupgo.community.reply.model.service.ReplyService;
import com.itgoupgo.community.reply.model.vo.Reply;
import com.itgoupgo.community.study.model.service.StudyService;
import com.itgoupgo.community.study.model.vo.StudyBbs;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {
	
	@Autowired
	private AdminService adminService;
    
    @Autowired
    private FreeService freeService;

    @Autowired
    private InfoService infoService;
    
    @Autowired
    private StudyService studyService;
    
    @Autowired
    private NoticeService noticeService;
    
    @Autowired
    private KnowledgeService knowledgeService;
    
    @Autowired
    private ItService itService;    
    
    @Autowired
    private ReplyService replyService;
    
    @GetMapping("/post")
    public String postManage() {
    	return "admin/postManage";
    }

    @GetMapping("/stats")
    public String statsPage() {
        return "admin/stats";
    }

    @GetMapping("/logout")
    public String logout() {
        return "admin/logout";
    }

    // ================= 회원 관련 기능 (기존 유지) =====================
    
    @GetMapping("/member")
    public String memberManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = adminService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<Member> memberList = adminService.selectMemberList(pageInfo);
        model.addAttribute("memberList", memberList);
        model.addAttribute("pageInfo", pageInfo);
        return "admin/memberManage";
    }

    @GetMapping("/memberDetail")
    public String memberDetail(@RequestParam("memberNo") int memberNo, Model model, HttpSession session) {
        Member member = adminService.selectMemberDetail(memberNo);
        if (member == null) {
            session.setAttribute("alertMsg", "해당 회원 정보가 존재하지 않습니다.");
            return "redirect:/admin/member";
        }
        model.addAttribute("member", member);
        return "admin/memberDetail";
    }

    @GetMapping("/delete")
    public String deleteMember(@RequestParam("memberId") String memberId, HttpSession session) {
        int result = adminService.deleteMemberAdmin(memberId);
        
        if ("admin".equalsIgnoreCase(memberId)) {
            session.setAttribute("alertMsg", "관리자는 삭제할 수 없습니다.");
            return "redirect:/admin/member";
        }
        
        session.setAttribute("alertMsg",
                result > 0 ? "회원 (" + memberId + ") 탈퇴 처리가 완료되었습니다." : "회원 탈퇴 처리 중 오류가 발생했습니다.");
        return "redirect:/admin/member";
    }

    @PostMapping("/deleteCheckMember")
    public String deleteCheckMember(@RequestParam(value = "memberNoList", required = false) List<Integer> memberNoList,
                                    HttpSession session) {
    	 	
        if (memberNoList == null || memberNoList.isEmpty()) {
            session.setAttribute("alertMsg", "선택된 회원이 없습니다.");
            return "redirect:/admin/member";
        }               

        if (memberNoList.contains(1)) {
            session.setAttribute("alertMsg", "관리자 계정은 삭제할 수 없습니다.");
            return "redirect:/admin/member";
        }
        
        int result = adminService.deleteCheckMember(memberNoList);
        if (result == memberNoList.size()) {
            session.setAttribute("alertMsg", result + "명의 회원이 성공적으로 일괄 탈퇴 처리되었습니다.");
        } else {
            session.setAttribute("alertMsg", "일괄 탈퇴 처리 중 일부 오류가 발생했습니다. (" + result + "명 처리됨)");
        }
        return "redirect:/admin/member";
    }

    @GetMapping("/searchMemberName")
    public String searchMemberName(@RequestParam("keyword") String memberName, Model model) {
        
        // XSS 방어 적용
        String safeMemberName = (memberName != null) ? XssDefencePolicy.defence(memberName) : "";
        
        // DB 조회 (안전한 값 사용)
        List<Member> searchList = adminService.searchMemberByName(safeMemberName);
        
        model.addAttribute("memberList", searchList);
        model.addAttribute("searchCondition", "searchMemberName");
        model.addAttribute("searchKeyword", safeMemberName); // ← 안전!
        
        return "admin/memberManage";
    }

    @GetMapping("/searchMemberId")
    public String searchMemberId(@RequestParam("keyword") String memberId, Model model) {
        
        // XSS 방어 적용
        String safeMemberId = (memberId != null) ? XssDefencePolicy.defence(memberId) : "";
        
        // DB 조회 (안전한 값 사용)
        Member m = adminService.searchMemberById(safeMemberId);
        
        List<Member> searchList = new ArrayList<>();
        if (m != null) searchList.add(m);
        
        model.addAttribute("memberList", searchList);
        model.addAttribute("searchCondition", "searchMemberId");
        model.addAttribute("searchKeyword", safeMemberId); // ← 안전!
        
        return "admin/memberManage";
    }

    // ================= 자유게시판 / 정보공유게시판 (기존 유지) =====================

    @GetMapping("/freeBbsManage")
    public String freeBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = freeService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<FreeBbs> freeBbsList = freeService.selectList(currentPage);
        model.addAttribute("freeBbsList", freeBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "자유 게시판");
        model.addAttribute("boardCode", "free");
        return "admin/freeBbsManage";
    }

    @GetMapping("/deleteFreeBbs")
    public String deleteFreeBbs(@RequestParam("bbsNo") int bbsNo, RedirectAttributes ra) {
        int result = freeService.deleteFreeBbs(bbsNo);
        ra.addFlashAttribute("message",
                result > 0 ? bbsNo + "번 게시글이 성공적으로 삭제(비활성화) 처리되었습니다." : "게시글 삭제 처리에 실패했습니다.");
        return "redirect:/admin/freeBbsManage";
    }

    @PostMapping("/deleteFreeBbsCheck")
    public String deleteFreeBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                     RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/freeBbsManage";
        }
        int result = freeService.deleteFreeBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 게시글이 성공적으로 일괄 삭제(비활성화) 처리되었습니다.");
        return "redirect:/admin/freeBbsManage";
    }

    @GetMapping("/infoBbsManage")
    public String infoBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = infoService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<InfoBbs> infoBbsList = infoService.selectList(currentPage);
        model.addAttribute("infoBbsList", infoBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "정보 공유 게시판");
        model.addAttribute("boardCode", "info");
        return "admin/infoBbsManage";
    }

    @GetMapping("/deleteInfoBbs")
    public String deleteInfoBbs(@RequestParam("infoNo") int infoNo, RedirectAttributes ra) {
        int result = infoService.deleteInfoBbs(infoNo);
        ra.addFlashAttribute("message",
                result > 0 ? infoNo + "번 게시글이 성공적으로 삭제(비활성화) 처리되었습니다." : "게시글 삭제 처리에 실패했습니다.");
        return "redirect:/admin/infoBbsManage";
    }

    @PostMapping("/deleteInfoBbsCheck")
    public String deleteInfoBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                     RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/infoBbsManage";
        }
        int result = infoService.deleteInfoBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 게시글이 성공적으로 일괄 삭제(비활성화) 처리되었습니다.");
        return "redirect:/admin/infoBbsManage";
    }
    
    // ==================== 📢 IT 뉴스 게시판 조회 기능 추가 ====================

    @GetMapping("/itBbsManage")
    public String itBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = itService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<ItBbs> itBbsList = itService.selectListAdmin(currentPage);
        model.addAttribute("itBbsList", itBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "IT 뉴스 게시판");
        model.addAttribute("boardCode", "it");
        return "admin/itBbsManage";
    }

    @GetMapping("/deleteItBbs")
    public String deleteItBbs(@RequestParam("itNo") int itNo, RedirectAttributes ra) {
        int result = itService.deleteItBbs(itNo);
        ra.addFlashAttribute("message",
                result > 0 ? itNo + "번 IT뉴스 게시글이 삭제되었습니다." : "IT뉴스 게시글 삭제 처리 중 오류가 발생했습니다.");
        return "redirect:/admin/itBbsManage";
    }

    @PostMapping("/deleteItBbsCheck")
    public String deleteItBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                   RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/itBbsManage";
        }
        int result = itService.deleteItBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 IT뉴스 게시글이 일괄 삭제되었습니다.");
        return "redirect:/admin/itBbsManage";
    }
    
    // ==================== 💡 지식 공유 게시판 조회 기능 추가 ====================

    @GetMapping("/knowledgeBbsManage")
    public String knowledgeBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        // ✅ KnowledgeService 사용 (admin-mapper 호출)
        int listCount = knowledgeService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<KnowledgeBbs> knowledgeBbsList = knowledgeService.selectList(currentPage);
        
        model.addAttribute("knowledgeBbsList", knowledgeBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "지식 공유 게시판");
        model.addAttribute("boardCode", "knowledge");
        
        return "admin/knowledgeBbsManage";
    }

    @GetMapping("/deleteKnowledgeBbs")
    public String deleteKnowledgeBbs(@RequestParam("knowledgeNo") int knowledgeNo, RedirectAttributes ra) {
        int result = knowledgeService.deleteKnowledgeBbs(knowledgeNo);
        ra.addFlashAttribute("message",
                result > 0 ? knowledgeNo + "번 지식공유 게시글이 삭제되었습니다." : "지식공유 게시글 삭제 처리 중 오류가 발생했습니다.");
        return "redirect:/admin/knowledgeBbsManage";
    }

    @PostMapping("/deleteKnowledgeBbsCheck")
    public String deleteKnowledgeBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                          RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/knowledgeBbsManage";
        }
        int result = knowledgeService.deleteKnowledgeBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 지식공유 게시글이 일괄 삭제되었습니다.");
        return "redirect:/admin/knowledgeBbsManage";
    }

    // ==================== 📚 스터디 게시판 조회 기능 추가 ====================

    @GetMapping("/studyBbsManage")
    public String studyBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = studyService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<StudyBbs> studyBbsList = studyService.selectList(currentPage);
        model.addAttribute("studyBbsList", studyBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "스터디 모집 게시판");
        model.addAttribute("boardCode", "study");
        return "admin/studyBbsManage";
    }
    
    @GetMapping("/deleteStudyBbs")
    public String deleteStudyBbs(@RequestParam("studyNo") int studyNo, RedirectAttributes ra) {
        int result = studyService.deleteStudyBbs(studyNo);
        ra.addFlashAttribute("message",
                result > 0 ? studyNo + "번 스터디모집 게시글이 삭제되었습니다." : "스터디 게시글 삭제 처리 중 오류가 발생했습니다.");
        return "redirect:/admin/studyBbsManage"; // URL 수정
    }

    @PostMapping("/deleteStudyBbsCheck")
    public String deleteStudyBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                      RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/studyBbsManage"; // URL 수정
        }
        int result = studyService.deleteStudyBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 스터디모집 게시글이 일괄 삭제되었습니다.");
        return "redirect:/admin/studyBbsManage"; // URL 수정
    }

    
    // ==================== 📣 공지사항 게시판 조회 기능 추가 ====================

    @GetMapping("/noticeBbsManage")
    public String noticeBbsManage(@RequestParam(value = "currentPage", defaultValue = "1") int currentPage, Model model) {
        int listCount = noticeService.selectListCount();
        Pagination pageInfo = adminService.getPagination(currentPage, listCount);
        List<NoticeBbs> noticeBbsList = noticeService.selectListForAdmin(currentPage);
        model.addAttribute("noticeBbsList", noticeBbsList);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("boardName", "공지사항 게시판");
        model.addAttribute("boardCode", "notice");
        return "admin/noticeBbsManage";
    }
    
    @GetMapping("/deleteNoticeBbs")
    public String deleteNoticeBbs(@RequestParam("noticeNo") int noticeNo, RedirectAttributes ra) {
        int result = noticeService.deleteNoticeBbs(noticeNo);
        ra.addFlashAttribute("message",
                result > 0 ? noticeNo + "번 공지사항이 삭제되었습니다." : "공지사항 삭제 처리 중 오류가 발생했습니다.");
        return "redirect:/admin/noticeBbsManage"; // URL 수정
    }

    @PostMapping("/deleteNoticeBbsCheck")
    public String deleteNoticeBbsCheck(@RequestParam(value = "bbsNoList", required = false) List<Integer> bbsNoList,
                                       RedirectAttributes ra) {
        if (bbsNoList == null || bbsNoList.isEmpty()) {
            ra.addFlashAttribute("message", "선택된 게시글이 없습니다.");
            return "redirect:/admin/noticeBbsManage"; // URL 수정
        }
        int result = noticeService.deleteNoticeBbsCheck(bbsNoList);
        ra.addFlashAttribute("message", "총 " + result + "건의 공지사항이 일괄 삭제되었습니다.");
        return "redirect:/admin/noticeBbsManage"; // URL 수정
    }
    
    /**
     * 관리자 메인 페이지 (통계/대시보드) 조회
     * URL: /admin 또는 /admin/
     */
    @GetMapping({"/", ""}) // @RequestMapping("/admin")에 따라 /admin/ 또는 /admin
    public String adminStats(Model model) {
        try {
            // 1. 총 회원 수 조회
            long totalMemberCount = adminService.getTotalMemberCount(); 
            
            // 2. 총 게시글 수 조회 (모든 게시판 통합)
            long totalPostCount = adminService.getTotalPostCount();
            
            // 3. 좋아요 많은 게시글 TOP 5 조회
            List<Map<String, Object>> topLikePosts = adminService.getTopLikePosts();
            
            // 4. 댓글 많은 게시글 TOP 5 조회
            List<Map<String, Object>> topReplyPosts = adminService.getTopReplyPosts();

            // ✅ Service에서 가져온 데이터에 BOARD_TYPE, POST_NO가 없을 경우를 대비한 데이터 가공
            // Service의 Map에 이미 BOARD_TYPE과 POST_NO가 포함되어 있다면 이 부분은 생략 가능
            topLikePosts = processPostData(topLikePosts);
            topReplyPosts = processPostData(topReplyPosts);

            model.addAttribute("totalMemberCount", totalMemberCount);
            model.addAttribute("totalPostCount", totalPostCount);
            model.addAttribute("topLikePosts", topLikePosts);
            model.addAttribute("topReplyPosts", topReplyPosts);

        } catch (Exception e) {
            e.printStackTrace();
            // 에러 발생 시 데이터가 없더라도 JSP가 렌더링되도록 빈 값 전달
            model.addAttribute("totalMemberCount", 0L);
            model.addAttribute("totalPostCount", 0L);
            model.addAttribute("topLikePosts", new ArrayList<Map<String, Object>>());
            model.addAttribute("topReplyPosts", new ArrayList<Map<String, Object>>());
        }

        return "admin/admin"; 
    }
    
    /**
     * Service에서 반환된 게시글 데이터를 JSP에서 사용 가능한 형태로 가공
     * Map에 BOARD_TYPE과 POST_NO가 없을 경우 추가하는 헬퍼 메서드
     */
    private List<Map<String, Object>> processPostData(List<Map<String, Object>> postList) {
        if (postList == null || postList.isEmpty()) {
            return postList;
        }
        
        for (Map<String, Object> post : postList) {
            // ✅ Service에서 이미 BOARD_TYPE을 제공하고 있다면 이 부분 생략
            // 만약 Service에서 BBS_CODE나 다른 이름으로 제공한다면 변환
            if (!post.containsKey("BOARD_TYPE") && post.containsKey("BBS_CODE")) {
                post.put("BOARD_TYPE", post.get("BBS_CODE"));
            }
            
            // ✅ Service에서 이미 POST_NO를 제공하고 있다면 이 부분 생략
            // 게시판별로 다른 컬럼명을 사용할 경우 통합
            if (!post.containsKey("POST_NO")) {
                // 각 게시판의 PK 컬럼명에 맞춰 POST_NO 설정
                if (post.containsKey("FREE_NO")) {
                    post.put("POST_NO", post.get("FREE_NO"));
                } else if (post.containsKey("INFO_NO")) {
                    post.put("POST_NO", post.get("INFO_NO"));
                } else if (post.containsKey("IT_NO")) {
                    post.put("POST_NO", post.get("IT_NO"));
                } else if (post.containsKey("KNOWLEDGE_NO")) {
                    post.put("POST_NO", post.get("KNOWLEDGE_NO"));
                } else if (post.containsKey("STUDY_NO")) {
                    post.put("POST_NO", post.get("STUDY_NO"));
                } else if (post.containsKey("NOTICE_NO")) {
                    post.put("POST_NO", post.get("NOTICE_NO"));
                }
            }
        }
        
        return postList;
    }


	 // ==========================================================
	 // 1. 전체 댓글 목록 조회 및 페이징 (GET: /reply/all)
	 // ==========================================================
	 @GetMapping("/reply/all")
	 public String replyAll(@RequestParam(value = "cp", required = false, defaultValue = "1") int currentPage,
	                        Model model) {
	     
	     // 1. 전체 댓글 수 조회
	     int totalCount = replyService.selectTotalListCount();
	     
	     // 2. Pagination 객체 생성 (기존 getPagination 메서드 사용)
	     Pagination pageInfo = adminService.getPagination(currentPage, totalCount);
	     
	     // 3. 댓글 목록 조회
	     List<Reply> replyList = replyService.selectAllReplyList(pageInfo); 
	
	     // 4. Model에 데이터 담기
	     model.addAttribute("pageInfo", pageInfo);
	     model.addAttribute("replyList", replyList);
	     model.addAttribute("boardType", "all");
	     model.addAttribute("boardName", "통합"); 
	     
	     return "admin/replyAll"; 
	 }
	
	 // ==========================================================
	 // 2. 특정 게시판 댓글 목록 조회 및 페이징 (GET: /reply/{boardType})
	 // ==========================================================
	 @GetMapping("/reply/{boardType}")
	 public String replyManageByType(@PathVariable("boardType") String boardType, 
	                           @RequestParam(value = "cp", required = false, defaultValue = "1") int currentPage, 
	                           Model model) {
	     
	     String boardName = getBoardName(boardType); 
	     
	     // 1. 특정 게시판의 전체 댓글 수 조회
	     int totalCount = replyService.selectListCount(boardType);
	     
	     // 2. Pagination 객체 생성 (기존 getPagination 메서드 사용)
	     Pagination pageInfo = adminService.getPagination(currentPage, totalCount);
	     
	     // 3. 댓글 목록 조회
	     List<Reply> replyList = replyService.selectReplyList(boardType, pageInfo); 
	
	     // 4. Model에 데이터 담기
	     model.addAttribute("boardType", boardType);
	     model.addAttribute("boardName", boardName);
	     model.addAttribute("pageInfo", pageInfo);
	     model.addAttribute("replyList", replyList);
	     
	     return "admin/reply" + getReplyViewSuffix(boardType) + "BbsManage";
	 }
	
	// 3. 댓글 일괄 삭제 처리 (POST: /reply/deleteCheck)
	// ==========================================================
	// **메서드명은 기존 요청을 처리한다는 의미로 deleteReplyCheck를 유지**
	@PostMapping("/reply/deleteCheck") 
	public String deleteReplyCheck(
	        @RequestParam(value = "replyDataList", required = false) List<String> replyDataList,
	        @RequestParam(value = "redirectBoardType", defaultValue = "all") String redirectBoardType,
	        @RequestParam(value = "cp", defaultValue = "1") int currentPage,
	        HttpSession session) {

	    String alertMsg = null;
	    
	    // 1. 게시판 타입별로 삭제할 댓글 번호 리스트를 그룹화하는 Map 생성
	    Map<String, List<Integer>> groupedReplyNos = new HashMap<>();

	    if (replyDataList != null && !replyDataList.isEmpty()) {
	        for (String replyData : replyDataList) {
	            if (replyData != null && !replyData.isEmpty()) {
	                try {
	                    // replyData 예시: "free:10", "info:5"
	                    String[] parts = replyData.split(":"); // JSP에서 ':'로 구분하도록 수정했음
	                    String currentBoardType = parts[0];
	                    int replyNo = Integer.parseInt(parts[1]);

	                    groupedReplyNos.putIfAbsent(currentBoardType, new ArrayList<>());
	                    groupedReplyNos.get(currentBoardType).add(replyNo);

	                } catch (Exception e) {
	                    System.err.println("댓글 데이터 파싱 오류: " + replyData);
	                }
	            }
	        }
	    }

	    if (groupedReplyNos.isEmpty()) {
	        alertMsg = "선택된 댓글이 없어 일괄 삭제를 진행할 수 없습니다.";
	    } else {
	        try {
	            // 🚨 핵심: Service의 batchDeleteReply 메서드 호출
	            int totalDeleted = replyService.batchDeleteReply(groupedReplyNos);
	            
	            if (totalDeleted > 0) {
	            	alertMsg = "총 " + totalDeleted + "개의 댓글이 일괄 삭제되었습니다.";
	            } else {
	            	alertMsg = "일괄 삭제에 실패했습니다. (DB 작업 오류)";
	            }
	        } catch (Exception e) {
	            System.err.println("댓글 일괄 삭제 중 DB 오류: " + e.getMessage());
	            alertMsg = "댓글 일괄 삭제 중 시스템 오류가 발생했습니다.";
	        }
	    }
	    
	    session.setAttribute("alertMsg", alertMsg);
	 // redirectBoardType이 'all'이면 통합 댓글 관리로, 아니면 해당 게시판 댓글 관리로 리다이렉트
	    if ("all".equals(redirectBoardType)) {
	        return "redirect:/admin/reply/all?cp=" + currentPage;
	    } else {
	        return "redirect:/admin/reply/" + redirectBoardType + "?cp=" + currentPage;
	    }
	}
	
	// ==========================================================
	// 4. 단일 댓글 삭제 (GET: /reply/deleteOne)
	// ==========================================================
	// 🚨 매핑과 파라미터 이름을 JSP에 맞춰 통일했습니다.
	// 단일 댓글 삭제 (GET: /reply/deleteOne)
	// 단일 댓글 삭제 (GET: /reply/deleteOne)
	@GetMapping("/reply/deleteOne") 
	public String deleteReply(@RequestParam("boardType") String boardType,
	                          @RequestParam(value = "replyNo", required = false) String replyNoStr,
	                          @RequestParam(value = "cp", defaultValue = "1") int currentPage,
	                          @RequestParam(value = "redirectTo", required = false) String redirectTo,
	                          HttpSession session) {  // ✅ HttpSession 추가

	    String alertMsg;  // ✅ alertMsg로 변수명 변경
	    
	    // replyNo 검증
	    if (replyNoStr == null || replyNoStr.trim().isEmpty()) {
	        alertMsg = "댓글 번호가 유효하지 않습니다.";
	        session.setAttribute("alertMsg", alertMsg);  // ✅ 세션에 저장
	        
	        if ("all".equals(redirectTo)) {
	            return "redirect:/admin/reply/all?cp=" + currentPage;
	        } else {
	            return "redirect:/admin/reply/" + boardType + "?cp=" + currentPage;
	        }
	    }
	    
	    try {
	        int replyNo = Integer.parseInt(replyNoStr.trim());
	        
	        // 댓글 삭제 서비스 호출
	        int result = replyService.deleteReply(boardType, replyNo);
	        alertMsg = result > 0 ? "댓글이 삭제되었습니다." : "댓글 삭제에 실패했습니다. (DB 오류)";
	        
	    } catch (NumberFormatException e) {
	        alertMsg = "댓글 번호 형식이 올바르지 않습니다.";
	    }
	    
	    session.setAttribute("alertMsg", alertMsg);  // ✅ 세션에 저장

	    // 삭제 후 리다이렉트 경로 결정
	    if ("all".equals(redirectTo)) {
	        return "redirect:/admin/reply/all?cp=" + currentPage;
	    } else {
	        return "redirect:/admin/reply/" + boardType + "?cp=" + currentPage;
	    }
	}
	
	 // ==========================================================
	 // 5. 헬퍼 메서드
	 // ==========================================================
	 private String getBoardName(String boardType) {
	     switch (boardType) {
	         case "free": return "자유게시판";
	         case "info": return "정보게시판";
	         case "knowledge": return "지식나눔게시판";
	         case "study": return "스터디게시판";
	         default: return "전체 게시판";
	     }
	 }
	
	 private String getReplyViewSuffix(String boardType) {
	     // boardType을 첫 글자만 대문자로 변환 (예: free -> Free)
	     return boardType.substring(0, 1).toUpperCase() + boardType.substring(1);
	 }
}