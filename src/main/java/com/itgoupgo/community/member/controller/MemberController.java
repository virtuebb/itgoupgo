package com.itgoupgo.community.member.controller;

import java.beans.PropertyEditorSupport;
import java.sql.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes; // RedirectAttributes import 유지

import com.itgoupgo.community.member.model.service.MemberService;
import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;

@Controller
@RequestMapping("member")
@Slf4j 
public class MemberController {
	
	@Autowired
	private MemberService memberService;
	
	@Autowired
	private BCryptPasswordEncoder bCryptPasswordEncoder;
	
	/**
     * 회원가입 시 날짜 바인딩 오류 방지용 InitBinder
     */
    @InitBinder
    public void initBinder(WebDataBinder binder) {
        binder.registerCustomEditor(Date.class, new PropertyEditorSupport() {
            @Override
            public void setAsText(String text) throws IllegalArgumentException {
                // 들어온 문자열(text)이 비어있거나 공백만 있는 경우
                if (text == null || text.trim().isEmpty()) {
                    setValue(null); // 해당 필드에 null 값을 대입
                } else {
                    // 비어있지 않은 경우에만 기존의 Date.valueOf()를 사용
                    try {
                        setValue(Date.valueOf(text));
                    } catch (IllegalArgumentException e) {
                        // 날짜 형식이 올바르지 않으면 예외 발생 (400 에러로 이어짐)
                        throw new IllegalArgumentException("올바른 날짜 형식이 아닙니다: " + text, e);
                    }
                }
            }
        });
    }
	
	// 로그아웃 요청 처리 메소드
	// ⭐ [수정] RedirectAttributes ra 추가 및 alertMsg 처리 변경
	@GetMapping("logout")
	public String logoutMember(HttpSession session, RedirectAttributes ra) { 
		session.removeAttribute("loginUser");
		// session.setAttribute("alertMsg", "성공적으로 로그아웃이 되었습니다."); -> Flash Attribute로 변경
		ra.addFlashAttribute("alertMsg", "성공적으로 로그아웃이 되었습니다.");
		
		return "redirect:/";
	} 
	
	/**
	 * 회원가입 요청 처리 메소드 (유효성 검사 로직 추가됨)
	 * @param m 유효성 검사를 수행할 Member 객체 (VO)
	 * @param bindingResult 유효성 검사 결과를 담는 객체 (m 바로 뒤에 위치해야 함)
	 * @param model Model 객체 (실패 시 에러 메시지 전달용)
	 * @param ra RedirectAttributes 객체 (성공 시 메시지 전달용)
	 * @return 뷰 페이지 경로
	 */
	@PostMapping("insert")
	public String insertMember(@Valid Member m, BindingResult bindingResult, Model model, RedirectAttributes ra) {
		
		log.info("회원가입 요청 데이터: {}", m.toString());

        // 1. 유효성 검사 결과 확인 (실패 시 포워딩, Model 사용)
        if (bindingResult.hasErrors()) {
            log.warn("회원가입 유효성 검사 실패. 에러 수: {}", bindingResult.getErrorCount());
            model.addAttribute("errorMsg", "입력하신 정보 중 유효하지 않은 항목이 있습니다. 빨간색 경고를 확인해 주세요.");
            return "member/signupForm"; 
        }
        
        // ⭐ 2. 최종 방어선: 주소 데이터 NULL 확인 (실패 시 포워딩, Model 사용)
        if (m.getPostCode() == null || m.getAddrMain() == null) {
        	log.error("주소 데이터 NULL 오류 감지: postCode={} / addrMain={}", m.getPostCode(), m.getAddrMain());
            model.addAttribute("errorMsg", "우편번호와 기본 주소 데이터가 전송되지 않았습니다. 주소 찾기를 다시 이용해 주세요.");
            return "member/signupForm"; // 500 에러 대신 폼으로 복귀
        }
        
		// 3. 유효성 검사 통과 시 비밀번호 암호화 작업
		String encPwd = bCryptPasswordEncoder.encode(m.getMemberPwd());
		m.setMemberPwd(encPwd);
		
		// 4. 최종적으로 셋팅된 Member m 을 Service -> Dao 로 넘겨서 INSERT
		int result = memberService.insertMember(m);
		
		// 4. 결과에 따른 응답페이지 처리
		if(result > 0) { // 회원가입 성공 (리다이렉트, Flash Attribute 사용)
			ra.addFlashAttribute("signupSuccess", "회원가입에 성공했습니다. 로그인해 주세요!");
			return "redirect:/member/login";
		} else { // 회원가입 실패 (포워딩, Model 사용)
			model.addAttribute("errorMsg", "회원가입 처리 중 알 수 없는 오류가 발생했습니다. 잠시 후 다시 시도해주세요.");
			return "member/signupForm";
		}
	}
	
