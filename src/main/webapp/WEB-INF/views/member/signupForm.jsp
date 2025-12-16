<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!-- 우편번호 및 주소 입력안하고 회원가입할때 오류메시지 나오게하려고 사용 -->
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>IT GO UP GO - 회원가입</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<script src="https://unpkg.com/lucide@latest"></script>
<!-- 카카오 우편번호 서비스 API 스크립트 추가 -->
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>

<style>
 	/* 커스텀 컬러 정의 및 기본 스타일(loginForm.jsp에 주석 다 달아놓음)*/

	:root {
	    --color-bg: #F2F2F2;
	    --color-text: #0D0D0D;
	    --color-card: #FFFFFF;
	    --color-primary: #A094F2;
	    --color-secondary: #BFA07A;
	    --color-alert: #C00000;
	}
	
	body {
	    background-color: var(--color-bg);
	    color: var(--color-text);
	    margin: 0;
	}
	
	/* --- 1. 기본 레이아웃 & 요소들 --- */
	.main-layout {
	    min-height: 100vh;
	    padding: 1rem;
	    
	    display: flex;
	    justify-content: center;
	    align-items: center;
	    
	    padding-top: 5rem;
	    padding-bottom: 5rem;
	}
	
	.auth-card {
	    width: 100%;
	    max-width: 28rem;
	
	    background-color: var(--color-card);
	    padding: 2rem;
	    border-radius: 0.75rem;
	    box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05),
	                0 4px 6px -4px rgba(0, 0, 0, 0.05);
	    border: 1px solid var(--color-bg);
	    
	    box-sizing: border-box;
	}
	
	/* 미디어 쿼리 (폰으로 볼 때) */
	@media (max-width: 640px) {
	    .auth-card {
	        padding: 1.5rem; 
	        max-width: calc(100% - 2rem);
	    }
	}
	
	/* --- 2. 글자와 간격 조절 --- */
	.text-center { text-align: center; }
	.text-3xl { font-size: 1.875rem; line-height: 2.25rem; }
	.text-sm { font-size: 0.875rem; line-height: 1.25rem; }
	.text-xs { font-size: 0.75rem; line-height: 1rem; }
	.font-bold { font-weight: 700; }
	.font-medium { font-weight: 500; }
	.font-semibold { font-weight: 600; }
	
	/* 자주 사용하는 간격 설정 */
	.mb-8 { margin-bottom: 2rem; }
	.mb-6 { margin-bottom: 1.5rem; }
	.mb-4 { margin-bottom: 1rem; }
	.mb-3 { margin-bottom: 0.75rem; }
	.mb-2 { margin-bottom: 0.5rem;}
	.mt-4 { margin-top: 1rem; }
	.mt-3 { margin-top: 0.75rem; }
	.mt-2 { margin-top: 0.5rem;}
	.mt-1 { margin-top: 0.25rem; }
	/* ml-2 추가: 왼쪽 마진 0.5rem (8px) */
	.ml-2 { margin-left: 0.5rem; }
	.text-gray-600 { 
		color: var(--color-text);
	    opacity: 0.6;
	} 
	
	.text-gray-700 { color: var(--color-text); } 
	
	.logo-size { width: 16rem; height: 4rem; } 
	
	/* 오류 메시지 스타일 */
	.error-message { 
	    color: var(--color-alert); 
	    font-size: 0.75rem;
	    margin-top: 0.25rem;
	}
	
	/* 성공 메시지 스타일 */
	.success-message {
	    color: var(--color-primary); 
	    font-size: 0.75rem;
	    margin-top: 0.25rem;
	}
	
	/* --- 3. Flexbox 사용 --- */
	.flex { display: flex; }
	.items-center { align-items: center; }
	.justify-center { justify-content: center; }
	.justify-between { justify-content: space-between; }
	
	/* 소셜 버튼 간격 강화 */
	.flex-row-gap-4 {
	    display: flex;
	    gap: 1rem; 
	}
	
	.relative { position: relative; }
	.absolute { position: absolute; }
	
	
	/* --- 4. 버튼 & 액션 --- */
	.btn-base {
	    width: 100%;
	    padding: 0.75rem 1rem;
	    border-radius: 0.5rem;
	    transition: transform 0.2s, background-color 0.2s, box-shadow 0.2s;
	    cursor: pointer;
	    box-sizing: border-box;
	    border: none;
	    text-align: center;
	}
	
	.btn-primary { 
	    background-color: var(--color-primary);
	    color: #FFFFFF;
	    font-weight: 600;
	    box-shadow: 0 4px 10px -1px rgba(160, 148, 242, 0.3); 
	}
	
	.btn-primary:hover {
	    background-color: #8F84E0; 
	    transform: translateY(-1px);
	    box-shadow: 0 6px 15px -1px rgba(160, 148, 242, 0.4);
	}
	
	.btn-primary:active {
	    background-color: #7A6ED5;
	    transform: translateY(1px);
	}
	
	/* 소셜 버튼 */
	.btn-social {
	    padding: 0.625rem 1rem;
	    border-radius: 0.5rem;
	    border: 1px solid #D1D5DB; 
	    color: var(--color-secondary); 
	    background-color: var(--color-card);
	    transition: background-color 0.15s, border-color 0.15s, color 0.15s;
	    display: flex;
	    align-items: center;
	    justify-content: center; 
	    font-weight: 500;
	    flex-grow: 1; 
	}
	
	.btn-social:hover {
	    background-color: var(--color-bg); 
	    border-color: var(--color-primary);
	    color: var(--color-primary); 
	}
	
	.icon-size { width: 1.25rem; height: 1.25rem; margin-right: 0.5rem; }
	
	/* 인증 완료 상태 버튼 스타일 */
	.btn-success-verified {
	    background-color: #4CAF50 !important; /* 초록색 */
	    color: #FFFFFF !important;
	    cursor: default !important;
	    box-shadow: 0 4px 10px -1px rgba(76, 175, 80, 0.3); 
	}
	
	/* --- 5. form 안의 input field(설명 텍스트) 스타일 정의 */
	.input-label {
	    display: block;
	    font-size: 0.875rem;
	    font-weight: 500;
	    margin-bottom: 0.25rem; 
		color: var(--color-text) !important;
	}
	
	.input-style {
	    width: 100%;
	    padding: 0.625rem 1rem;
	    border-radius: 0.5rem;
	    outline: none;
	    transition: border-color 0.15s, box-shadow 0.15s;
	    background-color: var(--color-card);
	    color: var(--color-text);
	    border: 1px solid #E0E0E0; 
	    box-sizing: border-box;
	}
	
	.input-style:focus {
	    border-color: var(--color-primary);
	    box-shadow: 0 0 0 2px rgba(160, 148, 242, 0.3); 
	}
	/* 읽기 전용 필드 스타일 */
	.input-style[readonly] {
	    background-color: #F8F8F8; /* 배경색을 약간 회색으로 변경 */
	    cursor: default; /* 마우스 커서 변경 */
	}
	
	.form-checkbox-style {
	    appearance: none;
	    width: 1rem; height: 1rem;
	    background-color: #F8F8F8;
	    border: 1px solid #D1D5DB;
	    border-radius: 0.25rem;
	    margin-right: 0.5rem;
	    cursor: pointer;
	    transition: background-color 0.2s, border-color 0.2s;
	}
	
	.form-checkbox-style:checked {
	    background-color: var(--color-primary);
	    border-color: var(--color-primary);
	}
	
	.input-style-icon-padding {
	    padding-left: 2.5rem;
	}
	
	.w-4 { width: 1rem; } 
	.h-4 { height: 1rem; }
	
	.left-3 { left: 0.75rem; } 
	
	.top-half { top: 50%; }
	.transform-y-half { transform: translateY(-50%); }
	
	.text-icon-gray { color: var(--color-text); opacity: 0.5; }
	
	
	/* --- 6. 로그인/회원가입/계정 찾기 탭 설정 --- */
	.tab-container {
	    display: flex;
	    justify-content: center;
	    margin-bottom: 1.5rem;
	    font-weight: 500;
	}
	
	.tab-button {
	    padding: 0.5rem 1rem;
	    color: #6B7280; 
	    transition: color 0.15s;
	    cursor: pointer;
	    border: none;
	    background: none; 
	    font-size : 1rem;
	    border-bottom: 2px solid transparent;
	}
	
	.tab-button:hover:not(.tab-active) {
	    color: var(--color-primary);
	}
	
	.tab-active {
	    color: var(--color-primary);
	    border-bottom: 2px solid var(--color-primary);
	    font-weight: 600;
	}
	
	/* --- 7. 링크와 기타 유틸리티 --- */
	.hidden { display: none !important; }
	a { text-decoration: none; transition: color 0.15s; }
	
	.link-secondary { color: var(--color-secondary); }
	
	.link-secondary:hover { color: var(--color-primary); text-decoration: underline; }
	
	.auth-card a,
	.auth-card a:hover,
	.auth-card a:active {
		text-decoration: none; 
	}
	
	/* --- 8. 인라인 성공 메시지 스타일 (추가됨) --- */
    .success-banner {
        background-color: #E6F7E7; /* 연한 녹색 배경 */
        color: #1F7A23;            /* 진한 녹색 텍스트 */
        padding: 0.75rem 1rem;
        border-radius: 0.5rem;
        margin-bottom: 1.5rem; /* mb-6 equivalent, 탭 위에 배치 */
        display: flex;
        align-items: center;
        font-weight: 500;
        border: 1px solid #C6E0C7; /* 살짝 경계선 */
        /* 애니메이션 추가: 등장할 때 부드럽게 나타나도록 */
        animation: fadeIn 0.5s ease-out;
    }

    .success-icon {
        width: 1.25rem;
        height: 1.25rem;
        margin-right: 0.5rem;
        stroke: #1F7A23; /* 아이콘 색상도 녹색으로 */
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }
	
	/* --- 9. 인라인 오류 메시지 스타일 (추가) --- */
    .error-banner {
        background-color: #FEEEEE; /* 연한 빨간색 배경 */
        color: var(--color-alert); /* 진한 빨간색 텍스트: #C00000 */
        padding: 0.75rem 1rem;
        border-radius: 0.5rem;
        margin-bottom: 1.5rem; /* mb-6 equivalent, 탭 위에 배치 */
        display: flex;
        align-items: center;
        font-weight: 500;
        border: 1px solid #FDC8C8; /* 살짝 경계선 */
        /* 성공 메시지와 동일한 등장 애니메이션 적용 */
        animation: fadeIn 0.5s ease-out; 
    }

    .error-icon {
        width: 1.25rem;
        height: 1.25rem;
        margin-right: 0.5rem;
        stroke: var(--color-alert); /* 아이콘 색상도 빨간색으로 */
    }
