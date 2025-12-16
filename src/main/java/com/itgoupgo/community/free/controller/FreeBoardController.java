package com.itgoupgo.community.free.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.HashMap;
import java.util.Map;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.common.template.XssDefencePolicy;
import com.itgoupgo.community.free.model.service.FreeBoardService;
import com.itgoupgo.community.free.model.vo.FreeBoard;
import com.itgoupgo.community.free.model.vo.FreeBoardReply;
import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/free")
public class FreeBoardController {
	
	@Autowired
	private FreeBoardService boardService;

	
	// 자유게시글 목록 조회
	@GetMapping("/list")
	public String selectFreeBoardList(@RequestParam(value="cpage", defaultValue="1") int currentPage, Model model) {
		
		// 1. 전체 게시글 개수 조회 및 페이징 정보
		Pagination pi = boardService.getPageInfo(currentPage);
		
		// 2. 페이징 정보를 기반으로 해당 페이지 목록 조회
    List<FreeBoard> list = boardService.selectFreeBoardList(pi);
		
		model.addAttribute("pi", pi);
		model.addAttribute("list", list);
        
		
		return "free/freeListView";
	}

	// 자유게시글 작성 페이지 요청 처리
	@GetMapping("/enrollForm")
	public String enrollForm(Model model) {
		return "free/freeEnrollForm";
	}


