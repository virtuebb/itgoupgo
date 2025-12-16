package com.itgoupgo.community.mypage.controller;

import java.sql.Date;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.itgoupgo.community.common.model.vo.MyAllPost;
import com.itgoupgo.community.common.model.vo.MyComment;
import com.itgoupgo.community.common.model.vo.PageInfo;
import com.itgoupgo.community.member.model.service.MemberService;
import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.mypage.model.service.MyPageService;

import jakarta.servlet.http.HttpSession;

@Controller
public class MyPageController {
	
	@Autowired
	private MyPageService myPageService;
	
	@Autowired
	private MemberService memberService;
	
	@Autowired
	private BCryptPasswordEncoder passwordEncoder;

	// 마이페이지 접속 요청
	@GetMapping("myPage")
	public ModelAndView myPage(ModelAndView mv) {	  
		mv.setViewName("mypage/myPage");
		return mv;
	}
		
	@PostMapping("/myPage/updateMember")
	public ModelAndView updateMember(ModelAndView mv, HttpSession session,
									 String memberNick, String email,
									 String postCode, String addrMain,
							         String addrDetail,
									 Date memberBirthDate ,String phone) {
	
		Member loginUser = (Member) session.getAttribute("loginUser");
			  
		System.out.println("변경전 회원 정보 : " + loginUser);
		
		if (loginUser == null) {
			mv.addObject("alertMsg", "로그인이 필요합니다.");
			mv.setViewName("mypage/myPage");
			return mv;
		}
		
		// ⭐ 주소 필드 3개 모두 설정
        loginUser.setPostCode(postCode); 
		loginUser.setAddrMain(addrMain); 
        loginUser.setAddrDetail(addrDetail);
		
		loginUser.setMemberNick(memberNick);
		loginUser.setEmail(email);
		loginUser.setMemberBirthDate(memberBirthDate);
		loginUser.setPhone(phone);
		
		System.out.println("변경하고자 하는 회원 정보 : " + loginUser);
		  
		int result = myPageService.updateMember(loginUser);
		
		if(result > 0) { // 회원 정보 수정 성공
			Member updateMem = memberService.loginMember(loginUser);
			session.setAttribute("loginUser", updateMem);
			session.setAttribute("alertMsg", "성공적으로 회원 정보가 변경되었습니다.");
			System.out.println(updateMem);
			mv.setViewName("mypage/myPage");
		} else { // 회원 정보 수정 실패
			session.setAttribute("alertMsg", "회원 정보 변경에 실패했습니다.");
			mv.setViewName("mypage/myPage");
		}	
		
		return mv;
	}
	
	// 비밀번호 수정 페이지 접속 요청
	@GetMapping("myPage/pwdEdit")
	public ModelAndView pwdEdit(ModelAndView mv) {
		mv.setViewName("mypage/pwdEdit");
		return mv;
	} 
	
	// 비밀번호 수정 요청
	@PostMapping("/myPage/updatePassword")
	public ModelAndView updatePassword(HttpSession session,
									   String curPwd,
									   String newPwd1,
									   String newPwd2,
									   ModelAndView mv) {

		Member loginUser = (Member) session.getAttribute("loginUser");
		
		if (loginUser == null) { 
			session.setAttribute("alertMsg", "로그인이 필요합니다.");
			mv.setViewName("mypage/pwdEdit");
			return mv;
		}

		if (!newPwd1.equals(newPwd2)) {
			session.setAttribute("alertMsg", "새 비밀번호와 새 비밀번호 확인이 일치하지 않습니다.");
			mv.setViewName("mypage/pwdEdit");
			return mv;
		}

		int result = myPageService.updatePassword(loginUser.getMemberNo(), curPwd, newPwd1);

		if (result > 0) {
			session.setAttribute("alertMsg", "비밀번호가 성공적으로 변경되었습니다.");
			mv.setViewName("mypage/pwdEdit");
		} else {
			session.setAttribute("alertMsg", "현재 비밀번호가 일치하지 않거나 변경에 실패 했습니다.");
			mv.setViewName("mypage/pwdEdit");
		}

		return mv;
	}
	
