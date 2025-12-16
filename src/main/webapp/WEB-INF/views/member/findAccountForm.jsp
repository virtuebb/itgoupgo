<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>IT GO UP GO - 계정 찾기</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
 /* 커스텀 컬러 정의 및 기본 스타일 */
    :root {
        /* **색상 팔레트 유지** */
        --color-bg: #F2F2F2;     /* 배경색: 밝은 회색 */
        --color-text: #0D0D0D;   /* 텍스트색: 거의 검은색 */
        --color-card: #FFFFFF;   /* 카드 배경색: 순수 흰색 */
        --color-primary: #A094F2; /* 연보라 - 메인 액션 */
        --color-secondary: #BFA07A; /* 브라운 골드 - 보조 액션/경계 */
        --color-alert: #C00000;  /* 경고/오류 */
        --color-success: #4CAF50; /* 성공 메시지 (초록) */
        --color-warning: #FFC107; /* 경고 (노랑) */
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
	    justify-content: center; /* 수평 중앙 정렬 */
	    align-items: center;     /* 수직 중앙 정렬 */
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
    
    /* 미디어 쿼리 (폰으로 볼 때)*/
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

    /* 자주 사용하는 간격 설정*/
    .mb-8 { margin-bottom: 2rem; }
    .mb-6 { margin-bottom: 1.5rem; }
    .mb-4 { margin-bottom: 1rem; }
    .mb-3 { margin-bottom: 0.75rem; }
    .mt-4 { margin-top: 1rem; }
    .mt-3 { margin-top: 0.75rem; }
    .mt-1 { margin-top: 0.25rem; }

    .text-gray-600 { color: var(--color-text);
                     opacity: 0.6; } 
    .text-gray-700 { color: var(--color-text); } 
    
    .logo-size { width: 16rem; height: 4rem; } 
    
    /* 오류 메시지 스타일 */
    .error-message { 
        color: var(--color-alert); 
        font-size: 0.875rem; /* text-sm에 맞춤 */
        margin-top: 0.25rem; 
        margin-bottom: 0.75rem; /* 아래쪽 간격 추가 */
        font-weight: 500;
        text-align: center; /* 메시지를 중앙 정렬 */
        padding: 0.5rem;
        border: 1px solid rgba(192, 0, 0, 0.2);
        background-color: rgba(192, 0, 0, 0.05);
        border-radius: 0.5rem;
    }
    
    /* 성공 메시지 스타일 */
    .success-message {
        color: var(--color-success); 
        font-size: 0.875rem; 
        margin-top: 0.25rem; 
        margin-bottom: 0.75rem; 
        font-weight: 500;
        text-align: center; 
        padding: 0.5rem;
        border: 1px solid rgba(76, 175, 80, 0.2);
        background-color: rgba(76, 175, 80, 0.05);
        border-radius: 0.5rem;
    }


    /* --- 3. Flexbox 사용 --- */
    .flex { display: flex; }
    .items-center { align-items: center; }
    .justify-center { justify-content: center; }
    .justify-between { justify-content: space-between; }
    
    .flex-row-gap-4 {
        display: flex; 
        gap: 1rem; 
    }

    .relative { position: relative; }
    .absolute { position: absolute; }


    /* --- 4. 버튼 & 액션 --- */

    /* 모든 기본 버튼 설정*/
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
    
    /* 각 페이지의 메인 버튼 */
    .btn-primary { 
        background-color: var(--color-primary);
        color: #FFFFFF;
        font-weight: 600;
        box-shadow: 0 4px 10px -1px rgba(160, 148, 242, 0.3); 
    }

    /* 각 페이지의 메인 버튼 갖다 댔을 때 반응*/
    .btn-primary:hover {
        background-color: #8F84E0; 
        transform: translateY(-1px);
        box-shadow: 0 6px 15px -1px rgba(160, 148, 242, 0.4);
    }
    
    /* 각 페이지의 메인 버튼 눌렀을 때 반응*/
    .btn-primary:active {
        background-color: #7A6ED5;
        transform: translateY(1px);
    }

    /* 보조 버튼 스타일 */
    .btn-secondary-outline {
        background-color: var(--color-card); /* 흰색 */
        color: var(--color-primary);
        font-weight: 500;
        border: 1px solid var(--color-primary);
    }

    .btn-secondary-outline:hover {
        background-color: var(--color-primary);
        color: var(--color-card);
        transform: translateY(-1px);
    }

    .btn-secondary-outline:active {
        transform: translateY(1px);
    }
    
    /* 작은 버튼 (인증번호 전송용) */
    .btn-sm-primary {
        background-color: var(--color-primary);
        color: #FFFFFF;
        font-weight: 500;
        padding: 0.5rem 0.75rem;
        border-radius: 0.5rem;
        border: none;
        transition: background-color 0.2s;
        white-space: nowrap;
        height: 40px; /* input 높이에 맞춤 */
    }
    .btn-sm-primary:hover { background-color: #8F84E0; }
    .btn-sm-primary:disabled {
        background-color: #B0B0B0;
        cursor: not-allowed;
    }

    /* --- 5. form 안의 input field(설명 텍스트) 스타일 정의*/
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
    
    /* 탭 버튼과 모든 링크의 밑줄 제거 */
	.auth-card a,
	.auth-card a:hover,
	.auth-card a:active {
    	text-decoration: none; 
	}
    
    /* 결과 표시 영역 스타일 */
    .result-box {
        background-color: var(--color-bg);
        padding: 1.5rem;
        border-radius: 0.5rem;
        border: 1px solid #E0E0E0;
        text-align: center;
    }
    .result-icon {
        font-size: 2.5rem;
        margin-bottom: 1rem;
        color: var(--color-primary);
    }
    .result-id {
        font-size: 1.5rem;
        font-weight: 700;
        color: var(--color-text);
        margin-top: 0.5rem;
        padding: 0.5rem 1rem;
        background-color: var(--color-card);
        border-radius: 0.5rem;
        border: 1px solid var(--color-primary);
        display: inline-block; /* 너비를 내용물 크기에 맞춤 */
        word-break: break-all; /* 긴 ID를 위한 줄 바꿈 */
    }
    
    .find-pwd-success-icon {
        color: var(--color-success);
        font-size: 2.5rem;
        margin-bottom: 1rem;
    }
    
    /* 로딩 스피너 스타일 (간단한 원형 스피너) */
    .spinner {
        border: 4px solid rgba(0, 0, 0, 0.1);
        border-left-color: var(--color-primary);
        border-radius: 50%;
        width: 24px;
        height: 24px;
        animation: spin 1s linear infinite;
        display: inline-block;
        margin-right: 0.5rem;
    }
    @keyframes spin {
        to { transform: rotate(360deg); }
    }
    
    /* 로딩 상태 버튼 스타일 */
    .btn-loading {
        cursor: not-allowed;
        opacity: 0.7;
    }

	/* 비밀번호 강도 색상 변수 설정 */
    #pwd-strength-bar.weak { background-color: var(--color-alert, #ef4444); }
    #pwd-strength-bar.medium { background-color: var(--color-warning, #f59e0b); }
    #pwd-strength-bar.strong { background-color: var(--color-success, #10b981); }
    #pwd-strength-message.error { color: var(--color-alert, #ef4444); }
    #pwd-strength-message.success { color: var(--color-success, #10b981); }

    /* 인증번호 입력 필드와 버튼을 위한 flex 레이아웃 */
    .input-with-button {
        display: flex;
        gap: 0.5rem;
        align-items: center;
    }

    /* 타이머 스타일 */
    #verification-timer {
        color: var(--color-alert);
        font-weight: 600;
        margin-top: 0.5rem;
        text-align: right;
    }
</style>
</head>
<body>
<!-- menubar.jsp include -->
<jsp:include page="../common/menubar.jsp" />
	
	<div class="main-layout">
        <div id="find-card" class="auth-card">
            
            <header class="text-center mb-8">
			    <a href="/community" class="block">
			        <span class="flex items-center justify-center mb-3"> 
			            <!-- 로고 이미지 -->
			            <img src="/community/resources/images/logo1.PNG" alt="IT GO UP GO 로고" class="logo-size" />
			        </span>
			        
			        <span class="text-3xl font-bold" style="color:var(--color-text); text-decoration: none;">IT GO UP GO</span>
			    </a>
			    <p class="text-sm text-gray-600 mt-3">개발자의 성장, 한계를 넘어서다.</p>
			</header>
            
            <nav class="tab-container">
                <a href="login" class="tab-button">로그인</a>
                <a href="signup" class="tab-button">회원가입</a>
                <a href="find" class="tab-button tab-active">계정 찾기</a>
            </nav>
            
            <div class="mb-4 flex justify-center border-b border-gray-200">
                <button id="tab-find-id" class="tab-button tab-active" onclick="changeFindSubPage('findId')">아이디 찾기</button>
                <button id="tab-find-pwd" class="tab-button" onclick="changeFindSubPage('findPwd')">비밀번호 찾기</button>
            </div>
            
            <!-- -------------------------------------------------------------------------------------------------- -->
            <!-- 아이디 찾기 폼 영역 (AJAX로 결과 표시 개선) -->
            <!-- -------------------------------------------------------------------------------------------------- -->
            <div id="find-id-form">
                
                <!-- 1. 아이디 찾기 결과 표시 영역 -->
                <div id="find-id-result-area" class="mb-6 hidden">
                    <div class="result-box mb-6">
                        <div class="result-icon">✨</div>
                        <p id="find-id-result-message" class="font-semibold text-lg mb-2">회원님의 아이디를 찾았습니다.</p>
                        <div id="found-id-display" class="mb-4"></div> 
                        <p class="text-sm text-gray-600">안전한 서비스 이용을 위해 비밀번호 관리에 유의해 주세요.</p>
                    </div>
                    <div class="flex-row-gap-4">
                        <a href="login" class="btn-base btn-secondary-outline">로그인하기</a>
                        <button type="button" onclick="changeFindSubPage('findPwd')" class="btn-base btn-primary">비밀번호 찾기</button>
                    </div>
                </div>
                
                <!-- 2. 아이디 찾기 입력 폼 영역 -->
                <div id="find-id-input-area">
                    <form id="find-id-submit-form" onsubmit="return handleFindIdAjax(event)">
                        <p class="text-sm text-gray-600 mb-4">가입 시 입력했던 이름과 이메일 정보로 아이디를 찾아주시기 바랍니다.</p>
                        
                        <div class="mb-4">
                            <label for="find-id-name" class="input-label">이름</label>
                            <input type="text" id="find-id-name" name="memberName" placeholder="이름을 입력하세요"
                                class="input-style" required>
                        </div>
                        
                        <div class="mb-6">
                            <label for="find-id-email" class="input-label">이메일</label>
                            <input type="email" id="find-id-email" name="email" placeholder="member@example.com"
                                class="input-style" required>
                        </div>
                        
                        <!-- AJAX 통신 실패 시 에러 메시지 표시 영역 -->
                        <div id="find-id-error" class="error-message hidden"></div> 
                        
                        <button type="submit" id="find-id-button" class="btn-base btn-primary mt-3">
                            아이디 찾기
                        </button>
                    </form>
                </div>
            </div>

            <!-- -------------------------------------------------------------------------------------------------- -->
            <!-- 비밀번호 찾기 폼 영역 (3단계 AJAX 플로우로 전면 수정됨) -->
            <!-- -------------------------------------------------------------------------------------------------- -->
            <div id="find-pwd-form" class="hidden">
                <p class="text-sm text-gray-600 mb-4">비밀번호 재설정을 위해 가입된 회원 정보를 확인합니다.</p>
                <div id="find-pwd-error" class="error-message hidden"></div>
                <div id="find-pwd-success" class="success-message hidden"></div>
                
                <!-- 1단계: 아이디/이메일 입력 및 회원 확인 -->
                <div id="pwd-step1" class="pwd-step">
                    <form id="find-pwd-step1-form" onsubmit="return handleFindPwdStep1(event)">
                        <div class="mb-4">
                            <label for="find-pwd-id" class="input-label">아이디</label>
                            <input type="text" id="find-pwd-id" name="memberId" placeholder="아이디를 입력하세요"
                                class="input-style" required>
                        </div>
                        <div class="mb-6">
                            <label for="find-pwd-email" class="input-label">이메일</label>
                            <input type="email" id="find-pwd-email" name="email" placeholder="member@example.com"
                                class="input-style" required>
                        </div>
                        <button type="submit" id="pwd-step1-button" class="btn-base btn-primary">
                            회원 정보 확인
                        </button>
                    </form>
                </div>
                
                <!-- 2단계: 이메일 인증 코드 입력 -->
                <div id="pwd-step2" class="pwd-step hidden">
                    <p class="text-sm font-semibold mb-4" style="color: var(--color-primary);">
                        <span id="pwd-verified-email"></span>(으)로 인증 코드를 전송합니다.
                    </p>
                    <div class="mb-4 input-with-button">
                        <input type="email" id="pwd-email-display" class="input-style" disabled>
                        <button type="button" id="btn-send-code" onclick="sendVerificationCodeForPwd()" class="btn-sm-primary">
                            인증 코드 받기
                        </button>
                    </div>
                    
                    <div class="mb-4 relative">
                        <label for="pwd-verify-code" class="input-label">인증 코드</label>
                        <input type="text" id="pwd-verify-code" placeholder="6자리 코드를 입력하세요"
                            class="input-style" maxlength="6" required>
                        <div id="verification-timer"></div>
                    </div>
                    
                    <button type="button" id="btn-verify-code" onclick="verifyCodeForPwd()" class="btn-base btn-primary">
                        인증 코드 확인
                    </button>
                    <button type="button" id="btn-revert-step1" onclick="resetPwdFlow()" class="btn-base btn-secondary-outline mt-3">
                        다시 시작하기
                    </button>
                </div>
                
                <!-- 3단계: 비밀번호 재설정 -->
                <div id="pwd-step3" class="pwd-step hidden">
                    <form id="find-pwd-step3-form" onsubmit="return handleFindPwdStep3(event)">
                        <p class="text-sm font-semibold mb-4" style="color: var(--color-success);">
                            이메일 인증이 완료되었습니다. 새로운 비밀번호를 설정해 주세요.
                        </p>
                        <div class="mb-4">
                            <label for="new-pwd" class="input-label">새 비밀번호</label>
                            <!-- oninput 이벤트 추가 -->
                            <input type="password" id="new-pwd" name="newPwd" 
                                placeholder="새 비밀번호 (8~16자, 영문/숫자/특수문자 포함)"
                                class="input-style" required minlength="8" oninput="runAllPwdChecks()">
                            
                            <!-- 비밀번호 강도 표시 영역 -->
                            <div id="pwd-strength-indicator" class="mt-2 h-1 bg-gray-200 rounded-full">
                                <div id="pwd-strength-bar" class="h-full rounded-full transition-all duration-300 w-0"></div>
                            </div>
                            <div id="pwd-strength-message" class="text-xs mt-1 text-right hidden"></div>
                        </div>
                        <div class="mb-6">
                            <label for="new-pwd-confirm" class="input-label">새 비밀번호 확인</label>
                            <input type="password" id="new-pwd-confirm" placeholder="비밀번호를 다시 입력하세요"
                                class="input-style" required oninput="runAllPwdChecks()">
                            <div id="pwd-match-error" class="text-xs mt-1" style="color:var(--color-alert); display:none;">
                                비밀번호가 일치하지 않습니다.
                            </div>
                            <!-- 일치했을 때 성공 메시지 UI (요청하신 대로 유지) -->
	                        <div id="pwd-match-success" class="text-xs mt-1" style="color:var(--color-success); display:none;">
	                             비밀번호가 일치합니다.
	                        </div>
	                        <!-- 기존 비밀번호와 동일 오류 메시지를 위한 필드 (서버 응답으로 사용됨) -->
	                        <div id="pwd-same-as-old-error" class="text-xs mt-1" style="color:var(--color-alert); display:none;">
	                             새 비밀번호가 기존 비밀번호와 동일 합니다.
	                        </div>
	                        
                        </div>
                        
                        <button type="submit" id="pwd-step3-button" class="btn-base btn-primary" disabled>
                            비밀번호 재설정 완료
                        </button>
                    </form>
                </div>

                <!-- 최종 성공 화면 -->
                <div id="pwd-final-success" class="pwd-step hidden">
                    <div class="result-box mb-6">
                        <div class="find-pwd-success-icon">🎉</div>
                        <p class="font-semibold text-lg mb-2">비밀번호 재설정이 완료되었습니다!</p>
                        <p class="text-sm text-gray-600 mb-4">
                            이제 새로운 비밀번호로 로그인하실 수 있습니다.
                        </p>
                    </div>
                    <div class="flex-row-gap-4">
                        <a href="login" class="btn-base btn-primary">로그인 페이지로</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
	    // 전역 상태 변수
	    let currentFindMode = 'findId'; 
	    let isFinding = false; // 중복 제출 방지 플래그
	    let globalMemberId = ''; // 비밀번호 재설정을 위해 ID를 저장
	    let globalEmail = ''; // 비밀번호 재설정을 위해 Email 저장
	    let timerInterval; // 타이머 간격 저장 변수
	    let timerSeconds = 300; // 5분 = 300초
	
	    let resendInterval = null; // 30초 재전송 타이머 간격 저장 변수
	    let resendWaitSeconds = 0; // 새로 추가
	    
	    const MIN_LENGTH = 8;
	    const MAX_LENGTH = 16;
	    
	    // jQuery의 $(document).ready() 또는 $(function() {})를 사용하여 DOM 로드 후 실행 보장
	    // window.onload 대신 사용합니다.
	    $(function() {
	        // ------------------------- 페이지 로드 시 초기화 (jQuery로 변환) -------------------------
	        
	        // URL 파라미터 확인 (mode=findPwd가 있으면 비밀번호 찾기 탭을 활성화)
	        const urlParams = new URLSearchParams(window.location.search);
	        const urlMode = urlParams.get('mode');
	        
	        if (urlMode === 'findPwd') {
	            changeFindSubPage('findPwd');
	        } else {
	            changeFindSubPage('findId'); // 기본값
	        }
	
	        // JSTL로 남아있는 서버 응답 처리 (clean up)
	        // **주의: JSTL 코드는 서버에서 렌더링되므로 JS 구문으로 변경할 수 없습니다. 그대로 유지합니다.**
	
	        // 기존 alertMsg 세션 제거 (JSTL 그대로 유지)
	        const alertMessage = '${ alertMsg }';
	        if (alertMessage.trim() !== '' && alertMessage !== 'null') {
	            console.log("서버 알림 메시지:", alertMessage);
	        }
	        
	       /* c:remove 태그는 서버에서 실행되므로, 
	        * 여기서는 JSTL 코드를 그대로 두고 서버의 응답을 가정하고 진행합니다.
	        */ 
	        
	        // 폼 이벤트 핸들러를 jQuery 방식으로 바인딩합니다.
	        $('#find-pwd-step1-form').on('submit', handleFindPwdStep1);
	        $('#find-id-form').on('submit', handleFindIdAjax);
	        $('#find-pwd-step3-form').on('submit', handleFindPwdStep3);
	        
	        // 실시간 비밀번호 체크 이벤트 바인딩 (oninput 대신 on keyup 사용 가능하지만 oninput 그대로 유지)
	        $('#new-pwd, #new-pwd-confirm').on('input', runAllPwdChecks);
	        
	        // PWD 2단계 버튼 이벤트 바인딩
	        $('#btn-send-code').on('click', sendVerificationCodeForPwd);
	        $('#btn-verify-code').on('click', verifyCodeForPwd);
	        $('#btn-revert-step1').on('click', resetPwdFlow);
	        
	    }); // $(function() {}) 끝
	
	    /**
	     * 폼 제출 후 로딩 상태 UI로 변경 (jQuery 적용)
	     */
	    function setLoadingState(btnId, originalText) {
	        const $btn = $('#' + btnId); // jQuery 선택자 사용
	     	// flex, items-center, justify-center 클래스 추가
	        $btn.addClass('flex items-center justify-center') 
	            // 텍스트는 <span class="text-sm"> 대신 직접 넣거나, <span>을 제거하고 CSS로 처리하는 게 더 깔끔합니다.
	            // 현재 코드에서는 텍스트 정렬을 위해 <span>이 아닌 HTML 자체에 클래스를 줍니다.
	            .html('<span class="spinner"></span> 처리 중...') 
	            .prop('disabled', true);
	            
	        return originalText;
	    }
	
	    /**
	     * 로딩 상태 UI를 원래대로 복구 (jQuery 적용)
	     */
	    function resetLoadingState(btnId, originalText) {
	        const $btn = $('#' + btnId);
	        $btn.html(originalText)
	            .prop('disabled', false);
	    }
	
	    /**
	     * 메시지 표시 함수 (jQuery 적용)
	     */
	    function displayMessage(type, message) {
	        const $errorDiv = $('#find-pwd-error');
	        const $successDiv = $('#find-pwd-success');
	        const $oldPwdError = $('#pwd-same-as-old-error');
	        
	        $errorDiv.addClass('hidden');
	        $successDiv.addClass('hidden');
	        $oldPwdError.hide(); // .hide() 사용
	        
	        if (type === 'error') {
	            // '기존' 또는 '동일' 키워드가 포함된 서버 오류는 별도 필드에 표시
	            if (message.includes('기존') || message.includes('동일')) {
	                $oldPwdError.text('⚠️ ' + message).show();
	                return; 
	            }
	            
	            $errorDiv.html('⚠️ ' + message).removeClass('hidden');
	        } else if (type === 'success') {
	            $successDiv.html('✅ ' + message).removeClass('hidden');
	        }
	    }
	    
	    /**
	     * 비밀번호 찾기 플로우 초기화 (1단계로 복귀) (jQuery 적용)
	     */
	    function resetPwdFlow() {
	        // 모든 단계를 숨김
	        $('.pwd-step').addClass('hidden'); // 클래스 선택자 사용
	        // 1단계만 보임
	        $('#pwd-step1').removeClass('hidden');
	        
	        // 전역 변수 초기화
	        globalMemberId = '';
	        globalEmail = '';
	        
	        // 메시지 초기화
	        $('#find-pwd-error, #find-pwd-success').addClass('hidden').empty(); // chaining
	        
	        // 타이머 중지 및 초기화
	        clearInterval(timerInterval);
	        timerSeconds = 300;
	        $('#verification-timer').text('');
	        
	        // 인증 버튼 상태 초기화
	        const $sendBtn = $('#btn-send-code');
	        $sendBtn.text('인증 코드 받기').prop('disabled', false);
	        
	        // 입력 필드 초기화
	        $('#find-pwd-step1-form').trigger('reset'); // .trigger('reset') 사용
	        $('#pwd-verify-code').val(''); // .val() 사용
	        $('#find-pwd-step3-form').trigger('reset');
	        
	     	// 비밀번호 일치/불일치 메시지 초기화
	        $('#pwd-match-error, #pwd-match-success, #pwd-same-as-old-error').hide(); // .hide() 사용
	        
	        // 비밀번호 강도 표시 초기화
	        const $strengthBar = $('#pwd-strength-bar');
	        const $strengthMsg = $('#pwd-strength-message');
	        $strengthBar.css('width', '0%'); // .css() 사용
	        $strengthBar.attr('class', 'h-full rounded-full transition-all duration-300 w-0'); // .attr() 사용
	        $strengthMsg.addClass('hidden').text('');
	        
	     	// 비밀번호 재설정 버튼 비활성화
	        $('#pwd-step3-button').prop('disabled', true);
	    }
	    
	 	// ------------------------- 유효성 검사 통합 함수 -------------------------
	    function runAllPwdChecks() {
	        // 1. 비밀번호 강도 확인 (내부적으로 UI 업데이트 수행)
	        const isStrong = checkPwdStrengthRealTime();
	        // 2. 비밀번호 일치 확인 (내부적으로 UI 업데이트 수행)
	        const isMatch = checkPwdMatchRealTime();
	        
	     	// 3. 최종 유효성 검사 및 버튼 활성화/비활성화
	        const isAllValid = isStrong && isMatch;
	        
	        const $submitBtn = $('#pwd-step3-button');
	        if ($submitBtn.length) { // 버튼이 존재하는지 확인
	            $submitBtn.prop('disabled', !isAllValid);
	        }
	        
	        return isAllValid;
	    }
	    
	    // ------------------------- 실시간 비밀번호 강도/복잡성 확인 함수 (jQuery 적용) -------------------------
	    function checkPwdStrengthRealTime() {
	        const pwd = $('#new-pwd').val(); // .val() 사용
	        const $messageElement = $('#pwd-strength-message');
	        const $strengthBar = $('#pwd-strength-bar');
	        
	        // 입력이 없으면 메시지를 숨김
	        if (pwd.length === 0) {
	            $messageElement.addClass('hidden');
	            $strengthBar.css('width', '0%');
	            $strengthBar.attr('class', 'h-full rounded-full transition-all duration-300 w-0');
	            return false;
	        }
	        
	        $messageElement.removeClass('hidden');
	
	        const isLengthValid = pwd.length >= MIN_LENGTH && pwd.length <= MAX_LENGTH;
	        const hasLetter = /[A-Za-z]/.test(pwd);
	        const hasNumber = /[0-9]/.test(pwd);
	        const hasSpecial = /[^A-Za-z0-9]/.test(pwd); 
	        
	        let message = '';
	        let strengthClass = 'weak';
	        let barWidth = '33%';
	        let isValid = false;
	
	        if (!isLengthValid) {
	        	message = '비밀번호는 ' + MIN_LENGTH + '자 이상 ' + MAX_LENGTH + '자 이하여야 합니다.';
	            strengthClass = 'weak';
	            barWidth = '33%';
	        } else if (hasLetter && hasNumber && hasSpecial) {
	            // 모든 조건 만족
	            message = '안전한 비밀번호입니다.';
	            strengthClass = 'strong';
	            barWidth = '100%';
	            isValid = true;
	        } else {
	            // 길이만 만족하고 복잡성 미달
	            message = '영문, 숫자, 특수문자를 모두 포함해야 합니다.';
	            strengthClass = 'medium';
	            barWidth = '66%';
	        }
	        
	        // UI 업데이트
	        $messageElement.text(message); // .text() 사용
	        $messageElement.removeClass('error success');
	        $messageElement.addClass(isValid ? 'success' : 'error');
	        
	        $strengthBar.css('width', barWidth);
	        $strengthBar.attr('class', `h-full rounded-full transition-all duration-300 ${strengthClass}`);
	
	        return isValid;
	    }
	    
	 	// ------------------------- 실시간 비밀번호 일치 확인 함수 (jQuery 적용) -------------------------
	    function checkPwdMatchRealTime() {
		    const newPwd = $('#new-pwd').val();
		    const newPwdConfirm = $('#new-pwd-confirm').val();
		    const $errorDiv = $('#pwd-match-error');
		    const $successDiv = $('#pwd-match-success');
		    
		    $errorDiv.hide();
		    $successDiv.hide();
		    
		    // Case 1: 두 필드 중 하나라도 비어있으면 (유효성 불충분)
		    if (newPwd.length === 0 || newPwdConfirm.length === 0) {
		        return false;
		    } 
	
		    // Case 2: 두 필드가 모두 채워져 있지만, 값이 일치하지 않는 경우
		    if (newPwd !== newPwdConfirm) {
		        $errorDiv.show(); 
		        return false;
		    } 
		    
		    // Case 3: 두 필드가 모두 채워져 있고, 값이 일치하는 경우 (성공)
		    if (newPwd === newPwdConfirm) {
		        $successDiv.show(); 
		        return true;
		    }
		    
		    return false;
		}
	
	    // ------------------------- 탭 전환 함수 (jQuery 적용) -------------------------
	
	    function changeFindSubPage(mode) {
	        const $idFormContainer = $('#find-id-form');
	        const $pwdFormContainer = $('#find-pwd-form');
	        
	        const $idTab = $('#tab-find-id');
	        const $pwdTab = $('#tab-find-pwd');
	        
	        if (mode === 'findId') {
	            $idFormContainer.removeClass('hidden');
	            $pwdFormContainer.addClass('hidden');
	            
	            $idTab.addClass('tab-active');
	            $pwdTab.removeClass('tab-active');
	        } else if (mode === 'findPwd') {
	            $idFormContainer.addClass('hidden');
	            $pwdFormContainer.removeClass('hidden');
	            
	            $idTab.removeClass('tab-active');
	            $pwdTab.addClass('tab-active');
	        }
	        currentFindMode = mode;
	    }
	    
	    // ------------------------- 아이디 찾기 AJAX (jQuery.post 사용) -------------------------
	
	    function handleFindIdAjax(e) {
	        e.preventDefault(); 
	        if (isFinding) return false;
	        isFinding = true;
	
	        const url = 'findId';
	        const name = $('#find-id-name').val();
	        const email = $('#find-id-email').val();
	        
	        const $form = $('#find-id-form');
	        const $errorDiv = $('#find-id-error');
	        const $resultArea = $('#find-id-result-area'); // 결과 영역 컨테이너
	        const $inputArea = $('#find-id-input-area'); // 입력 폼 영역
	        const $idDisplayContainer = $('#found-id-display'); // ⭐ 아이디 리스트를 표시할 컨테이너
	     	// ⭐ 새로 추가된 ID를 사용하여 메시지 표시 요소를 선택
	        const $messageDisplay = $('#find-id-result-message');
	     	// 유효성 검사 (필요에 따라 추가)
	        if (!name.trim() || !email.trim()) {
	            $errorDiv.text('이름과 이메일을 모두 입력해주세요.').removeClass('hidden');
	            isFinding = false; // 추가: 유효성 검사 실패 시 플래그 해제
	            return;
	        }

	        // 로딩 상태 설정 (폼 비활성화)
	        $errorDiv.addClass('hidden').text('');
	        $form.find('input, button').prop('disabled', true);
	
	        // jQuery의 $.post()는 간결한 POST 요청에 적합합니다.
	        $.post(url, { memberName: name, email: email })
		        .done(function(data) {
		            if (data.status === 'success') {
		            		// ⭐ 핵심 변경: 찾은 아이디 리스트 (배열)를 추출합니다.
		                const foundIds = data.foundIds;
		            
		             	// 1. 메시지 설정 (아이디 개수에 따라)
		                let message;
		                if (foundIds.length === 1) {
		                    message = '회원님의 아이디를 찾았습니다.';
		                } else { // 0개 또는 2개 이상일 때 (여기서는 success로 왔으므로 2개 이상)
		                    message = '입력하신 정보로 총 ' +foundIds.length +'개의 아이디가 조회되었습니다.';
		                }
		                
		                // ⭐ ID를 사용한 메시지 업데이트
		                $messageDisplay.html(message);
		             	// 2. 아이디 리스트 동적 생성 및 삽입 (반복 처리)
		                $idDisplayContainer.empty(); // 기존 내용 비우기
		                
		                let htmlContent = '';
		                // ⭐ foundIds 리스트를 반복하여 HTML을 동적으로 생성합니다.
		                foundIds.forEach(function(id) {
		                    // 각 아이디를 result-id 클래스로 감싸서 추가
		                    // margin: 0.5rem auto; 는 result-id가 가운데 정렬되도록 돕습니다.
		                    htmlContent += '<div class="result-id mb-2" style="margin: 0.5rem;">'+ id + '</div>';
		                });
		                
		                $idDisplayContainer.html(htmlContent); // 생성된 HTML을 컨테이너에 삽입
		             	// 3. ⭐ 영역 표시 전환: 성공했을 때만 확실하게 숨김/표시 처리
		                $inputArea.addClass('hidden');    // 입력 폼 영역 숨김 처리
		                $resultArea.removeClass('hidden');
		                
		            } else if (data.status === 'fail') {
		                $errorDiv.html('⚠️ ' + (data.message || '일치하는 정보가 없습니다.')).removeClass('hidden');
		            }
		        })
		        .fail(function(jqXHR, textStatus, errorThrown) {
		            console.error('아이디 찾기 오류:', errorThrown);
		            $errorDiv.html('🚫 서버와의 통신에 실패했습니다. 잠시 후 다시 시도해 주세요.').removeClass('hidden');
		        })
		        .always(function() {
		        	// 요청 완료 시 (성공/실패 무관)
		            $form.find('input, button').prop('disabled', false); // 폼 다시 활성화
		            isFinding = false; // 플래그 해제
		        });
	
	        return false;
		}
     	// 폼 제출 이벤트와 함수 연결 (예시)
        $(document).ready(function() {
            $('#find-id-form').on('submit', handleFindIdAjax);
        });
	
	    // ------------------------- 비밀번호 찾기 AJAX 플로우 (jQuery.ajax 사용) -------------------------
	
	    /**
	     * [PWD 1단계] ID/Email로 회원 존재 여부 확인 후 2단계로 이동
	     */
	    function handleFindPwdStep1(e) {
	        e.preventDefault(); 
	        if (isFinding) return false;
	        isFinding = true;
	        
	        const url = 'findPwd';
	        const memberId = $('#find-pwd-id').val();
	        const email = $('#find-pwd-email').val();
	        const submitBtnId = 'pwd-step1-button';
	        const originalText = setLoadingState(submitBtnId, '회원 정보 확인');
	        
	        displayMessage('error', '');
	        displayMessage('success', '');
	
	        // jQuery.ajax()를 사용하여 POST 요청 및 데이터 처리
	        $.ajax({
	            url: url,
	            type: 'POST',
	            data: { memberId: memberId, email: email },
	            dataType: 'json'
	        })
	        .done(function(data) {
	            if (data.status === 'success') {
	                globalMemberId = memberId;
	                globalEmail = email;
	                
	                $('#pwd-verified-email').text(email);
	                $('#pwd-email-display').val(email);
	                
	                $('#pwd-step1').addClass('hidden');
	                $('#pwd-step2').removeClass('hidden');
	                
	                displayMessage('success', data.message);
	                
	            } else if (data.status === 'fail') {
	                displayMessage('error', data.message || '일치하는 회원 정보가 없습니다.');
	            } else {
	                throw new Error('서버 응답 형식 오류.');
	            }
	        })
	        .fail(function(jqXHR, textStatus, errorThrown) {
	            console.error('PWD 1단계 오류:', errorThrown);
	            displayMessage('error', '서버 통신에 실패했습니다. 잠시 후 다시 시도해 주세요.');
	        })
	        .always(function() {
	            resetLoadingState(submitBtnId, originalText);
	            isFinding = false;
	        });
	        
	        return false;
	    }
	    
	    /**
	     * [PWD 2단계] 이메일 인증 코드 발송
	     */
	    function sendVerificationCodeForPwd() {
	    	if (isFinding || globalEmail === '') return;
	        
	        const $sendBtn = $('#btn-send-code'); 
	        
	        // 30초 대기 중이면 재전송 시도 방지 (현재 비활성화 상태이면)
	        if ($sendBtn.prop('disabled')) { 
	        	// 재전송 대기 중인 상태(텍스트 포함)이면 API 호출 방지
	            if ($sendBtn.html().includes('재전송')) {
	                return;
	            }
	        }
	        
	        isFinding = true;
	        const submitBtnId = 'btn-send-code';
	        // ⭐ API 호출 전에 로딩 상태로 변경
	        const originalText = setLoadingState(submitBtnId, '인증 코드 받기'); 

	        displayMessage('error', '');
	        displayMessage('success', '');
	        
	        clearInterval(timerInterval);
	        clearInterval(resendInterval); 

	        $.post('sendCode', { email: globalEmail })
	        .done(function(data) {
	        	// 서버 성공 응답 직후 로딩 상태 해제 (UI 멈춤 해결)
	            resetLoadingState(submitBtnId, originalText);
	        	
	            if (data.status === 'success') {
	                displayMessage('success', data.message);
	                // ⭐ 성공 시에만 타이머 시작 (타이머가 30초 대기 텍스트로 바로 변경함)
	                startVerificationTimer(); 
	            } else {
	                displayMessage('error', data.message || '인증 코드 발송에 실패했습니다.');
	                // ⭐ 실패 시, 로딩 해제 및 텍스트를 '인증 코드 받기'로 복구
	                resetLoadingState(submitBtnId, originalText); 
	            }
	        })
	        .fail(function(jqXHR, textStatus, errorThrown) {
	            console.error('인증 코드 발송 오류:', errorThrown);
	            displayMessage('error', '서버와의 통신에 실패했습니다.');
	            // ⭐ 실패 시, 로딩 해제 및 텍스트를 '인증 코드 받기'로 복구
	            resetLoadingState(submitBtnId, originalText); 
	        })
	        .always(function() {
	            // 타이머 성공/실패 로직이 이미 버튼 상태를 처리했으므로, isFinding만 해제
	            isFinding = false; 
	        });
	    }
	    
	    /**
	     * [PWD 2단계] 인증 코드 확인
	     */
	    function verifyCodeForPwd() {
	        if (isFinding || globalEmail === '') return;
	        isFinding = true;
	        
	        const url = 'verifyCode';
	        const code = $('#pwd-verify-code').val().trim();
	        const submitBtnId = 'btn-verify-code';
	        const originalText = setLoadingState(submitBtnId, '인증 코드 확인');
	        
	        displayMessage('error', '');
	        displayMessage('success', '');
	
	        if (code.length !== 6) {
	            displayMessage('error', '6자리의 인증 코드를 정확히 입력해 주세요.');
	            resetLoadingState(submitBtnId, originalText);
	            isFinding = false;
	            return;
	        }
	
	        $.post(url, { email: globalEmail, code: code })
	        .done(function(data) {
	            if (data.status === 'success') {
	                displayMessage('success', data.message);
	                
	                clearInterval(timerInterval);
	                $('#verification-timer').text('인증 완료');
	                
	                $('#pwd-step2').addClass('hidden');
	                $('#pwd-step3').removeClass('hidden');
	                
	            } else if (data.status === 'fail') {
	                displayMessage('error', data.message || '인증 코드가 일치하지 않거나 만료되었습니다.');
	            } else {
	                throw new Error('서버 응답 형식 오류.');
	            }
	        })
	        .fail(function(jqXHR, textStatus, errorThrown) {
	            console.error('인증 코드 확인 오류:', errorThrown);
	            displayMessage('error', '서버와의 통신에 실패했습니다.');
	        })
	        .always(function() {
	            resetLoadingState(submitBtnId, originalText);
	            isFinding = false;
	        });
	    }
	    
	    /**
	     * [PWD 3단계] 새 비밀번호 재설정
	     */
	    function handleFindPwdStep3(e) {
	        e.preventDefault(); 
	        if (isFinding) return false;
	        
	        const newPwd = $('#new-pwd').val();
	        const submitBtnId = 'pwd-step3-button';
	        
	        const isAllValid = runAllPwdChecks();
	        
	        if (!isAllValid) {
	            displayMessage('error', '새 비밀번호가 요구사항을 만족하지 못하거나 비밀번호 확인이 일치하지 않습니다.');
	            return false;
	        }
	        
	        $('#pwd-same-as-old-error').hide();
	        displayMessage('error', ''); 
	        displayMessage('success', '');
	
	        isFinding = true;
	        const url = 'resetPwd'; 
	        const originalText = setLoadingState(submitBtnId, '비밀번호 재설정 완료');
	        
	
	        $.post(url, { memberId: globalMemberId, newPwd: newPwd })
	        .done(function(data) {
	            if (data.status === 'success') {
	                
	                $('#find-pwd-error, #find-pwd-success').addClass('hidden');
	                
	                $('#pwd-step3').addClass('hidden');
	                $('#pwd-final-success').removeClass('hidden');
	                
	            } else if (data.status === 'fail') {
	                // 서버에서 '새 비밀번호가 기존 비밀번호와 동일합니다.' 오류가 오면 displayMessage에서 처리됨
	                displayMessage('error', data.message || '비밀번호 재설정에 실패했습니다.');
	            } else {
	                throw new Error('서버 응답 형식 오류.');
	            }
	        })
	        .fail(function(jqXHR, textStatus, errorThrown) {
	            console.error('PWD 3단계 오류:', errorThrown);
	            displayMessage('error', '서버 통신에 실패했습니다.');
	        })
	        .always(function() {
	            resetLoadingState(submitBtnId, originalText);
	            isFinding = false;
	        });
	        
	        return false;
	    }
	
	
	    // ------------------------- 타이머 로직 (jQuery 적용) -------------------------
	    function startVerificationTimer() {
	    	const $timerDisplay = $('#verification-timer');
            const $sendBtn = $('#btn-send-code'); // 인증 코드 요청/재전송 버튼

            // ----------------------------------------------------
            // 1. 유효 시간 타이머 (예: 5분) 로직 시작
            // ----------------------------------------------------
            
            // 기존 타이머 중지 및 초기화
            clearInterval(timerInterval);
            timerSeconds = 300; // 5분 = 300초
            
            // 1초마다 업데이트
            timerInterval = setInterval(() => {
                timerSeconds--; // 전역변수 timerSeconds 사용
                
                const minutes = Math.floor(timerSeconds / 60);
                const seconds = timerSeconds % 60;
                
                // 유효 시간 표시 (예: 04:59)
                $timerDisplay.text(String(minutes).padStart(2, '0') + ':' + String(seconds).padStart(2, '0'));
                
                if (timerSeconds <= 0) {
                    clearInterval(timerInterval);
                    $timerDisplay.text('인증 시간 만료');
                 	//  인증 시간 만료 시 메시지를 사용자에게 표시
                    displayMessage('error', '⚠️ 인증 시간이 만료되었습니다. 인증 코드를 다시 받아주세요.');
                    
                    $sendBtn.prop('disabled', false).html('인증 코드 받기');
                }
            }, 1000);
            
            // ----------------------------------------------------
            // 2. 재전송 대기 타이머 (30초) 로직 시작
            // ----------------------------------------------------
            
            // 타이머 시작과 동시에 버튼 비활성화
            $sendBtn.prop('disabled', true); // 버튼 비활성화
            resendWaitSeconds = 30;
            
         	// 기존의 재전송 인터벌이 있다면 중지 (안전 장치)
            clearInterval(resendInterval);
            
         	//  템플릿 리터럴 대신 문자열 연결 사용 ⭐⭐
            $sendBtn.html('재전송 (' + resendWaitSeconds + '초)');
         
            // 1초마다 재전송 대기 시간 카운트다운
            resendInterval = setInterval(() => { // 전역 변수 resendInterval에 할당
                resendWaitSeconds--;
                
             	// 버튼 텍스트 업데이트
                $sendBtn.html('재전송 (' + resendWaitSeconds + '초)');
                
                if (resendWaitSeconds <= 0) {
                    // 30초가 지나면 인터벌 중지
                    clearInterval(resendInterval);
                    
                    // 유효 시간이 남아있다면 버튼 활성화 및 텍스트 변경
                    if(timerSeconds > 0) {
                    	$sendBtn.prop('disabled', false).html('인증 코드 재전송');
                    }
                    
                 	// 재전송 대기 종료 후, 다음 재전송을 위해 전역 변수 초기화 (선택 사항이지만 안전함)
                    resendWaitSeconds = 0;
                }
            }, 1000);
        }
	    
	    
	</script>
</body>
</html>

