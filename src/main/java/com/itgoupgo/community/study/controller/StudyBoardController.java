package com.itgoupgo.community.study.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.common.template.XssDefencePolicy;
import com.itgoupgo.community.study.model.service.StudyBoardService;
import com.itgoupgo.community.study.model.vo.StudyBoardBbs;
import com.itgoupgo.community.study.model.vo.StudyBoardReply;
import com.itgoupgo.community.member.model.vo.Member; // Member VO가 필요하므로 import

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/study")
public class StudyBoardController {

    @Autowired
    private StudyBoardService studyBoardService;
    
    // 🌟 [추가] InfoBoardController와 동일하게 상수로 페이지 및 게시글 제한 수를 정의
    private final static int BOARD_LIMIT = 10;
    private final static int PAGE_LIMIT = 5;
    
    /**
     * 게시글 목록 조회 (검색 및 필터링 포함)
     * /study/list
     */
    @GetMapping("/list")
    public String list(
        @RequestParam(value="cpage", defaultValue="1") int currentPage, 
        @RequestParam Map<String, Object> paramMap, // 🌟 InfoController와 동일하게 paramMap을 사용
        Model model) {
        
        // 1. Service/DAO에 전달할 검색 조건 Map 생성 (View에서 쓸 studySearchParams와 동일)
        // paramMap에는 cpage, studyCategory, searchType, searchKeyword 등이 모두 들어있습니다.
        Map<String, Object> condition = new HashMap<>();

        Map<String, Object> queryParams = new HashMap<>();
        
        boolean isFiltered = false; 
        
        String studyCategory = (String) paramMap.get("studyCategory"); 
        String searchType = (String) paramMap.get("searchType");
        String keyword = (String) paramMap.get("keyword"); 
        
        // ----------------------------------------------------
        // 1. Controller -> DAO/Service (DB 쿼리용 condition 맵 설정)
        //    : 실제 쿼리 필터링이 필요한 유효한 값만 담음.
        // ----------------------------------------------------
        // A. 카테고리 필터링 처리
        if (studyCategory != null && !studyCategory.isEmpty()) {
            condition.put("studyCategory", studyCategory);
            queryParams.put("studyCategory", studyCategory);
            isFiltered = true; // 카테고리 필터링 적용됨
        }
        
        // B. 제목/내용/작성자 검색 처리
        if (searchType != null && !searchType.isEmpty()) {
            // searchType은 키워드의 유무와 관계없이 View에 전달되어야 폼 상태를 유지할 수 있음
            queryParams.put("searchType", searchType); 
            isFiltered = true; // 검색 타입이 선택되었으므로 필터링 적용됨
            
            if (keyword != null && !keyword.isEmpty()) {
            	// 🌟 [수정] 검색 키워드에 XSS 방어 적용
                String safeKeyword = XssDefencePolicy.defence(keyword);
                
                condition.put("searchType", searchType);
                condition.put("searchKeyword", safeKeyword); // Mapper에서 사용하는 이름
                queryParams.put("keyword", safeKeyword);
                
            } else {
                 // 키워드는 비어있지만, searchType만 넘어온 경우 (예: '제목' 선택 후 빈칸 검색)
                 // View가 폼 상태를 유지할 수 있도록 빈 키워드를 명시적으로 넣어 페이징바에 포함되도록 함
                 queryParams.put("keyword", "");
            }
        }
        
        // 2. Service 호출 (listCount는 검색 조건 Map만 전달)
        int listCount = studyBoardService.selectBoardListCount(condition); 
        
        // [최종 방어 로직] 페이지 초과 요청 방지 및 강제 조정
        int maxPage = (int) Math.ceil((double) listCount / BOARD_LIMIT); 

        if (maxPage > 0 && currentPage > maxPage) {
            currentPage = maxPage;
        } 
        
        if (listCount == 0 && currentPage > 1) {
            currentPage = 1;
        }
        // 방어 로직 끝
        // 3. 페이징 처리
        Pagination pi = new Pagination(currentPage, listCount, PAGE_LIMIT, BOARD_LIMIT);
        
        
        List<StudyBoardBbs> list = studyBoardService.selectBoardList(pi, condition); 
        
        // 5. Model에 담아 View 전달
        model.addAttribute("pi", pi);
        model.addAttribute("list", list);
        
        // 🌟 View에서 검색 조건 유지를 위해 전달 (studyListView.jsp가 사용)
        model.addAttribute("studySearchParams", queryParams); 
        model.addAttribute("isStudySearch", isFiltered ?  "Y" : ""); 
        
        return "study/studyListView";
    }