	// 내 글 조회 접속 및 조회 요청 (페이징 추가)
	@GetMapping("myPage/myPost")
	public ModelAndView myPost(@RequestParam(value = "cpage", defaultValue = "1") int currentPage,
							   @RequestParam(value = "searchType", defaultValue = "title") String searchType,
							   @RequestParam(value = "keyword", defaultValue = "") String keyword,
							   @RequestParam(value = "orderBy", defaultValue = "new") String orderBy,
							   HttpSession session, ModelAndView mv) {
		
		Member loginUser = (Member) session.getAttribute("loginUser");
		
		if (loginUser == null) {
			session.setAttribute("alertMsg", "로그인이 되어있지 않습니다.");
			mv.setViewName("redirect:/");
			return mv;
		}
			
		String memberId = loginUser.getMemberId();
		
		
		// 임시 로그인 정보 넣기 (테스트 용)	
		//String memberId = "user1";
		//int memberNo = 1;
		
		// 전체 게시글 수 조회
		int listCount = myPageService.getPostCount(searchType, keyword, memberId);
		
		// 페이징 정보 계산
		int pageLimit = 5;  // 하단에 보여질 페이지 수
		int boardLimit = 10; // 한 페이지에 보여질 게시글 수
		
		PageInfo pi = new PageInfo(listCount, currentPage, pageLimit, boardLimit);
		
		// 페이징 처리된 게시글 조회
		List<MyAllPost> postList = myPageService.getAllPosts(searchType, keyword, orderBy, memberId, pi);
		
		// 페이징바에 필요한 정보 설정
		Map<String, String> queryParams = new HashMap<>();
		queryParams.put("searchType", searchType);
		queryParams.put("keyword", keyword);
		
		mv.addObject("postList", postList);
		mv.addObject("pi", pi);
		mv.addObject("listUrl", "/myPage/myPost");
		mv.addObject("searchUrl", "/myPage/myPost");
		mv.addObject("condition", keyword.isEmpty() ? "" : "Y");
		mv.addObject("queryParams", queryParams);
		mv.addObject("searchType", searchType);
		mv.addObject("keyword", keyword);
		mv.setViewName("mypage/myPost");
		mv.addObject("orderBy", orderBy);
		 System.out.println(postList); // 잘 담겨있음
		return mv;
	}
	
	// 내 게시글 삭제
	@PostMapping("/myPage/myPost/deletePost")
	@ResponseBody
	public Map<String, Object> deletePost(HttpSession session, @RequestBody Map<String, Object> requestData) {
		Member loginUser = (Member) session.getAttribute("loginUser");
		
		int memberNo = loginUser.getMemberNo();
		
		int postNo = (Integer) requestData.get("postNo");
		String boardType = (String) requestData.get("boardType");
		
		// 삭제 상태 업데이트
		boolean success = myPageService.deletePost(memberNo, postNo, boardType);

		// 성공 여부를 JSON 형식으로 반환
		Map<String, Object> response = new HashMap<>();
		response.put("success", success);
		if (!success) {
			response.put("message", "삭제 실패. 권한 확인 후 다시 시도하세요.");
		}
	 
		return response;
	}
	

	// 내 댓글 관리 (페이징 추가)
	@GetMapping("/myPage/myReply")
	public ModelAndView selectReply(@RequestParam(value = "cpage", defaultValue = "1") int currentPage,
									@RequestParam(value = "orderBy", defaultValue = "new") String orderBy,
									HttpSession session, ModelAndView mv) {
		
		Member loginUser = (Member) session.getAttribute("loginUser");
		
		if (loginUser == null) {
			session.setAttribute("alertMsg", "로그인이 되어있지 않습니다.");
			mv.setViewName("redirect:/");
			return mv;
		}
		
		int memberNo = loginUser.getMemberNo();
		
		// 전체 댓글 수 조회
		int listCount = myPageService.getReplyCount(memberNo);
		
		// 페이징 정보 계산
		int pageLimit = 5;
		int boardLimit = 10;
		
		PageInfo pi = new PageInfo(listCount, currentPage, pageLimit, boardLimit);
		
		// 페이징 처리된 댓글 조회
		List<MyComment> replyList = myPageService.selectReply(memberNo, pi, orderBy);
		
		mv.addObject("replyList", replyList);
		mv.addObject("pi", pi);
		mv.addObject("listUrl", "/myPage/myReply");
		mv.addObject("searchUrl", "/myPage/myReply");
		mv.addObject("condition", "");
		mv.addObject("queryParams", new HashMap<>());
		mv.setViewName("mypage/myReply");
		
		return mv;
	}
	