	// 마이페이지 요청 처리 메소드
	@GetMapping("myPage")
	public ModelAndView myPage(ModelAndView mv) {
		mv.setViewName("member/myPage");
		return mv;
	} 
	
	// 회원 정보 수정 요청 처리 메소드
	// ⭐ [수정] RedirectAttributes ra 추가 및 alertMsg 처리 변경
	@PostMapping("update")
	public ModelAndView updateMember(Member m, ModelAndView mv, HttpSession session, RedirectAttributes ra) { // ra 추가
		
		int result = memberService.updateMember(m);
		
		if(result > 0) { // 회원 정보 수정 성공
			Member updateMem = memberService.loginMember(m);
			session.setAttribute("loginUser", updateMem);
			
			// session.setAttribute("alertMsg", "성공적으로 회원 정보가 변경되었습니다."); -> Flash Attribute로 변경
			ra.addFlashAttribute("alertMsg", "성공적으로 회원 정보가 변경되었습니다.");
			
			mv.setViewName("redirect:/member/myPage");
		} else { // 회원 정보 수정 실패 (포워딩, Model 사용)
			mv.addObject("errorMsg", "회원 정보 변경에 실패했습니다.");
			mv.setViewName("common/errorPage");
		}
		
		return mv;
	} 
	
	// 비밀번호 변경 요청 처리 메소드
	// ⭐ [수정] RedirectAttributes ra 추가 및 alertMsg 처리 변경
	@PostMapping("updatePwd")
	public String updatePwd(String memberId, String userPwd, String updatePwd, HttpSession session, RedirectAttributes ra) { // ra 추가
		
		Member loginUser = (Member)session.getAttribute("loginUser");
		
		if(bCryptPasswordEncoder.matches(userPwd, loginUser.getMemberPwd())) { 
			
			String updateEncPwd = bCryptPasswordEncoder.encode(updatePwd);
			
			Member m = new Member();
			m.setMemberId(memberId);
			m.setMemberPwd(updateEncPwd); 
			
			int result = memberService.updatePwd(m);
			
			if(result > 0) { // 비밀번호 변경 성공
				Member updateMem = memberService.loginMember(m);
				session.setAttribute("loginUser", updateMem);
				
				// session.setAttribute("alertMsg", "성공적으로 비밀번호가 변경되었습니다."); -> Flash Attribute로 변경
				ra.addFlashAttribute("alertMsg", "성공적으로 비밀번호가 변경되었습니다.");
			} else { // 비밀번호 변경 실패
				// session.setAttribute("alertMsg", "비밀번호 변경에 실패했습니다."); -> Flash Attribute로 변경
				ra.addFlashAttribute("alertMsg", "비밀번호 변경에 실패했습니다.");
			}
			
		} else {
			// session.setAttribute("alertMsg", "잘못된 비밀번호 입니다. 다시 입력해 주세요."); -> Flash Attribute로 변경
			ra.addFlashAttribute("alertMsg", "잘못된 비밀번호 입니다. 다시 입력해 주세요.");
		}
	
		return "redirect:/member/myPage";
	} 
	