    /**
     * 게시글 등록 폼으로 이동
     * /study/enrollForm
     */
    @GetMapping("/enrollForm")
    public String enrollForm(HttpSession session, RedirectAttributes ra, Model model) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        
        // 권한 체크 로직 (로그인 회원만 허용) - 이전 답변에서 제안된 로직입니다.
        if (loginUser == null) {
        	ra.addFlashAttribute("errorMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/study/list";
        }
        
        return "study/studyEnrollForm"; // studyEnrollForm.jsp
    }

    /**
     * 게시글 등록
     * /study/insert
     */
    @PostMapping("/insert")
    public String insertBoard(
            StudyBoardBbs sBbs,
            HttpSession session,
            RedirectAttributes ra) {

        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
        	ra.addFlashAttribute("errorMsg", "로그인이 필요합니다.");
            return "redirect:/study/list";
        }
        sBbs.setMemberNo(loginUser.getMemberNo()); // 작성자 회원 번호 설정

        // 서버 측 XSS 방어: 제목/내용 치환 ⬅️ 추가된 로직
        if (sBbs.getStudyTitle() != null) sBbs.setStudyTitle(XssDefencePolicy.defence(sBbs.getStudyTitle()));
        if (sBbs.getStudyContent() != null) sBbs.setStudyContent(XssDefencePolicy.defence(sBbs.getStudyContent()));
        
        // Service 호출
        boolean result = studyBoardService.insertStudyBbs(sBbs);