</style>
</head>
<body>

<!-- menubar.jsp에 jQuery있다. -->
<jsp:include page="../common/menubar.jsp" />
	
	<div class="main-layout">
        <div class="auth-card">
            <header class="text-center mb-8">
			    <a href="/community" class="block">
			        <span class="flex items-center justify-center mb-3"> 
			            <img src="/community/resources/images/logo1.PNG" alt="IT GO UP GO 로고" class="logo-size" />
			        </span>
			        
			        <span class="text-3xl font-bold" style="color:var(--color-text); text-decoration: none;">IT GO UP GO</span>
			    </a>
			    <p class="text-sm text-gray-600 mt-3">개발자의 성장, 한계를 넘어서다.</p>
			</header>
            <c:if test="${ not empty errorMessage }">
			    <div class="error-banner">
			        <i data-lucide="alert-triangle" class="error-icon"></i> 
			        <p class="m-0">${ errorMsg }</p>
			    </div>
			</c:if>
            <nav class="tab-container">
                <a href="login" class="tab-button">로그인</a>
                <a href="signup" class="tab-button tab-active">회원가입</a>
                <a href="find" class="tab-button">계정 찾기</a>
            </nav>

            <div id="signup-form">
            	<!-- 
					회원가입 요청 시 http://localhost:8008/community/member/insert 로 요청하고 싶음
				-->
                <form action="${pageContext.request.contextPath}/member/insert" method="POST" onsubmit="return validateSignupForm(event);">
                    
                    <!-- 1. 아이디 입력 및 중복 확인 -->
                    <div class="mb-4">
                        <label for="signup-id" class="input-label">아이디</label>
                        <div class="flex-row-gap-4">
                            <input type="text" id="signup-id" name="memberId" placeholder="5~20자 영문/숫자"
                                class="input-style" required style="flex-grow: 3;">
                            <button type="button" class="btn-base btn-social" style="flex-grow: 1; min-width: 5rem;" onclick="checkIdDuplication()">
                                <span class="text-sm">중복 확인</span>
                            </button>
                        </div>
                        <!-- ID 중복 확인 메시지 (성공/실패/안함) -->
                        <p id="id-check-message" class="error-message hidden">아이디 중복 확인이 필요합니다.</p>
                    </div>

                    <!-- 2. 비밀번호 입력 -->
                    <div class="mb-4">
                        <label for="signup-pwd" class="input-label">비밀번호</label>
                        <input type="password" id="signup-pwd" name="memberPwd" placeholder="8자 이상 특수문자 포함"
                            class="input-style" required autocomplete="new-password">
                        <!-- 비밀번호 강도 실시간 메시지 영역 -->
				    	<div id="pwd-strength-message" class="text-xs text-gray-600 mt-1 hidden"></div>
                    </div>
                    
                    <!-- 3. 비밀번호 확인 -->
                    <div class="mb-4">
                        <label for="signup-pwd-confirm" class="input-label">비밀번호 확인</label>
                        <input type="password" id="signup-pwd-confirm" placeholder="비밀번호를 한 번 더 입력하세요."
                            class="input-style" required autocomplete="new-password">
                        <!-- 비밀번호 일치 실시간 메시지 영역 -->
				    	<div id="pwd-match-message" class="text-xs text-gray-600 mt-1 hidden"></div>
                    </div>

					<!-- 4. 이름 -->
					<div class="mb-4">
					    <label for="signup-real-name" class="input-label">이름</label>
					    <input type="text" id="signup-real-name" name="memberName" placeholder="실명을 입력하세요."
					     	class="input-style" required>
					    <!-- 이름 유효성 실시간 메시지 영역 -->
				    	<div id="name-validation-message" class="text-xs text-gray-600 mt-1 hidden"></div>
					</div>
					

                    <!-- 5. 닉네임 입력 및 중복 확인 -->
                    <div class="mb-4">
                        <label for="signup-name" class="input-label">닉네임</label>
                        <div class="flex-row-gap-4">
                            <input type="text" id="signup-name" name="memberNick" placeholder="닉네임을 입력하세요."
                                class="input-style" required style="flex-grow: 3;">
                            <button type="button" class="btn-base btn-social" style="flex-grow: 1; min-width: 5rem;" onclick="checkNickDuplication()">
                                <span class="text-sm">중복 확인</span>
                            </button>
                        </div>
                        <p id="nick-hint" class="text-xs text-gray-600 mt-1">최소 2자 (한글 8자 또는 영문 24자 이내), 영문/한글/숫자만 사용 가능</p>
                        <!-- 닉네임 중복 확인 메시지 (성공/실패/안함) -->
                        <p id="nick-check-message" class="error-message hidden">닉네임 중복 확인이 필요합니다.</p>
                    </div>

					<!-- 6. 생년월일 (선택) -->
                    <div class="mb-6">
                        <label for="signup-birthdate" class="input-label">생년월일 (선택)</label>
                        <input type="date" id="signup-birthdate" name="memberBirthDate" 
                            class="input-style">
                    </div>
                    
                    <!-- 7. 이메일 입력 및 인증 로직 -->
                    <div class="mb-4">
                        <label for="signup-email" class="input-label">이메일</label>
                        <div class="flex-row-gap-4">
                            <input type="email" id="signup-email" name="email" placeholder="itgo@example.com"
                                class="input-style" required style="flex-grow: 3;">
                            <button type="button" id="email-action-button" class="btn-base btn-social" 
                                    style="flex-grow: 1; min-width: 5rem;" onclick="handleEmailAction(this)">
                                <span class="text-sm">인증 요청</span>
                            </button>
                        </div>
                        <p id="email-format-message" class="error-message hidden"></p>
                        <!-- ⭐ HTML 구조 수정: 메시지와 타이머 분리 및 flexbox를 이용한 정렬 -->
			            <div class="flex-row-gap-4 items-center">
			                <!-- 1. 메시지 영역 (왼쪽 입력창 아래) -->
			                <p id="email-success-message" class="success-message hidden" style="flex-grow: 3; margin: 0; text-align: left; padding-left: 0.5rem;">
			                    인증 코드를 이메일로 전송했습니다. (5분 유효)
			                </p>
			                <!-- 2. 타이머 영역 (오른쪽 버튼 아래) -->
			                <div id="email-timer-container" style="flex-grow: 1; min-width: 5rem; text-align: right;">
			                    <span id="verification-timer-signup" class="font-bold ml-2 hidden" style="color: var(--color-alert); display: inline-block; font-size: 0.875rem;">
			                        <!-- 타이머 숫자가 표시될 위치 -->
			                    </span>
			                </div>
			            </div>
                    </div>

                    <!-- 8. 이메일 인증 코드 입력 (초기 hidden) -->
                    <div id="email-verification-section" class="mb-4 hidden">
                        <label for="verification-code" class="input-label">인증 코드</label>
                        <div class="flex-row-gap-4">
                            <input type="text" id="verification-code" placeholder="발송된 6자리 숫자 코드를 입력하세요."
                                class="input-style" style="flex-grow: 3;">
                            <button type="button" id="verification-button" class="btn-base btn-social" 
                                    style="flex-grow: 1; min-width: 5rem;" onclick="checkVerificationCode()">
                                <span class="text-sm">인증 확인</span>
                            </button>
                        </div>
                        <!-- 인증 코드 확인 메시지 -->
                        <p id="verification-message" class="error-message hidden"></p>
                        <!-- 인증 코드 성공 메시지 -->
                        <p id="verification-success-message" class="success-message hidden">이메일 인증이 완료되었습니다.</p>
                    </div>

                    <!-- 9. 전화번호 (선택) -->
                    <div class="mb-6">
                        <label for="signup-phone" class="input-label">전화번호 (선택)</label>
                        <input type="text" id="signup-phone" name="phone" placeholder="010-0000-0000"
                            class="input-style">
                        <p id="phone-hint" class="text-xs text-gray-600 mt-1">010-0000-0000 형식으로 입력</p>
                        <p id="phone-format-message" class="error-message hidden"></p>
                    </div>
					
					<!-- 10 . 성별 선택 -->
					<div class="mb-6">
                        <label class="input-label">성별</label>
                        <div class="flex-row-gap-4">
                            <!-- 남성 -->
                            <label class="flex items-center input-style" style="flex-grow: 1; padding: 0.625rem 1rem;">
                                <input type="radio" name="gender" value="M" class="form-checkbox-style" required>
                                <span class="text-sm font-medium text-gray-700">남성</span>
                            </label>
                            <!-- 여성 -->
                            <label class="flex items-center input-style" style="flex-grow: 1; padding: 0.625rem 1rem;">
                                <input type="radio" name="gender" value="F" class="form-checkbox-style" required>
                                <span class="text-sm font-medium text-gray-700">여성</span>
                            </label>
                        </div>
                    </div>
                    <!-- 추가: Spring이 Model에 넣은 BindingResult 객체를 'memberErrors' 변수에 저장 -->
					<!-- 'member' 객체에 대한 유효성 검사 결과를 Model에서 정확히 가져오는 단계입니다. -->
					<c:set var="memberErrors" value="${requestScope['org.springframework.validation.BindingResult.member']}"/>
                    <!-- 11. 주소 통합 영역 (API 연동) -->
					<div class="mb-6">
					    <label class="input-label">우편번호 및 주소</label>
					    
					    <!-- 우편번호 & 검색 버튼 -->
					    <div class="flex-row-gap-4 mb-2 w-full">
					        
					        <!-- 
					            ⭐ form:input 대신 일반 input 사용 및 value 속성 추가 
					            readonly 속성은 폼 제출을 막지 않으므로 disabled는 사용하지 않음.
					        -->
					        <input type="text" id="signup-postcode" name="postCode" placeholder="우편번호"
					            class="input-style" readonly required style="flex-grow: 1; max-width: 8rem;"
					            value="${member.postCode}">
					        
					        <button type="button" class="btn-base btn-primary" style="flex-grow: 2; min-width: 8rem; padding: 0.625rem 1rem;" onclick="execDaumPostcode()">
					            <span class="text-sm">주소 검색</span>
					        </button>

					    </div>
					    
					    <!-- postCode 필드 오류 메시지 출력 (아래쪽 블록으로 이동 및 간격 조정) -->
					    <c:if test="${not empty memberErrors and memberErrors.hasFieldErrors('postCode')}">
					        <!-- mt-3를 부여하여 위쪽 버튼 그룹과 확실히 분리 -->
					        <!-- text-xs를 추가하고 block 속성을 제거하여 폰트 크기를 명확히 지정 -->
					        <div class="mt-2 mb-2 w-full text-xs error-message"> 
					            ${memberErrors.getFieldError('postCode').defaultMessage}
					        </div>
					    </c:if>
					    
					    <!-- 기본 주소 -->
					    <div class="mb-3">
					        <!-- ⭐ 일반 input 사용 및 value 속성 추가 -->
					        <input type="text" id="signup-address-main" name="addrMain" placeholder="기본 주소 (클릭하여 검색)"
					            class="input-style" readonly required
					            value="${member.addrMain}">
					        
					    </div>
                        
                        <!-- 상세 주소 -->
                        <div>
                            <input type="text" id="signup-address-detail" name="addrDetail" placeholder="상세 주소 입력 (선택 사항)"
                                class="input-style" value="${member.addrDetail}">
                        </div>
                        
                    </div>


                    <button type="submit" class="btn-base btn-primary">
                        회원가입하기
                    </button>
                </form>
            </div>
            
        </div>
    </div>
    
    <script>
        // 회원가입 폼 유효성 검사 및 AJAX 로직
        // ID 관련 상태
        let isIdChecked = false; 
        let isIdAvailable = false; 
        
        // 이메일 관련 상태
     	let isEmailChecked = false;      // 이메일 중복 확인 완료 여부
        let isEmailAvailable = false;    // 이메일 사용 가능 여부
        let isEmailVerified = false;     // 이메일 인증 완료 여부
     	
        // ------------------------- [타이머 상태 변수] -------------------------
        let signupTimerInterval; // 타이머 간격 저장 변수 (회원가입 전용)
        let signupTimerSeconds = 300; // 5분 = 300초
        let signupResendInterval;  // 30초 재전송 타이머 간격
        let signupResendWaitSeconds = 0; // 대기 시간
        // ---------------------------------------------------------------------
        
        // 아이디 중복 확인 (Controller의 idCheck 엔드포인트 호출)
        function checkIdDuplication() {
            const memberId = $('#signup-id').val();
            const messageElement = $('#id-check-message');
            
            // 0. 메시지 초기화
            messageElement.addClass('hidden');
            
         	// 1. 아이디 길이 검사
            if(memberId.length < 5 || memberId.length > 20) {
                messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('아이디는 5자에서 20자 사이여야 합니다.');
                isIdAvailable = false;
                isIdChecked = false;
                return;
            }
         	
            // 2. 아이디 문자 형식 검사 : 영문 대소문자 및 숫자만 허용
            const idRegex = /^[a-zA-Z0-9]+$/;
            if (!idRegex.test(memberId)) {
                messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('아이디는 영문 대소문자와 숫자만 포함할 수 있습니다.');
                isIdAvailable = false;
                isIdChecked = false;
                return;
            }
         	
            // 3. AJAX 호출
            $.ajax({
                url: '${pageContext.request.contextPath}/member/idCheck', 
                type: 'GET',
                data: { checkId: memberId },
                success: function(result) { // Controller에서 반환된 "NNNNY" 또는 "NNNNN"
                    isIdChecked = true;
                    
                    if (result.trim() === 'NNNNY') {
                        // 사용 가능
                        isIdAvailable = true;
                        messageElement.removeClass('hidden').css('color', 'var(--color-primary)').text('사용 가능한 아이디입니다.');
                    } else if (result.trim() === 'NNNNN') {
                        // 사용 불가
                        isIdAvailable = false;
                        messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('이미 사용 중인 아이디입니다.');
                    } else {
                         // 기타 오류
                        isIdAvailable = false;
                        messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('아이디 확인 중 알 수 없는 오류가 발생했습니다.');
                    }
                },
                error: function() {
                    messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('서버 통신 오류가 발생했습니다.');
                    isIdAvailable = false;
                    isIdChecked = false;
                }
            });
           
        } // checkIdDuplication 끝
        
     	// 실시간 비밀번호 강도/복잡성 확인
        function checkPasswordStrengthRealTime() {
            const pwd = $('#signup-pwd').val();
            const messageElement = $('#pwd-strength-message');
            
            if (pwd.length === 0) {
                messageElement.addClass('hidden');
                return;
            }
            
            const isLengthValid = pwd.length >= 8 && pwd.length <= 16;
            const hasLetter = /[A-Za-z]/.test(pwd);
            const hasNumber = /[0-9]/.test(pwd);
            const hasSpecial = /[^A-Za-z0-9]/.test(pwd); 
            
            let message = '';
            let color = 'var(--color-primary)';
            let isValid = true;

            if (!isLengthValid) {
                message = '비밀번호는 8자 이상 16자 이하여야 합니다.';
                color = 'var(--color-alert)';
                isValid = false;
            } else if (!hasLetter || !hasNumber || !hasSpecial) {
                message = '영문, 숫자, 특수문자를 모두 포함해야 합니다.';
                color = 'var(--color-alert)';
                isValid = false;
            } else {
                message = '안전한 비밀번호입니다.';
                color = 'var(--color-primary)';
            }

            messageElement.removeClass('hidden').css('color', color).text(message);
            return isValid; // 유효성 검사 결과를 반환
        }
        
     	// 실시간으로 비밀번호 일치 여부를 확인하여 메시지를 업데이트합니다.
        function checkPasswordMatchRealTime() {
            const pwd = $('#signup-pwd').val();
            const pwdConfirm = $('#signup-pwd-confirm').val();
            const messageElement = $('#pwd-match-message');
            
            if (pwdConfirm.length === 0) {
                 messageElement.addClass('hidden');
                 return;
            }

            if (pwd === pwdConfirm) {
                messageElement.removeClass('hidden').text('비밀번호가 일치합니다.').css('color', 'var(--color-primary)');
                return true;
            } else {
                messageElement.removeClass('hidden').text('비밀번호가 일치하지 않습니다.').css('color', 'var(--color-alert)');
                return false;
            }
        } //checkPasswordMatchRealTime 끝
        
     	// 실시간 이름 유효성 확인
        function checkMemberNameRealTime() {
            const memberName = $('#signup-real-name').val();
            const messageElement = $('#name-validation-message');
            
            if (memberName.length === 0) {
                messageElement.addClass('hidden');
                return;
            }
            
            // 이름은 2자 이상 20자 이하, 영문 또는 완성형 한글만 허용 ('가' ~ '힣')
            const memberNameRegex = /^[a-zA-Z가-힣]{2,20}$/; // 단독 자음/모음 허용 안 함
            
            if (!memberNameRegex.test(memberName)) {
                messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('이름은 2자 이상 20자 이하여야 하며, 영문 또는 완성형 한글만 가능합니다. (단독 자음/모음 입력 불가)');
                return false;
            } else {
                messageElement.removeClass('hidden').css('color', 'var(--color-primary)').text('이름 형식이 유효합니다.');
                return true;
            }
        } // checkMemberNameRealTime 끝
        
     	// 닉네임 중복 확인
        function checkNickDuplication() {
            const memberNick = $('#signup-name').val();
            const messageElement = $('#nick-check-message');
            
            // 0. 메시지 초기화
            messageElement.addClass('hidden');

            // 1. 닉네임 유효성 검사 (한글2~8자, 영문2~24자 영문/한글/숫자만 허용)
            // 정규식: [a-zA-Z0-9가-힣] -> 영문 대소문자, 숫자, 모든 한글
            const nickNameRegex = /^[a-zA-Z0-9가-힣\u3131-\u318E]{2,8}$/;
            
            if (!nickNameRegex.test(memberNick)) {
                messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('닉네임은 2글자에서 8글자 사이여야 하며, 영문, 한글, 숫자만 사용할 수 있습니다.');
                isNickAvailable = false;
                isNickChecked = false;
                return;
            }
            
            // 2. AJAX 호출
            $.ajax({
            	//  @GetMapping("nickCheck")
                url: '${pageContext.request.contextPath}/member/nickCheck', // 닉네임 중복 확인을 위한 새로운 엔드포인트 가정
                type: 'GET',
                data: { checkNick: memberNick },
                success: function(result) { // Controller에서 반환된 "NNNNY" 또는 "NNNNN"
                    isNickChecked = true;
                    
                    if (result.trim() === 'NNNNY') {
                        // 사용 가능
                        isNickAvailable = true;
                        messageElement.removeClass('hidden').css('color', 'var(--color-primary)').text('사용 가능한 닉네임입니다.');
                    } else if (result.trim() === 'NNNNN') {
                        // 사용 불가
                        isNickAvailable = false;
                        messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('이미 사용 중인 닉네임입니다.');
                    } else {
                         // 기타 오류
                        isNickAvailable = false;
                        messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('닉네임 확인 중 알 수 없는 오류가 발생했습니다.');
                    }
                },
                error: function() {
                    messageElement.removeClass('hidden').css('color', 'var(--color-alert)').text('서버 통신 오류가 발생했습니다.');
                    isNickAvailable = false;
                    isNickChecked = false;
                }
            });
        } // checkNickDuplication 끝
        
     	// ⭐ [추가 함수] 이메일 실시간 유효성 검사 (요청 1번 해결)
        function validateEmailFormatRealTime() {
            const email = $('#signup-email').val();
            const emailFormatMessage = $('#email-format-message');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/; 

            // 초기화
            emailFormatMessage.addClass('hidden').empty();

            if (email.trim().length === 0) {
                // 실시간 검사 시 빈 값일 때는 메시지 숨김
                return true; 
            } 
            
         	// 2. 형식 체크 (오류 발생 시)
            if (!emailRegex.test(email)) {
                // 형식 불일치 (경고 표시)
                emailFormatMessage.removeClass('hidden').text('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
                return false;
            }
            
            // 유효성 통과
            // ⭐ [핵심 수정] 유효성 통과 시 메시지 숨김을 명시적으로 다시 호출
    		emailFormatMessage.addClass('hidden').empty();
            return true;
        }
        
        function startVerificationTimer() {
            const $timerDisplay = $('#verification-timer-signup');
            const $sendBtn = $('#email-action-button'); // 인증 코드 요청/재전송 버튼

            // ----------------------------------------------------
            // 1. 유효 시간 타이머 (예: 5분) 로직 시작
            // ----------------------------------------------------
            
            // 기존 타이머 중지 및 초기화
            clearInterval(signupTimerInterval);
            signupTimerSeconds = 300; // 5분 = 300초
            
            // 1초마다 업데이트
            signupTimerInterval = setInterval(() => {
                signupTimerSeconds--;
                
                const minutes = Math.floor(signupTimerSeconds / 60);
                const seconds = signupTimerSeconds % 60;
                
                // 유효 시간 표시 (예: 04:59)
                $timerDisplay.text(String(minutes).padStart(2, '0') + ':' + String(seconds).padStart(2, '0'));
                
                if (signupTimerSeconds <= 0) {
                    clearInterval(signupTimerInterval);
                    $timerDisplay.text('만료').addClass('hidden'); // 만료되면 숨김
                    $('#email-check-message').removeClass('hidden').text('⚠️ 인증 시간이 만료되었습니다. 인증 코드를 다시 받아주세요.');
                    
                    // 유효 시간 만료 시, 재전송 버튼 활성화
                    $sendBtn.prop('disabled', false).html('<span class="text-sm">인증 요청</span>').css({
                        'opacity': '', // UX 복구
                        'cursor': '' // UX 복구
                    });
                }
            }, 1000);
            
            // ----------------------------------------------------
            // 2. 재전송 대기 타이머 (30초) 로직 시작
            // ----------------------------------------------------
            
            // 타이머 시작과 동시에 버튼 비활성화(UX 개선)
            $sendBtn.prop('disabled', true).css({
			    'opacity': '0.6',
			    'cursor': 'not-allowed'
			});
            
         	// 전역 변수 초기화 및 할당
            signupResendWaitSeconds = 30; 
            
            // 기존 재전송 인터벌 중지 (전역 변수 사용)
            clearInterval(signupResendInterval);
            
        	//  템플릿 리터럴 대신 문자열 연결 사용 
            $sendBtn.html('<span class="text-sm">재전송 (' + signupResendWaitSeconds + '초)</span>');
        	
         	// 1초마다 재전송 대기 시간 카운트다운
            signupResendInterval = setInterval(() => { // 💡 const resendInterval 대신 전역 변수 사용
                signupResendWaitSeconds--;
                
                // 버튼 텍스트를 "재전송 (남은 초)"로 업데이트
                $sendBtn.html('<span class="text-sm">재전송 (' + signupResendWaitSeconds + '초)</span>');
        	
                
                if (signupResendWaitSeconds <= 0) {
                    // 30초가 지나면 인터벌 중지
                    clearInterval(signupResendInterval); // 💡 전역 변수를 사용하여 중지
                    
                 	// 유효 시간(signupTimerSeconds)이 남아있다면 재전송 버튼 활성화 + UX 복구
                    if(signupTimerSeconds > 0) {
                        $sendBtn.prop('disabled', false).html('<span class="text-sm">인증 코드 재전송</span>').css({
                            'opacity': '',
                            'cursor': ''
                        });
                    }
                 	// 재전송 대기 종료 후, 다음 재전송을 위해 전역 변수 초기화
                    signupResendWaitSeconds = 0;
                }
            }, 1000);
        }
        // ---------------------------------------------------------------------------------------
        
     	// 인증 코드 발송을 처리하는 통합 함수 (중복 확인 로직 제거)
        function handleEmailAction(button) {
            
        	const emailFormatMessage = $('#email-format-message'); 
            
            // 0. 메시지 초기화 (클린업)
            emailFormatMessage.addClass('hidden').empty();
        	
            // 인증 완료 상태일 경우
            if (isEmailVerified) {
                alert('이미 이메일 인증이 완료되었습니다.');
                return; // 버튼 클릭 무시
            }
            
            const email = $('#signup-email').val();
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            
            if (email.trim() === '') {
                // 빈 값 경고 (선택 사항이지만, 형식 검사 전에 필수)
                emailFormatMessage.removeClass('hidden').text('이메일 주소를 입력해주세요.');
                return; // AJAX 요청 보내지 않고 종료
            } else if (!emailRegex.test(email)) {
                // 형식 불일치 경고
                emailFormatMessage.removeClass('hidden').text('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
                return; // AJAX 요청 보내지 않고 종료
            }
            
         	// 기존 타이머가 작동 중이면 중지 (재전송 요청 시)
            clearInterval(signupTimerInterval);
            
            // 2. 인증 코드 발송 (AJAX)
            $(button).prop('disabled', true).html('<span class="text-sm">발송 중...</span>');
            
            $.ajax({
                url: '${pageContext.request.contextPath}/member/sendCode', // Controller의 sendCode 엔드포인트 호출
                type: 'POST',
                data: { email: email },
                success: function(response) { // response는 JSON 객체
                    $(button).prop('disabled', false); // 버튼 활성화
                    
                    console.log("[sendCode 응답] 수신:", response); // 디버깅 로그
                    
                    if (response.status === 'success') { // 'duplicate' 체크 로직 제거, 성공 시 바로 인증 코드 입력 UI 표시
                    	// ⭐⭐⭐ [핵심 수정] 성공 시 버튼 텍스트 변경 및 상태 복구 ⭐⭐⭐
                        $(button).html('<span class="text-sm">인증 코드 재전송</span>') // 재전송 텍스트로 변경
                                 .prop('disabled', false) // 버튼 활성화 (타이머가 재전송 대기 상태로 변경할 것임)
                                 .removeClass('btn-social').addClass('btn-primary'); // 스타일 변경

                        // 메시지와 타이머 표시
                        // successElement 변수가 정의되지 않았으므로 #email-check-message를 사용하거나 메시지 요소를 확인해야 합니다.
                        // 임시로 성공 메시지 요소와 타이머 영역을 활성화합니다.
                        $('#email-check-message').removeClass('hidden').text('인증 코드가 발송되었습니다. 메일을 확인해주세요.');
                    	$('#verification-timer-signup').removeClass('hidden'); // 타이머 표시
                    	$('#email-verification-section').removeClass('hidden'); // 코드 입력 섹션 표시

                    	// 인증 요청 버튼 스타일 변경: primary 버튼 스타일로 변경 (재전송 버튼)
                    	$(button).removeClass('btn-social').addClass('btn-primary');

                    	startVerificationTimer();

                    } else { // fail 또는 error
                   	    // 실패 시, 버튼 활성화 및 텍스트 복구
                   	    $(button).prop('disabled', false).html('<span class="text-sm">인증 요청</span>');
                    
                   		// msgElement 변수가 정의되지 않았으므로 #email-check-message를 사용합니다.
                        $('#email-check-message').removeClass('hidden').text(response.message || '이메일 발송에 실패했습니다. 잠시 후 다시 시도해주세요.');
                    }
                },
                error: function() {
                    $(button).prop('disabled', false).html('<span class="text-sm">인증 요청</span>');
                 // msgElement 변수가 정의되지 않았으므로 #email-check-message를 사용합니다.
                    $('#email-check-message').removeClass('hidden').text('서버 오류: 이메일 확인 및 발송에 실패했습니다.');
                    console.error("[sendCode 오류]", status, error, xhr.responseText); // 오류 상세 로그
                }
            });
            

        } // handleEmailAction 끝

        // 인증 코드 확인
        function checkVerificationCode() {
            const enteredCode = $('#verification-code').val();
            const email = $('#signup-email').val();
            const msgElement = $('#verification-message');
            const successElement = $('#verification-success-message');
            const verifyButton = $('#verification-button');
            
            // 0. 메시지 초기화
            msgElement.addClass('hidden');
            successElement.addClass('hidden');
            
            if (enteredCode.length !== 6 || !/^\d{6}$/.test(enteredCode)) {
                msgElement.removeClass('hidden').text('인증 코드는 6자리 숫자입니다.');
                return;
            }

            verifyButton.prop('disabled', true).html('<span class="text-sm">확인 중...</span>');
            
            // 인증코드 AJAX 로직 구현
            $.ajax({
                url: '${pageContext.request.contextPath}/member/verifyCode', // Controller의 verifyCode 엔드포인트 호출
                type: 'POST',
                data: { code: enteredCode, email: email },
                success: function(response) { // response는 JSON 객체
                    verifyButton.prop('disabled', false).html('<span class="text-sm">인증 확인</span>');
                    
                 	// !!! 서버 응답 확인 로그 !!! controller에서 뭐받았는지 확인했음 
                 	// response.put("status", "success");랑 밑에 두개가 맞아야함
                    console.log("--- [verifyCode 응답 시작] ---");
                    console.log("전송한 이메일:", email, "코드:", enteredCode);
                    console.log("서버 응답 (JSON 객체):", response);
                    console.log("응답 status 값:", response ? response.status : '응답 객체 없음');
                    console.log("--- [verifyCode 응답 끝] ---");
                    
                    
                    if (response.status === 'success') {
                        isEmailVerified = true;
                        
                     	// ------------------------- [타이머 중지 및 완료 처리] -------------------------
                        clearInterval(signupTimerInterval);
                        clearInterval(signupResendInterval); // 재전송 타이머 중지
                        $('#verification-timer-signup').text('').addClass('hidden');
                        // ---------------------------------------------------------------------
                        
                        // UI 업데이트: 성공 메시지 표시 및 필드 비활성화
                        successElement.removeClass('hidden');
                        
                        $('#signup-email').prop('readonly', true);
                     	// 커스텀 클래스 적용 및 UX 초기화 ⭐
                        $('#email-action-button').prop('disabled', true)
                                                 .html('<span class="text-sm">인증 완료</span>')
                                                 .removeClass('btn-primary btn-social')
                                                 .addClass('btn-base btn-success-verified')
                                                 .css({
                                                    'opacity': '', // UX 복구
                                                    'cursor': '' // UX 복구
                                                 });
                                                 
                        $('#verification-code').prop('readonly', true);
                        verifyButton.prop('disabled', true).text('확인 완료');
                        
                    } else {
                        isEmailVerified = false;
                        msgElement.removeClass('hidden').text('인증 코드가 일치하지 않거나 만료되었습니다.');
                    }
                },
                error: function() {
                    verifyButton.prop('disabled', false).html('<span class="text-sm">인증 확인</span>');
                    isEmailVerified = false;
                    msgElement.removeClass('hidden').text('서버 오류: 인증 확인에 실패했습니다.');
                    console.error("[verifyCode 오류]", status, error, xhr.responseText); // 오류 상세 로그
                }
            });
            
        } // checkVerificationCode 끝
        
     	// ⭐ [추가 함수] 전화번호 실시간 유효성 검사 (요청 3번 해결)
        function validatePhoneFormatRealTime() {
            const phone = $('#signup-phone').val();
            const phoneFormatMessage = $('#phone-format-message');
            const phoneRegex = /^010-[0-9]{4}-[0-9]{4}$/; 

            // 초기화
            phoneFormatMessage.addClass('hidden').empty();

            if (phone.trim().length === 0) {
                return true; 
            } else if (!phoneRegex.test(phone)) {
                // 형식 불일치 경고
                phoneFormatMessage.removeClass('hidden').text('전화번호는 "010-0000-0000" 형식으로 입력해주세요.');
                return false;
            }
            
            // 유효성 통과
            return true;
        }
        
        // 카카오 주소 검색 API 호출 함수
        function execDaumPostcode() {
            new daum.Postcode({
                oncomplete: function(data) {
                    // 팝업에서 검색 결과를 클릭했을 때 실행되는 코드
                    let addr = ''; // 주소 변수
                    
                    // 사용자가 선택한 주소 타입에 따라 주소 값을 조합. (도로명/지번)
                    if (data.userSelectedType === 'R') { // 도로명 주소를 선택
                        addr = data.roadAddress;
                    } else { // 지번 주소를 선택
                        addr = data.jibunAddress;
                    }
                    
                    // 우편번호와 기본 주소를 해당 필드에 넣는다.
                    $('#signup-postcode').val(data.zonecode);
                    $('#signup-address-main').val(addr);

                    // 상세 주소 필드에 포커스를 이동시킨다.
                    $('#signup-address-detail').focus();
                }
            }).open();
        }


        function displayAlert(message) {
            // 실제 구현에서는 커스텀 모달 등을 사용해야 하지만,
            // 현재 코드의 실행 흐름을 유지하기 위해 alert을 사용합니다.
            alert(message); 
        }
        
        // 최종 회원가입 폼 제출 유효성 검사
        function validateSignupForm(event) {
            const pwd = $('#signup-pwd').val();
            const pwdConfirm = $('#signup-pwd-confirm').val();
            const memberName = $('#signup-real-name').val();
            const nickName = $('#signup-name').val();
            const email = $('#signup-email').val();
            const phone = $('#signup-phone').val();
            const postCode = $('#signup-postcode').val();
            const mainAddress = $('#signup-address-main').val();
            const detailAddress = $('#signup-address-detail').val(); // 상세 주소는 선택 사항
            
            const pwdMatchMessage = $('#pwd-match-message');
            const idCheckMessage = $('#id-check-message');
            const nickCheckMessage = $('#nick-check-message'); // 닉네임 메시지 요소 추가
         	// 추가: 이메일 및 전화번호 인라인 메시지 요소 정의
            const emailFormatMessage = $('#email-format-message');
            const phoneFormatMessage = $('#phone-format-message');
         	// 0. 메시지 초기화
            // 기존 메시지 클린업 로직에 아래 두 줄 추가
            emailFormatMessage.addClass('hidden').empty(); 
            phoneFormatMessage.addClass('hidden').empty();
            
            // 1. 아이디 중복 확인 체크
            if (!isIdChecked || !isIdAvailable) {
                idCheckMessage.removeClass('hidden').css('color', 'var(--color-alert)').text('아이디 중복 확인이 완료되지 않았거나 사용 불가능한 아이디입니다.');
                displayAlert('회원가입을 완료하려면 아이디 중복 확인이 필요합니다.');
                event.preventDefault(); 
                return false;
            } else {
                idCheckMessage.addClass('hidden');
            }
            
         	// 2. 비밀번호 일치 체크 (실시간 함수를 재실행하여 최종 검사)
            if (!checkPasswordMatchRealTime()) {
                // 비밀번호 불일치 메시지는 checkPasswordMatchRealTime 내부에서 처리됨
                displayAlert('비밀번호와 비밀번호 확인이 일치하지 않습니다.');
                event.preventDefault(); 
                return false;
            }
         	
         	// 3. 비밀번호 복잡성 체크 (실시간 함수를 재실행하여 최종 검사)
            if (!checkPasswordStrengthRealTime()) {
                // 비밀번호 복잡성 메시지는 checkPasswordStrengthRealTime 내부에서 처리됨
                displayAlert('비밀번호는 8~16자, 영문/숫자/특수문자를 모두 포함해야 합니다.');
                event.preventDefault(); 
                return false;
            }
            
         	// 4. 이름 (memberName) 유효성 검사 (추가) 
            // 이름은 2자 이상 20자 이하, 영문 또는 한글만 허용
            // 이름은 자모음 단일로 입력된게 있으면 예외처리 되어있는거임
            const memberNameRegex = /^[a-zA-Z가-힣]{2,20}$/; 
            if (!memberNameRegex.test(memberName)) {
                displayAlert('이름은 2자 이상 20자 이하여야 하며, 영문 또는 완성형 한글만 사용할 수 있습니다. (단독 자음/모음 입력 불가)');
                event.preventDefault(); 
                return false;
            }
            
         	// 5. 닉네임 유효성 검사 (2~8자, 영문/한글/숫자만 허용)
            // 정규식: [a-zA-Z0-9가-힣] -> 영문 대소문자, 숫자, 모든 한글
            // 닉네임은 자음, 모음 단일 사용을 허용
            const nickNameRegex = /^[a-zA-Z0-9가-힣\u3131-\u318E]{2,8}$/;
            
            if (!nickNameRegex.test(nickName)) {
                displayAlert('닉네임은 2글자에서 8글자 사이여야 하며, 영문, 한글, 숫자만 사용할 수 있습니다.');
                event.preventDefault(); 
                return false;
            }
            
         	// 6. 닉네임 중복 확인 체크 (새로 추가)
            if (!isNickChecked || !isNickAvailable) {
                // 닉네임이 입력되어 유효성 검사를 통과했지만 중복 확인을 안 했을 경우
                // 오류 메시지 요소에 직접 메시지 출력
                nickCheckMessage.removeClass('hidden').css('color', 'var(--color-alert)').text('닉네임 중복 확인이 완료되지 않았거나 사용 불가능한 닉네임입니다.');
                displayAlert('회원가입을 완료하려면 닉네임 중복 확인이 필요합니다.'); 
                event.preventDefault(); 
                return false;
            } else {
                nickCheckMessage.addClass('hidden');
            }
         
         	// 7. 이메일 형식 검사
            if (email.trim() === '') {
		        console.log("DEBUG: validateSignupForm - 이메일 빈 값 오류."); 
		        emailFormatMessage.removeClass('hidden').css('color', 'var(--color-alert)').text('이메일 주소는 필수 입력 항목입니다.');
		        displayAlert('이메일 주소는 필수 입력 항목입니다.'); 
		        event.preventDefault();
		        return false;
		    } else if (!emailRegex.test(email)) { 
		        // ⭐ 형식 불일치 시 인라인 경고 메시지 표시
		        console.log("DEBUG: validateSignupForm - 이메일 형식 오류."); 
		        emailFormatMessage.removeClass('hidden').css('color', 'var(--color-alert)').text('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
		        displayAlert('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
		        event.preventDefault(); 
		        return false; 
		    }

         	// 8. 이메일 인증 완료 체크
            if (!isEmailVerified) {
                displayAlert('이메일 인증을 완료해야 회원가입이 가능합니다.');
                event.preventDefault();
                return false;
            }
            
            // 9. 전화번호 형식 검사 (선택 사항이므로 입력했을 때만 검사)
            // 정규식: 010-0000-0000 형식
            // 입력이 필수면 !phone
		    // 9. 전화번호 형식 검사 (요청 3번 해결)
		    const phoneRegex = /^010-[0-9]{4}-[0-9]{4}$/; 
		    if (phone && !phoneRegex.test(phone)) { 
		        // ⭐ 전화번호 형식 불일치 시 인라인 경고 메시지 표시
		        console.log("DEBUG: validateSignupForm - 전화번호 형식 오류."); 
		        phoneFormatMessage.removeClass('hidden').css('color', 'var(--color-alert)').text('전화번호는 "010-0000-0000" 형식으로 입력해주세요.');
		        displayAlert('전화번호는 "010-0000-0000" 형식으로 입력해주세요.'); 
		        event.preventDefault(); 
		        return false; 
		    }
            
		    // 이걸로 유효성 검사를 하면 SQL NOT NULL 조건 오류 발생해서 
		    // MemberController 의 bindingResult와 Member의 NotBlank 사용
            // 10. 주소 입력 확인 (우편번호와 기본 주소는 필수)
            // postCode와 mainAddress는 DB의 NOT NULL 제약조건으로 인해 반드시 필요합니다.
            // postCode.trim() === '', mainAddress === '' 추가
            
            if (!postCode || postCode.trim() === '' || !mainAddress || mainAddress.trim() === '') {
		        displayAlert('우편번호 찾기를 통해 기본 주소를 입력해주세요.');
		        
		        // 폼 제출을 확실히 막습니다.
		        event.preventDefault(); 
		        // 유효성 검사 임시확인
		        return false;
		    }
            
            
            // 모든 검사 통과 시 최종 폼 제출
            return true; 
        }// validateSignupForm 끝
        

        // 초기 아이콘 렌더링
        $(function() {
            lucide.createIcons();
            
         	// 아이디 입력 필드 변경 감지 시 중복 확인 상태 초기화
            $('#signup-id').on('input', function() {
                isIdChecked = false; 
                isIdAvailable = false;
                // 메시지를 'hidden'으로 바꾸고, 다시 중복 확인이 필요하다는 메시지로 변경합니다.
                $('#id-check-message').removeClass('success-message')
                					  .addClass('error-message')
                					  .removeClass('hidden')
                					  .css('color', 'var(--color-alert)') // 명시적 경고 색상 지정
                					  .text('아이디 중복 확인이 필요합니다.');
            });
            
         	// 닉네임 입력 필드 변경 감지 시 중복 확인 상태 초기화
         	// 이름은 #signup-real-name 이다 헷갈리지마라
         	$('#signup-name').on('input', function() {
         		isNickChecked = false; 
                isNickAvailable = false;
                // 메시지를 'hidden'으로 바꾸고, 다시 중복 확인이 필요하다는 메시지로 변경합니다.
                $('#nick-check-message').removeClass('success-message')
                					  .addClass('error-message')
                					  .removeClass('hidden')
                					  .css('color', 'var(--color-alert)') // 명시적 경고 색상 지정
                					  .text('아이디 중복 확인이 필요합니다.');
            });
         	
         	
	        // 비밀번호와 비밀번호 확인 필드에 'input' 이벤트 리스너를 추가하여 
	        // 실시간으로 일치 여부와 복잡성을 확인합니다.
	        $('#signup-pwd').on('input', function() {
	            checkPasswordStrengthRealTime();
	            checkPasswordMatchRealTime();
	        });
	        $('#signup-pwd-confirm').on('input', checkPasswordMatchRealTime);

	        // 이름 입력 필드에 'input' 이벤트 리스너를 추가하여 실시간 유효성 확인
	        $('#signup-real-name').on('input', checkMemberNameRealTime);
         	
            // 이메일 입력 필드 변경 감지 시 인증 상태 초기화
            $('#signup-email').on('input', function() {
            	
            	// ⭐ 1. 이메일 실시간 형식 검사 추가 (요청 1번 해결)
                validateEmailFormatRealTime();
            	
                // 값이 변경되면 인증 상태 및 UI 초기화
                isEmailVerified = false;
                
             	// ------------------------- [타이머 초기화 로직] -------------------------
                clearInterval(signupTimerInterval);
                clearInterval(signupResendInterval); // 재전송 타이머도 중지
                signupTimerSeconds = 300;
                $('#verification-timer-signup').text(''); // 타이머 표시 제거
                // ---------------------------------------------------------------------
                
                // UI 초기화
                $('#email-action-button').prop('disabled', false).html('<span class="text-sm">인증 요청</span>')
						                 .removeClass('btn-primary btn-success-verified')
						                 .addClass('btn-social')
						                 .css({
										      'opacity': '',
										      'cursor': ''
										 });
                $('#signup-email').prop('readonly', false);
                
                $('#email-check-message').addClass('hidden');
                $('#email-success-message').addClass('hidden');
                $('#email-verification-section').addClass('hidden');
                
                $('#verification-code').val('').prop('readonly', false);
                $('#verification-button').prop('disabled', false).html('<span class="text-sm">인증 확인</span>');
                $('#verification-message').addClass('hidden');
                $('#verification-success-message').addClass('hidden');
            });
            
         	// ⭐ 2. 전화번호 입력 필드에 'input' 이벤트 리스너를 추가하여 실시간 유효성 확인 (요청 3번 해결)
            $('#signup-phone').on('input', validatePhoneFormatRealTime);
        });
    </script>
    <!-- 
	    [ALERT MSG 처리 로직 제거]
	    - 이전에 존재했던 <c:if test="${ not empty alertMsg }"> ... </c:if> 블록을 완전히 제거했습니다.
	    - 회원가입 폼에서는 서버의 BindingResult를 통해 개별 필드 에러를 출력하는 것이 올바른 방법입니다.
	    - 페이지 로드 시 원치 않는 알림이 뜨는 문제를 해결하기 위해 출력 로직은 제거하고, 
	      혹시 세션에 남아있을지 모르는 alertMsg 변수만 확실히 지우도록 합니다.
	-->
    <c:remove var="alertMsg" scope="session" />
    
    
</body>
</html>