	// 회원 탈퇴 요청 처리 메소드
	// ⭐ [수정] RedirectAttributes ra 추가 및 alertMsg 처리 변경
	@PostMapping("delete")
	public String deleteMember(String userPwd, HttpSession session, Model model, RedirectAttributes ra) { // ra 추가
		
		Member loginUser = (Member)session.getAttribute("loginUser");
		
		if(bCryptPasswordEncoder.matches(userPwd, loginUser.getMemberPwd())) { // 비밀번호 일치
			
			int result = memberService.deleteMember(loginUser.getMemberId()); 
			
			if(result > 0) { // 회원 탈퇴 성공
				session.removeAttribute("loginUser");
				
				// session.setAttribute("alertMsg", "성공적으로 회원 탈퇴 되었습니다. 그동안 이용해 주셔서 감사합니다."); -> Flash Attribute로 변경
				ra.addFlashAttribute("alertMsg", "성공적으로 회원 탈퇴 되었습니다. 그동안 이용해 주셔서 감사합니다.");
				
				return "redirect:/";
			} else { // 회원 탈퇴 실패 (포워딩, Model 사용)
				model.addAttribute("errorMsg", "회원 탈퇴에 실패했습니다.");
				return "common/errorPage";
			}
			
		} else { // 비밀번호 불일치
			// session.setAttribute("alertMsg", "잘못된 비밀번호 입니다. 다시 입력해 주세요."); -> Flash Attribute로 변경
			ra.addFlashAttribute("alertMsg", "잘못된 비밀번호 입니다. 다시 입력해 주세요.");
			return "redirect:/member/myPage";
		}
		
	}
	
	// 아이디 중복 체크 요청 처리 메소드
	@ResponseBody
	@GetMapping("idCheck")
	public String ajaxIdCheck(String checkId) {
		int count = memberService.ajaxIdCheck(checkId);
		return (count > 0) ? "NNNNN" : "NNNNY";
	}
	
	/**
	 * 닉네임 중복 체크 요청 처리 메소드 (추가됨)
	 */
	@ResponseBody
	@GetMapping("nickCheck")
	public String ajaxNicknameCheck(String checkNick) {
		int count = memberService.ajaxNicknameCheck(checkNick);
		return (count > 0) ? "NNNNN" : "NNNNY";
	}
	
	// -----------------------------------------------------
	// 이메일 인증 관련 AJAX
	// -----------------------------------------------------
	