        if (result) {
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 등록되었습니다.");
            return "redirect:/study/list";
        } else {
            ra.addFlashAttribute("errorMsg", "게시글 등록에 실패했습니다.");
            return "redirect:/study/enrollForm";
        }
    }
    
    /**
     * 게시글 상세 조회
     * /study/detail?studyNo=X
     */
    @GetMapping("/detail")
    public String selectBoardDetail(
    		@RequestParam(value="studyNo") int studyNo, 
    		Model model) {
    	
    	StudyBoardBbs sBbs = studyBoardService.selectBoardBbs(studyNo);
    	
    	if(sBbs != null) {
    		model.addAttribute("sBbs", sBbs);
    		// 파일 기능은 없으므로 파일 목록은 전달하지 않음
    		return "study/studyDetailView"; // studyDetailView.jsp
    	} else {
    		model.addAttribute("errorMsg", "존재하지 않는 게시글이거나 삭제된 게시글입니다.");
    		return "common/errorPage"; // 에러 페이지로 이동
    	}
    }
    
    /**
     * 게시글 수정 폼으로 이동
     * /study/updateForm
     */
    @GetMapping("/updateForm")
    public String updateForm(
    		@RequestParam(value="studyNo") int studyNo, 
    		Model model,
            // 🌟 [추가] 세션 정보와 리다이렉트 메시지를 사용하기 위해 파라미터 추가
            HttpSession session, 
            RedirectAttributes ra) {
    	
        // 1. 로그인 여부 확인 (회원/관리자만 가능)
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            ra.addFlashAttribute("errorMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/study/detail?studyNo=" + studyNo;
        }

    	// 상세 조회 (조회수 증가 없이)
    	StudyBoardBbs sBbs = studyBoardService.selectBoardBbs(studyNo);
        
        // 게시글 존재 여부 확인
        if (sBbs == null) {
            ra.addFlashAttribute("errorMsg", "존재하지 않는 게시글입니다.");
            return "redirect:/study/list";
        }
    	
        // 2. 🌟 [추가] 게시글 작성자 본인 확인
        if (loginUser.getMemberNo() != sBbs.getMemberNo()) {
            ra.addFlashAttribute("errorMsg", "작성자 본인만 수정할 수 있습니다.");
            return "redirect:/study/detail?studyNo=" + studyNo;
        } 
        
    	sBbs.setStudyView(sBbs.getStudyView() - 1); // 조회수 증가를 되돌림
    	
    	model.addAttribute("sBbs", sBbs);
    	
    	return "study/studyEnrollForm"; // studyEnrollForm.jsp를 재활용
    }
    
    /**
     * 게시글 수정
     * /study/update
     */
    @PostMapping("/update")
    public String updateBoard(
            StudyBoardBbs sBbs,
            RedirectAttributes ra) {

    	// 서버 측 XSS 방어: 제목/내용 치환 ⬅️ 추가된 로직
        if (sBbs.getStudyTitle() != null) sBbs.setStudyTitle(XssDefencePolicy.defence(sBbs.getStudyTitle()));
        if (sBbs.getStudyContent() != null) sBbs.setStudyContent(XssDefencePolicy.defence(sBbs.getStudyContent()));
    	
        boolean result = studyBoardService.updateStudyBbs(sBbs);

        if (result) {
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 수정되었습니다.");
            return "redirect:/study/detail?studyNo=" + sBbs.getStudyNo(); // 상세 페이지로 리다이렉트
        } else {
            ra.addFlashAttribute("errorMsg", "게시글 수정에 실패했습니다.");
            return "redirect:/study/updateForm?studyNo=" + sBbs.getStudyNo();
        }
    }

    /**
     * 게시글 삭제 (논리적 삭제)
     * /study/delete
     */
    @GetMapping("/delete")
    public String deleteBoard(@RequestParam(value="studyNo") int studyNo,
    							RedirectAttributes ra,
    							HttpSession session) {

        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            ra.addFlashAttribute("alertMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/study/detail?studyNo=" + studyNo;
        }

        // ⭐️ InfoBoardController와 동일한 try-catch 패턴 적용
        try {
            // Service는 삭제 성공 시 아무것도 반환하지 않고, 실패 시 RuntimeException을 던집니다.
            studyBoardService.deleteStudyBbs(studyNo); 
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 삭제되었습니다.");
            return "redirect:/study/list";
        } catch (Exception e) {
            // Service에서 던진 RuntimeException을 여기서 잡습니다.
            // e.printStackTrace(); // (디버깅용)
            ra.addFlashAttribute("alertMsg", "게시글 삭제에 실패했습니다.");
            return "redirect:/study/detail?studyNo=" + studyNo;
        }
    }
    
    // ===================================
    // 🌟 댓글 기능 (AJAX)
    // ===================================

    /**
     * AJAX 요청: 댓글 목록 조회
     * @param studyNo 게시글 번호
     * @return 댓글 목록 (JSON)
     */
    @ResponseBody
    @GetMapping(value="/selectReplyList", produces="application/json; charset=UTF-8")
    public List<StudyBoardReply> selectReplyList(int studyNo) {
        return studyBoardService.selectReplyList(studyNo);
    }
    
    /**
     * AJAX 요청: 댓글 등록
     * @param studyReply 등록할 댓글 정보
     * @return 등록 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/insertReply")
    public boolean insertReply(StudyBoardReply studyReply, HttpSession session) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            System.out.println("로그인 상태가 아닙니다. 댓글 등록 불가.");
            return false;
        }
        
        // VO에 작성자 회원 번호 추가
        studyReply.setMemberNo(loginUser.getMemberNo());
        // 서버 측 XSS 방어: 댓글 내용 치환 ⬅️ 추가된 로직
        if (studyReply.getReplyContent() != null) studyReply.setReplyContent(XssDefencePolicy.defence(studyReply.getReplyContent()));
        // Service 호출
        return studyBoardService.insertReply(studyReply);
    }
    
    /**
     * AJAX 요청: 댓글 수정
     * @param replyNo 수정할 댓글 번호
     * @param replyContent 수정할 댓글 내용
     * @param session 현재 세션
     * @return 수정 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/updateReply")
    public boolean updateReply(@RequestParam int replyNo, @RequestParam String replyContent, HttpSession session) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return false;
        }
        
        // 서버 측 XSS 방어: 댓글 내용 치환 ⬅️ 추가된 로직
        String safeContent = (replyContent != null) ? XssDefencePolicy.defence(replyContent) : "";
        
     // 안전하게 치환된 내용(safeContent)을 Service로 전달하도록 수정
        return studyBoardService.updateReply(replyNo, loginUser.getMemberNo(), safeContent);
    }
    
    /**
     * AJAX 요청: 댓글 삭제 (논리적 삭제)
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/deleteReply")
    public boolean deleteReply(int replyNo) {
        return studyBoardService.deleteReply(replyNo);
    }
}