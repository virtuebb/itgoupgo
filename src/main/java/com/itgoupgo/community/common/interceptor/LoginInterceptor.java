package com.itgoupgo.community.common.interceptor;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/*
 * * Filter (필터)
 * - 요청이 Servlet 으로 최종적으로 도달하기 전에 걸러주는 역할
 *   즉, 마찬가지로 요청 전 선처리 공통코드를 작성하는 개념
 * - 스프링에서 나온 개념은 아님 (스프링이 없이 웹개발을 하더라도 쓸 수 있음)
 * - 우리는 알게모르게 지금 필터를 쓰고 있긴 함!! (인코딩 필터)
 *   원래 요청이 Post 방식으로 들어오면 Get 방식과 다른 인코딩 방식으로 전달값이 넘겨짐
 *   그래서 한글이 깨짐!! - 그동안 한글이 안깨진 이유는 내부적으로 인코딩 필터가 있기 때문임!!
 * 
 * * Interceptor (인터셉터)
 * 
 * - 요청이 DispatcherServlet 을 거쳐 Controller 클래스로 도달하기 전
 *   요청을 "가로채서" 선처리할 구문을 작성하거나
 *   반대로 요청 처리가 완룐된 후 응답 정보가 DispatcherServlet 으로 도달하기 전에
 *   응답을 "가로채서" 후처리할 구문을 작성할 수 있는 자바 클래스
 *   (스프링에서 제공하는 개념임, 스프링 없이 웹개발을 하면 쓸 수 없음)
 * 
 * - 즉, 
 * View --> Filter --> DispatcherServlet --> Interceptor --> Controller
 * 							 		     <--			 <--
 * 
 * - 주로 요청이 Controller 로 도달하기 전 로그인 권한 체크 시 많이 쓰임 (선처리)
 * - 주로 로깅 등을 남길 때 많이 쓰임 (후처리)
 * > 공통적으로 선처리 또는 후처리 해야하는 구문을 작성할 때 많이 쓰임
 *   공통코드 작업을 도와주는 개념!! (AOP 의 개념이 살짝 들어감 - 공통코드를 씀으로써 재사용성을 더 높이기)
 * 
 * * Interceptor 클래스 구현 방법
 * - 스프링에서 제공하는 HandlerInterceptor 라는 "인터페이스" 를 상속받아서 구현
 * - 원래는 인터페이스를 구현하면 모든 메소드를 다 오버라이딩 해야 하는데
 *   이 HandlerInterceptor 라는 놈은 모든 추상메소드가 다 default 메소드임
 *   인터페이스임에도 불구하고 내가 필요로 하는 일부 메소드만 오버라이딩 해서 써도 됨!!
 *   인터페이스 : 모든 필드가 상수필드, 모든 메소드가 추상메소드 로 구성된 일종의 추상클래스
 *   			인터페이스를 상속받아서 "구현" 한다 라고 표현함
 *   			(물려받은 코드가 모두 껍데기만 있는 추상메소드이기 때문)
 *   			즉, 물려받은 코드는 모두 강제로 "오버라이딩" 해야함!! - 근본 개념!! (어디가서 물어보면 이렇게 대답하기)
 *   			사실, JDK8 버전 부터 코드의 유지보수를 조금 수월하게 위해서
 *   			default method 라는 개념이 추가되었음!!
 *   			인터페이스 내에 default method 를 작성하면 (추상메소드) 그 추상메소드는 구현을 안해도 됨!!
 *   			즉, 그 인터페이스를 상속받아서 구현할 때 일부 메소드만 오버라이딩 해서 써도 됨.. - 이런 개념이 있다 정도로만 알기
 *
 * * Interceptor 의 간섭시점
 * 1. 요청 전 : preHandle - 요청이 Controller 로 도달하기 전에 실행할 공통 코드를 작성 (선처리 코드)
 * 2. 요청 후 : postHandle - 요청처리 결과가 DispatcherServlet 으로 도달하기 전에 실행할 공통 코드를 작성 (후처리 코드)
 */

@Component
public class LoginInterceptor implements HandlerInterceptor {

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
			throws Exception {

		// 1. 세션 및 로그인 사용자 정보 획득
		HttpSession session = request.getSession();
		Member loginUser = (Member)session.getAttribute("loginUser");
		
		// 2. 로그인 여부 판별
		if(loginUser != null) {
			// > 현재 로그인이 된 경우
			
			// ✨ 관리자 ID 기반 권한 확인 로직 추가
			
			// 현재 요청 경로 확인
			String path = request.getRequestURI(); 

			// 요청 경로가 관리자 페이지 ("/admin" 포함)를 포함하는 경우
			if(path.contains("/admin")) {
				
                // * 핵심 로직: 로그인된 회원의 ID가 "admin"이 아닌 경우 접근 차단
                // * 가정: Member VO에 아이디를 가져오는 getMemberId() 메서드가 있다고 가정합니다.
                if (!"admin".equals(loginUser.getMemberId())) { 
					
					// 관리자가 아니라면 접근 거부 처리
					session.setAttribute("alertMsg", "관리자만 접근 가능한 페이지입니다.");
					
					// Context Path를 이용하여 메인 페이지로 리다이렉트
					response.sendRedirect(request.getContextPath() + "/"); 
					
					return false; // 접속 불가
				}
			}
			
			// 로그인했고, 관리자 페이지가 아니거나 관리자 페이지이고 ID가 "admin"인 경우 접근 허용
			return true; 
			
		} else {
			// > 로그인이 안된 경우 (비회원 접근 방지 로직)
			
			session.setAttribute("alertMsg", "로그인 후 이용 가능한 서비스입니다.");
			
			// 로그인 페이지 url 로 재요청
			response.sendRedirect("/community/member/login");
			
			return false; // 접속 불가하게 막기
		}
		
	}

	/*
	// 2. 요청 후에 가로채는 메소드 (후처리용)
	@Override
	public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler,
			ModelAndView modelAndView) throws Exception {

		// * 매개변수
		// - request : 사용자의 요청, 요청 시 전달값들이 담겨있음 (parameter)
		//			   응답데이터 또한 담겨있음 (attribute)
		// - response : 요청에 대한 응답, 응답 시 유용한 메소드들이 담겨있음
		// - handler : 이 요청은 누가 처리했는가? 에 대한 정보
		// - modelAndView : model (응답데이터) + view (응답페이지) 정보
		
		System.out.println("postHandle 이 잘 작동 되나?");
		System.out.println(handler);
		System.out.println(modelAndView);
		
		// * 리턴값 (void) - 없음!!
		// - 이미 postHandle 은 Controller 에서 요청 처리가 다 끝나고
		//   돌아오는 방향이기 때문에 이미 처리된 내용을 되돌릴 수 없음!!
	}
	*/
	
}