	/**
	 * 이메일 중복 확인 로직을 제거하고, 인증 코드 발송만 처리하도록 수정됨
	 */
	@ResponseBody
	@PostMapping("sendCode")
	public Map<String, String> ajaxSendVerificationCode(@RequestParam("email") String email, HttpSession session) {
	    
	    Map<String, String> response = new HashMap<>();
	    
	    try {
	        String code = memberService.sendVerificationCode(email, session);
	        
	        if (code != null) {
	            response.put("status", "success"); 
	            response.put("message", "인증 코드를 이메일로 전송했습니다. (5분 유효)");
	        } else {
	            response.put("status", "fail");
	            response.put("message", "이메일 발송에 실패했습니다. 이메일 주소를 확인해주세요.");
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	        response.put("status", "error");
	        response.put("message", "서버 오류: 이메일 발송에 실패했습니다.");
	    }
	    
	    return response;
	}
	
	
	
	/**
	 * 이메일 인증 코드 확인 요청 처리 메소드
	 */
	@ResponseBody
	@PostMapping("verifyCode")
	public Map<String, String> ajaxVerifyCode(@RequestParam("email") String email, 
	                                          @RequestParam("code") String code,
	                                          HttpSession session) {
	    
	    Map<String, String> response = new HashMap<>();
	    
	    boolean isVerified = memberService.verifyCode(email, code, session);
	    
	    if (isVerified) { 
	        response.put("status", "success");
	        response.put("message", "인증이 완료되었습니다.");
	    } else {
	        response.put("status", "fail");
	        response.put("message", "인증 코드가 일치하지 않거나 만료되었습니다.");
	    }
	    
	    return response;
	}
	
	// -----------------------------------------------------
	
	// 로그인 요청 처리 메소드
	// ⭐ [수정] RedirectAttributes ra 추가 및 alertMsg 처리 변경
	@PostMapping("login")
	public String loginMember(Member m, Model model, HttpSession session, 
							  HttpServletResponse response, 
							  RedirectAttributes ra, // ra 추가
							  @RequestParam(value="saveId", required=false) String saveId) {
		
		// ----------------------------------------------------
		//  핵심 디버깅 코드 추가 
		
		System.out.println(">>> Controller에서 수신한 ID: " + m.getMemberId());
		
		// 1. 아이디만으로 DB에서 회원 정보 조회 (암호문 포함)
		Member loginUser = memberService.loginMember(m);
		
		System.out.println(">>> Controller에서 수신한 Member m 객체: " + loginUser);
		
		// --- 디버깅 로그 추가 ---
	    System.out.println("사용자 입력 비밀번호 (평문): " + m.getMemberPwd());
	    // --- 디버깅 로그 추가: 1단계 결과 확인 ---
	    System.out.println("DEBUG: loginUser 조회 결과: " + (loginUser != null ? "성공" : "실패(아이디 없음)"));
	    
	    boolean isPwdMatch = false;
	    
	    if (loginUser != null) {
	        // 2-1. 조회된 회원 정보가 있을 경우에만 비밀번호 일치 여부 확인
	        isPwdMatch = bCryptPasswordEncoder.matches(m.getMemberPwd(), loginUser.getMemberPwd());
	        System.out.println("DEBUG: 비밀번호 일치 여부: " + isPwdMatch);
	    }
	    
		// 2. 조회된 회원 정보가 있고, 평문 비밀번호와 DB의 암호문 비밀번호가 일치하는지 확인
		if((loginUser != null) && 
		    (bCryptPasswordEncoder.matches(m.getMemberPwd(), loginUser.getMemberPwd()))) { 
			
			// [새로운 쿠키 처리 로직 시작] --------------------------------
			// 3. 로그인 성공 시 쿠키 처리
			
			if (saveId != null) { 
			    Cookie c = new Cookie("saveId", loginUser.getMemberId());
			    c.setMaxAge(60 * 60 * 24 * 7); 
			    c.setPath("/"); 
			    response.addCookie(c); 
			    
			} else { 
			    Cookie c = new Cookie("saveId", "");
			    c.setMaxAge(0); 
			    c.setPath("/"); 
			    response.addCookie(c); 
			}
			
			// [새로운 쿠키 처리 로직 끝] --------------------------------
			
		    // 4. 성공 시 세션에 로그인 유저 정보 담고 리다이렉트
		    session.setAttribute("loginUser", loginUser);
			
			// session.setAttribute("alertMsg", "성공적으로 로그인이 되었습니다."); -> Flash Attribute로 변경
		    ra.addFlashAttribute("alertMsg", "성공적으로 로그인이 되었습니다.");
			
		    System.out.println("DEBUG: 로그인 성공. 메인 페이지로 리다이렉트 (redirect:/)");
		    return "redirect:/";			
			
		} else { // 로그인 실패 (포워딩, Model 사용)
	 
            System.out.println("DEBUG: 로그인 실패. 로그인 폼으로 리다이렉트 (redirect:login)");
            model.addAttribute("errorMsg", "아이디 또는 비밀번호가 올바르지 않습니다.");
	        
	        return "member/loginForm";
		}
		
	} // loginMember 끝
	
	// menubar.jsp의 /member/login 요청을 처리 (로그인 폼 화면 띄우기)
	@GetMapping("login")
	public String loginForm(HttpServletRequest request, Model model) {
	    // 1. 쿠키에서 saveId 찾기 로직 추가
	    Cookie[] cookies = request.getCookies();
	    
	    if (cookies != null) {
	        for (Cookie c : cookies) {
	            if ("saveId".equals(c.getName())) {
	                model.addAttribute("savedId", c.getValue()); 
	                model.addAttribute("idSaved", true);         
	                break;
	            }
	        }
	    }
	    
	    return "member/loginForm";
	}

	// 회원가입 페이지 요청 처리 메소드
	@GetMapping("signup")
	public String signupForm() {
		return "member/signupForm";
	} 
	
	// 계정 찾기 폼 메인 페이지 요청 처리
	@GetMapping("find")
	public String findAccountForm() {
	    return "member/findAccountForm";  
	} 
	
	// -----------------------------------------------------
	// 아이디 찾기 관련 AJAX
	// -----------------------------------------------------
	
	/**
	 * 이름과 이메일로 아이디를 찾습니다.
	 */
	@ResponseBody
	@PostMapping("findId")
	public Map<String, Object> ajaxFindId(
			@RequestParam("memberName") String memberName,
			@RequestParam("email") String email) {
		
		Map<String, Object> response = new HashMap<>();
		Member m = new Member();
		m.setMemberName(memberName);
		m.setEmail(email);
		
		List<String> foundIds = memberService.findIdByEmailAndName(m);
		
		if (foundIds != null && !foundIds.isEmpty()) {
			response.put("status", "success");
			// 핵심 변경: 찾은 아이디 리스트를 Map에 담아 응답
			response.put("foundIds", foundIds);
			response.put("message", "아이디를 찾았습니다.");
		} else {
			response.put("status", "fail");
			response.put("message", "입력하신 정보와 일치하는 아이디가 없습니다.");
		}
		
		return response;
	}
	
	// -----------------------------------------------------
	// 비밀번호 찾기 (재설정) 관련 AJAX
	// -----------------------------------------------------
	
	/**
	 * 비밀번호 재설정을 위해 아이디와 이메일로 회원 존재 여부를 확인합니다.
	 * 인증 코드 발송 전 단계입니다.
	 */
	@ResponseBody
	@PostMapping("findPwd")
	public Map<String, String> ajaxFindPwdCheck(
			@RequestParam("memberId") String memberId,
			@RequestParam("email") String email) {
		
		Map<String, String> response = new HashMap<>();
		Member m = new Member();
		m.setMemberId(memberId);
		m.setEmail(email);
		
		// 1. 아이디와 이메일이 일치하는 회원이 있는지 확인
		boolean memberExists = memberService.checkMemberForPwdReset(m);
		
		if (memberExists) {
			response.put("status", "success");
			response.put("message", "회원 정보가 확인되었습니다. 이메일 인증을 진행해 주세요.");
		} else {
			response.put("status", "fail");
			response.put("message", "입력하신 아이디와 이메일이 일치하는 회원이 없습니다.");
		}
		
		return response;
	}
	
	/**
	 * 이메일 인증 후, 새로운 비밀번호로 재설정합니다.
	 */
	@ResponseBody
	@PostMapping("resetPwd")
	public Map<String, String> ajaxResetPwd(
			@RequestParam("memberId") String memberId,
			@RequestParam("newPwd") String newPwd) {
		
		Map<String, String> response = new HashMap<>();
		
		try {
			
			// ⭐ 핵심 수정: Service의 resetPwd 메서드를 호출합니다.
			int result = memberService.resetPwd(memberId, newPwd);
			
			if (result > 0) {
				response.put("status", "success");
				response.put("message", "비밀번호 재설정이 완료되었습니다. 새로운 비밀번호로 로그인해 주세요.");
			} else {
				// 0이 반환될 경우 (실패)
				response.put("status", "fail");
				response.put("message", "비밀번호 재설정에 실패했습니다. 잠시 후 다시 시도해 주세요.");
			}
			
		} catch (Exception e) {
			log.warn("비밀번호 재설정 처리 중 예외 발생: {}", e.getMessage());
			
			if (e.getMessage().contains("동일 합니다")) {
				response.put("status", "fail");
				response.put("message", e.getMessage()); // '새 비밀번호가 기존 비밀번호와 동일 합니다.'
			} else {
				response.put("status", "error");
				response.put("message", "서버 오류: 비밀번호 재설정에 실패했습니다.");
			}
		}
		
		return response;
	}
	
}