	// 댓글 삭제
		@PostMapping("/myPage/myReply/deleteReply")
		@ResponseBody
		public Map<String, Object> deleteReply(@RequestBody Map<String, Object> requestData, HttpSession session) {
			Map<String, Object> response = new HashMap<>();
			
			try {
				Member loginUser = (Member) session.getAttribute("loginUser");
				
				if (loginUser == null) {
					response.put("success", false);
					return response;
				}
				
				int replyNo = (Integer) requestData.get("replyNo");
				String boardType = (String) requestData.get("boardType");
				
				int memberNo = loginUser.getMemberNo();
				
				boolean success = myPageService.deleteReply(memberNo, replyNo, boardType);
				
				response.put("success", success);
			} catch (Exception e) {
				e.printStackTrace();
				response.put("success", false);
			}
			
			return response;
		}
	
	
	@GetMapping("myPage/deleteAccount")
	public ModelAndView deleteAccount(ModelAndView mv) {
		mv.setViewName("mypage/deleteAccount");
		return mv;
	}
	
	// 회원탈퇴 요청 처리 메소드
	@PostMapping("myPage/deleteAccount/delete")
	public String deleteMember(String userPwd, HttpSession session, Model model) {
		Member loginUser = (Member)session.getAttribute("loginUser");
		
		if(passwordEncoder.matches(userPwd, loginUser.getMemberPwd())) {
			int result = memberService.deleteMember(loginUser.getMemberId());
			
			if(result > 0) { // 회원탈퇴 성공
				session.removeAttribute("loginUser");
				session.setAttribute("alertMsg", "성공적으로 회원탈퇴 되었습니다. 그동안 이용해 주셔서 감사합니다.");
				return "index";
			} else { // 회원탈퇴 실패
				session.setAttribute("alertMsg", "회원탈퇴에 실패했습니다.");
				return "common/errorPage";
			}
		} else {
			session.setAttribute("alertMsg", "잘못된 비밀번호 입니다. 다시 입력해 주세요.");
			return "mypage/deleteAccount";
		}
	}
	
	// 프로필 박스 -> 쪽지함
	@GetMapping("myPage/messageBox")
	public String messageBox(Model model) {
		model.addAttribute("messages", new ArrayList());
		return "mypage/messageBox"; 
	}

	// 쪽지함 내의 받은쪽지함, 보낸쪽지함, 휴지통
	@GetMapping("myPage/messageBox/{boxType}")
	public String messageBox(@PathVariable String boxType, Model model) {
		model.addAttribute("messages", new ArrayList());

		switch(boxType) {
			case "received":
				return "mypage/messageBox";
			case "sent":
				return "mypage/messageBoxSent";
			case "trash":
				return "mypage/messageBoxTrash";
			default:
				return "mypage/messageBox";
		}
	}

	// 북마크 조회
	@GetMapping("myPage/myBookmark")
    public ModelAndView myBookmark(
        @RequestParam(value="cpage", defaultValue="1") int currentPage, // 현재 페이지 번호
        HttpSession session, 
        ModelAndView mv) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        
        if (loginUser == null) {
            mv.setViewName("common/errorPage");
            mv.addObject("errorMsg", "로그인이 필요합니다.");
            return mv;
        }
        
        int memberNo = loginUser.getMemberNo();
        
        // 1. 전체 게시글 개수 조회 (PageInfo 생성을 위해 필수)
        int listCount = myPageService.selectBookmarkCount(memberNo); 
        
        // 2. PageInfo 객체 생성 및 설정
        int pageLimit = 10; // 페이징 바에 최대 10개의 페이지 번호 표시
        int listLimit = 9;  // 한 페이지에 최대 9개의 북마크 표시 (요청사항)
        