	// 자유게시글 등록 요청 처리
	@PostMapping("/insert")
	public String insertFreeBoard(FreeBoard fb, HttpSession session, Model model, RedirectAttributes ra) {

		// 로그인 여부 확인 및 작성자 정보 설정 (MEMBER_NO는 필수)
		Member loginUser = (Member)session.getAttribute(("loginUser"));
		
        if (loginUser == null) {
            // 로그인 정보가 없으면 작성 불가 처리
            session.setAttribute("alertMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/member/login"; // 로그인 페이지 경로로 리다이렉트
        }

                fb.setMemberNo(loginUser.getMemberNo());

                // 서버 측 XSS 방어: 제목/내용 치환
                if (fb.getFreeTitle() != null) fb.setFreeTitle(XssDefencePolicy.defence(fb.getFreeTitle()));
                if (fb.getFreeContent() != null) fb.setFreeContent(XssDefencePolicy.defence(fb.getFreeContent()));

                int result = boardService.insertFreeBoard(fb);		if(result > 0) {	//성공
                	ra.addFlashAttribute("alertMsg", "성공적으로 게시글이 등록되었습니다.");
			return "redirect:/free/list";
		}

		else {	//실패
			model.addAttribute("erroMsg", "게시글 작성에 실패했습니다.");
			return "common/errorPage";
		}
		
	}

	// 자유게시글 검색
	@GetMapping("/search")
	public String searchFreeBoard(@RequestParam(value="cpage", defaultValue = "1") int currentPage,
								@RequestParam("condition") String condition, 
								@RequestParam("keyword") String keyword, 
								Model model) {

    HashMap<String, String> map = new HashMap<>();
    map.put("condition", condition);
    // 검색 키워드 XSS 방어 적용
    String safeKeyword = (keyword != null) ? XssDefencePolicy.defence(keyword) : "";
    map.put("keyword", safeKeyword);

		// 2. 검색된 전체 게시글 개수
        Pagination pi = boardService.getPageInfo(currentPage, map);
        // 검색 결과 목록도 같이 조회하여 view에 전달
        List<FreeBoard> list = boardService.selectSearchList(currentPage, map);
        model.addAttribute("pi", pi);
        model.addAttribute("list", list);
    model.addAttribute("condition", condition);
    model.addAttribute("keyword", safeKeyword);

		return "free/freeListView";
	}

	// 자유게시글 상세 조회
	// PathVariable URL : /free/detail/{freeNo}
	@GetMapping("/detail/{freeNo}")
	public String selectFreeBoard(@PathVariable("freeNo") int freeNo, Model model, HttpSession session) {
		FreeBoard fb = boardService.selectFreeBoard(freeNo);
		if(fb != null) {	// 조회 성공
			model.addAttribute("fb", fb);
			return "free/freeDetailView";
		}

		else {
			session.setAttribute("alertMsg", "게시글 조회에 실패했거나 삭제된 게시글입니다.");
			return "redirect:/free/list";
		}

	}
	
	// 자유게시글 수정 폼 요청 처리 (updateForm)
    // URL: /free/updateForm/{freeNo}
	@GetMapping("/detail/updateForm/{freeNo}")
	public String updateForm(@PathVariable("freeNo") int freeNo, Model model, HttpSession session) {

		// 게시글 정보 조회
		FreeBoard fb = boardService.selectFreeBoard(freeNo);
		Member loginUser = (Member)session.getAttribute("loginUser");

		if(fb != null && loginUser != null && loginUser.getMemberNo() == fb.getMemberNo()) {
			model.addAttribute("fb", fb);
			return "free/freeUpdateForm";
		}
		else if (fb == null) {
			session.setAttribute("alertMsg", "게시글을 찾을 수 없습니다.");
			return "redirect:/free/list";
		}
		else {
			session.setAttribute("alertMsg", "수정 권한이 없습니다.");
			return "redirect:/free/detail/" + freeNo;
		}

	}

	// 자유게시글 수정 요청 처리 (update)
    @PostMapping("/detail/updateForm/update")
    public String updateFreeBoard(FreeBoard fb, HttpSession session, Model model) {
        
        // 1. 보안: 현재 로그인된 사용자의 memberNo와 게시글의 memberNo가 일치하는지 다시 확인 (선택적이지만 권장됨)
        Member loginUser = (Member)session.getAttribute("loginUser");
        
        if (loginUser == null || loginUser.getMemberNo() != fb.getMemberNo()) {
            session.setAttribute("alertMsg", "수정 권한이 없거나, 잘못된 접근입니다.");
            // 수정 실패 시 상세 페이지로 리다이렉트
            return "redirect:/free/detail/" + fb.getFreeNo(); 
        }
        
        // 2. 게시글 수정 서비스 호출
        // FreeBoard 객체 (freeNo, freeTitle, freeContent, memberNo)가 바인딩 되어 넘어옴
        // 서버 측 XSS 방어: 제목/내용 치환
        if (fb.getFreeTitle() != null) fb.setFreeTitle(XssDefencePolicy.defence(fb.getFreeTitle()));
        if (fb.getFreeContent() != null) fb.setFreeContent(XssDefencePolicy.defence(fb.getFreeContent()));
        int result = boardService.updateFreeBoard(fb);
        
        if(result > 0) {    // 성공
            session.setAttribute("alertMsg", "게시글이 성공적으로 수정되었습니다.");
            // 수정 후 상세 페이지로 리다이렉트
            return "redirect:/free/detail/" + fb.getFreeNo(); 
        }
        else {  // 실패
            model.addAttribute("errorMsg", "게시글 수정에 실패했습니다.");
            return "common/errorPage";
        }
    }

	 // 자유게시글 삭제 요청 처리 (delete)
    @PostMapping("/detail/delete/{freeNo}")
    public String deleteFreeBoard(@PathVariable("freeNo") int freeNo, HttpSession session, Model model) {
        
        Member loginUser = (Member)session.getAttribute("loginUser");

        // 1. 로그인 여부 확인
        if (loginUser == null) {
            session.setAttribute("alertMsg", "로그인 후 이용해 주세요.");
            return "redirect:/free/detail/" + freeNo;
        }

        // 2. 게시글 작성자 본인 확인을 위해 게시글 정보 조회
        // NOTE: 이 때 조회수 증가가 발생할 수 있습니다. (selectFreeBoard 메서드의 특징)
        // 보안을 위해 service에서 freeNo와 memberNo를 모두 넘겨서 조회/삭제하는 것이 더 안전합니다.
        FreeBoard fb = boardService.selectFreeBoard(freeNo);
        
        if (fb == null || fb.getFreeNo() == 0) {
            session.setAttribute("alertMsg", "삭제할 게시글을 찾을 수 없습니다.");
            return "redirect:/free/list";
        }
        
        // 작성자 본인 확인
        if (loginUser.getMemberNo() != fb.getMemberNo()) {
            session.setAttribute("alertMsg", "게시글 삭제 권한이 없습니다.");
            return "redirect:/free/detail/" + freeNo;
        }

        // 3. 게시글 삭제 서비스 호출
        int result = boardService.deleteFreeBoard(freeNo);
        
        if (result > 0) {
            session.setAttribute("alertMsg", "게시글이 성공적으로 삭제되었습니다.");
            return "redirect:/free/list"; // 삭제 후 목록 페이지로 이동
        } else {
            // 삭제 실패 시 에러 페이지 또는 상세 페이지 복귀
            model.addAttribute("errorMsg", "게시글 삭제에 실패했습니다.");
            return "common/errorPage";
        }
    }

	// ✅ 댓글 목록 조회 (비동기)
    @GetMapping("/reply/list")
    @ResponseBody
    public List<FreeBoardReply> selectReplyList(@RequestParam int freeNo) {
		System.out.println("📢 freeNo = " + freeNo);
        return boardService.selectReplyList(freeNo);
		
    }

    // ✅ 댓글 등록 (비동기)
    @PostMapping("/reply/insert")
    @ResponseBody
    public String insertReply(@ModelAttribute FreeBoardReply reply, HttpSession session) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "loginRequired";
        }
        // 세션 사용자로 memberNo 설정
        reply.setMemberNo(loginUser.getMemberNo());

        // 서버 측 XSS 방어: 댓글 내용 치환
        if (reply.getFreeReplyContent() != null) reply.setFreeReplyContent(XssDefencePolicy.defence(reply.getFreeReplyContent()));

        System.out.println("insertReply - after set memberNo=" + reply.getMemberNo());

        try {
            int result = boardService.insertReply(reply);
            return (result > 0) ? "success" : "fail";
        } catch (Exception e) {
            e.printStackTrace();
            return "error";
        }
    }

    // ✅ 댓글 수정 (비동기)
    @PostMapping("/reply/update")
    @ResponseBody
    public String updateReply(@RequestParam int freeReplyNo, @RequestParam String freeReplyContent, HttpSession session) {
        Member loginUser = (Member)session.getAttribute("loginUser");

        if (loginUser == null) {
            return "loginRequired";
        }

        // 서버 측 XSS 방어: 댓글 내용 치환
        String safeContent = (freeReplyContent != null) ? XssDefencePolicy.defence(freeReplyContent) : "";

        int result = boardService.updateReply(freeReplyNo, loginUser.getMemberNo(), safeContent);
        return (result > 0) ? "success" : "fail";
    }

    // ✅ 댓글 삭제 (비동기)
    @PostMapping("/reply/delete")
    @ResponseBody
    public String deleteReply(@RequestParam int freeReplyNo, HttpSession session) {
        Member loginUser = (Member)session.getAttribute("loginUser");

        if (loginUser == null) {
            return "loginRequired";
        }

        int result = boardService.deleteReply(freeReplyNo, loginUser.getMemberNo());
        return (result > 0) ? "success" : "fail";
    }

    // 좋아요/싫어요 상태 조회 (초기 로드용)
    @GetMapping("/like/status")
    @ResponseBody
    public Map<String, Object> likeStatus(@RequestParam int freeNo, HttpSession session) {
        Map<String, Object> res = new HashMap<>();
        Map<String, Object> data = new HashMap<>();
        try {
            Member loginUser = (Member) session.getAttribute("loginUser");
            int memberNo = (loginUser != null) ? loginUser.getMemberNo() : 0;
            int likeCount = boardService.selectLikeCount(freeNo);
            int dislikeCount = boardService.selectDislikeCount(freeNo);
            boolean liked = false;
            boolean disliked = false;
            if (memberNo != 0) {
                liked = boardService.selectUserLike(freeNo, memberNo) > 0;
                disliked = boardService.selectUserDislike(freeNo, memberNo) > 0;
            }
            data.put("likeCount", likeCount);
            data.put("dislikeCount", dislikeCount);
            data.put("liked", liked);
            data.put("disliked", disliked);
            res.put("status", "success");
            res.put("data", data);
        } catch (Exception e) {
            res.put("status", "error");
            res.put("data", null);
        }
        return res;
    }

    // 좋아요 토글
    @PostMapping("/like")
    @ResponseBody
    public Map<String, Object> toggleLike(@RequestParam int freeNo, HttpSession session) {
        Map<String, Object> res = new HashMap<>();
        Map<String, Object> data = new HashMap<>();
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            res.put("status", "loginRequired");
            res.put("data", null);
            return res;
        }
        try {
            int memberNo = loginUser.getMemberNo();
            boolean liked = boardService.selectUserLike(freeNo, memberNo) > 0;
            if (liked) {
                boardService.deleteLike(freeNo, memberNo);
            } else {
                boardService.insertLike(freeNo, memberNo);
                if (boardService.selectUserDislike(freeNo, memberNo) > 0) {
                    boardService.deleteDislike(freeNo, memberNo);
                }
            }
            data.put("liked", !liked);
            data.put("likeCount", boardService.selectLikeCount(freeNo));
            data.put("dislikeCount", boardService.selectDislikeCount(freeNo));
            res.put("status", "success");
            res.put("data", data);
        } catch (Exception e) {
            res.put("status", "error");
            res.put("data", null);
        }
        return res;
    }

    // 싫어요 토글
    @PostMapping("/dislike")
    @ResponseBody
    public Map<String, Object> toggleDislike(@RequestParam int freeNo, HttpSession session) {
        Map<String, Object> res = new HashMap<>();
        Map<String, Object> data = new HashMap<>();
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            res.put("status", "loginRequired");
            res.put("data", null);
            return res;
        }
        try {
            int memberNo = loginUser.getMemberNo();
            boolean disliked = boardService.selectUserDislike(freeNo, memberNo) > 0;
            if (disliked) {
                boardService.deleteDislike(freeNo, memberNo);
            } else {
                boardService.insertDislike(freeNo, memberNo);
                if (boardService.selectUserLike(freeNo, memberNo) > 0) {
                    boardService.deleteLike(freeNo, memberNo);
                }
            }
            data.put("disliked", !disliked);
            data.put("likeCount", boardService.selectLikeCount(freeNo));
            data.put("dislikeCount", boardService.selectDislikeCount(freeNo));
            res.put("status", "success");
            res.put("data", data);
        } catch (Exception e) {
            res.put("status", "error");
            res.put("data", null);
        }
        return res;
    }



	



}