        // Pagination 클래스를 사용하여 PageInfo 객체 생성
        // (Pagination 클래스는 페이징 계산 로직을 담당한다고 가정)
        PageInfo pi = new PageInfo(listCount, currentPage, pageLimit, listLimit);
        
        // 3. 현재 페이지에 해당하는 북마크 목록 조회 (페이징 처리된 목록)
        List<MyAllPost> bookmarkList = myPageService.selectBookmark(memberNo, pi);
        
        // 4. ModelAndView에 데이터 및 뷰 설정
        mv.addObject("pi", pi); // 페이징 정보 (JSP의 pagingbar.jsp에서 사용)
        mv.addObject("bookmarkList", bookmarkList); // 조회된 목록
        mv.setViewName("mypage/myBookmark"); 
    
        return mv;
    }
	
	// 내 좋아요 조회
	@GetMapping("myPage/myLike")
	public ModelAndView myLike( 
	        @RequestParam(value="cpage", defaultValue="1") int currentPage,
	        HttpSession session, ModelAndView mv) {
	    
	    Member loginUser = (Member) session.getAttribute("loginUser");
	    
	    if (loginUser == null) {
	        mv.setViewName("common/errorPage");
	        mv.addObject("errorMsg", "로그인이 필요합니다.");
	        return mv;
	    }
	    
	    int memberNo = loginUser.getMemberNo();
	    
	    int listCount = myPageService.selectLikeCount(memberNo); 
	    
	    // 2. PageInfo 객체 생성 및 설정
	    int pageLimit = 10; // 페이징 바에 최대 10개의 페이지 번호 표시
	    int listLimit = 9;  // 한 페이지에 최대 9개의 좋아요 표시
	    
	    PageInfo pi = new PageInfo(listCount, currentPage, pageLimit, listLimit);
	    
	    List<MyAllPost> likeList = myPageService.selectLike(memberNo, pi);
	    
	    mv.addObject("pi", pi); 
	    mv.addObject("likeList", likeList);
	    mv.setViewName("mypage/myLike");
	    
	    return mv;
	}

	
	// 북마크 삭제
	@PostMapping("/myPage/myBookmark/deleteBookmark")
	@ResponseBody
	public Map<String, Object> deleteBookmark(@RequestBody Map<String, Object> requestData, HttpSession session) {
		Map<String, Object> response = new HashMap<>();
		
		try {
			Member loginUser = (Member) session.getAttribute("loginUser");
			
			if (loginUser == null) {
				response.put("success", false);
				response.put("message", "로그인이 필요합니다.");
				return response;
			}
			
			int postNo = (Integer) requestData.get("postNo");
			String boardType = (String) requestData.get("boardType");
			int memberNo = loginUser.getMemberNo();
			
			boolean success = myPageService.deleteBookmark(memberNo, postNo, boardType);
			
			response.put("success", success);
			if (!success) {
				response.put("message", "삭제 실패. 다시 시도해주세요.");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.put("success", false);
			response.put("message", "서버 오류가 발생했습니다.");
		}
		
		return response;
	}
	
		
	// 좋아요 삭제
	@PostMapping("/myPage/myLike/deleteLike")
	@ResponseBody
	public Map<String, Object> deleteLike(@RequestBody Map<String, Object> requestData, HttpSession session) {
		Map<String, Object> response = new HashMap<>();
		
		try {
			Member loginUser = (Member) session.getAttribute("loginUser");
			
			if (loginUser == null) {
				response.put("success", false);
				response.put("message", "로그인이 필요합니다.");
				return response;
			}
			
			int postNo = (Integer) requestData.get("postNo");
			String boardType = (String) requestData.get("boardType");
			int memberNo = loginUser.getMemberNo();
			
			boolean success = myPageService.deleteLike(memberNo, postNo, boardType);
			
			response.put("success", success);
			if (!success) {
				response.put("message", "삭제 실패. 다시 시도해주세요.");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.put("success", false);
			response.put("message", "서버 오류가 발생했습니다.");
		}
		
		return response;
	}
}