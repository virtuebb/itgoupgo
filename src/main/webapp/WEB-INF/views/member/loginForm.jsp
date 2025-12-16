<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>IT GO UP GO - 로그인</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<script src="https://unpkg.com/lucide@latest"></script>
<style>
 	/* 커스텀 컬러 정의 및 기본 스타일 */
    :root {
        /* 색상 팔레트 유지 */
        --color-bg: #F2F2F2;     /* 배경색: 밝은 회색 */
        --color-text: #0D0D0D;   /* 텍스트색: 거의 검은색 */
        --color-card: #FFFFFF;   /* 카드 배경색: 순수 흰색 */
        --color-primary: #A094F2; /* 연보라 - 메인 액션 */
        --color-secondary: #BFA07A; /* 브라운 골드 - 보조 액션/경계 */
        --color-alert: #C00000;  /* 경고/오류 */
    }
    
    body {
        /* font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Oxygen, Ubuntu, Cantarell, "Open Sans", "Helvetica Neue", sans-serif; */
        /* ? 기본 폰트 설정 안함 font-family 로 설정 */
        background-color: var(--color-bg);
        color: var(--color-text);
        /* 브라우저 기본값 무력화
           기본적으로 margin : 8px정도 있음
           없어도 육안으로 보기에는 차이 없음
        */
        margin: 0;
    }

    /* --- 1. 기본 레이아웃 & 요소들 --- */
    /* 메뉴바 세로 길이가 커지면absolutely 중앙정렬로는 한계. */
    .main-layout {
        /* 화면 전체 높이 확보 */
        /* 100vh는 화면 높이를 기준으로, 100%는 부모 요소의 높이를 기준으로 할당됨
           없으면 정렬이 안된다.
        */
        min-height: 100vh;
        /* 1rem */
        padding: 1rem;
        /* 모바일 고려해서 화면 끝에 안붙도록 공간 확보 */
        
        /* Flexbox를 사용하여 자식 요소를 정렬합니다. */
	    display: flex;
	    justify-content: center; /* 수평 중앙 정렬 */
	    align-items: center;     /* 수직 중앙 정렬 */
	    
	    /* 폼이 길어질 경우 스크롤을 허용합니다. */
	    padding-top: 5rem; /* 메뉴바/헤더 여백 확보 */
	    padding-bottom: 5rem; /* 하단 여백 확보 */
    }

    .auth-card {
        /* 반응형 너비 */
        width: 100%;
        max-width: 28rem; /* 최대 크기 제한*/

        /* ------------------------------------------ */

        background-color: var(--color-card);
        padding: 2rem; /* 카드 내부 여백 주기*/
        border-radius: 0.75rem; /* 카드 테두리 깎기 */
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05), /* 첫번째 그림자 (크고 부드러움)*/
                    0 4px 6px -4px rgba(0, 0, 0, 0.05); /* 두번째 그림자 (작고 선명함)*/
        /* 여러 개의 그림자를 줬다(Tailwind CSS 기법 참고)
            박스 주변 그림자 주기 
            box-shadow 순서대로 x,y,blur,spread,color
            blur 가 0이면 그림자가 없다.
            rgba(0,0,0,0.05)는 검은색에 5% 투명도 적용
        */
        border: 1px solid var(--color-bg); /* 살짝 카드 테두리 회색 실선 주기 */
        
        /* absolute를 사용하더라도 박스 모델을 유지하여
           padding과 border가 너비 초과 안하고
           지정된 너비 안에 포함되도록 하는 설정
        */
        box-sizing: border-box; 
    }
    
    /* 미디어 쿼리 (폰으로 볼 때) */
    @media (max-width: 640px) {
        .auth-card {
            /* 1.5rem */
            padding: 1.5rem; 
            /* 모바일 환경에서 좌우 여백을 위해 max-width를 크기에 맞춰 조정 */
            max-width: calc(100% - 2rem); 
            /* 여백  좌측 1rem 우측 1rem 주기*/
        }
    }

    /* --- 2. 글자와 간격 조절 --- */
    .text-center { text-align: center; }
    /* 텍스트 가운데 정렬 */
    .text-3xl { font-size: 1.875rem; line-height: 2.25rem; }
    /* 매우 큰 텍스트(extra large) (약 30px) */
    .text-sm { font-size: 0.875rem; line-height: 1.25rem; }
    /* 작은 텍스트(small) (약 14px) */
    .text-xs { font-size: 0.75rem; line-height: 1rem; }
    /* 매우 작은 텍스트(extra small) (약 12px)*/
    .font-bold { font-weight: 700; }
    /* 굵은 폰트 */
    .font-medium { font-weight: 500; }
    /* 중간 폰트 */
    .font-semibold { font-weight: 600; }
    /* 약간 굵은 폰트 */

    /* 자주 사용하는 간격 설정 */
    .mb-8 { margin-bottom: 2rem; }
    .mb-6 { margin-bottom: 1.5rem; }
    .mb-4 { margin-bottom: 1rem; }
    .mb-3 { margin-bottom: 0.75rem; }
    .mt-4 { margin-top: 1rem; }
    .mt-3 { margin-top: 0.75rem; }
    .mt-1 { margin-top: 0.25rem; }

    /* 숫자가 높을 수록 어둡고 진함 */
    .text-gray-600 { color: var(--color-text);
                     opacity: 0.6; /* 60%의 투명도 */ } 
    /* 보조 텍스트 색상 : 어두운 회색 */

    .text-gray-700 { color: var(--color-text); } 
    /* 텍스트 색상 : 거의 검은색 #0D0D0D */
    
    .logo-size { width: 16rem; height: 4rem; } 
    /* 로고 사이즈 */
    
    /* 오류 메시지 스타일 */
    .error-message { 
        color: var(--color-alert); 
        font-size: 0.75rem; /* text-xs */
        margin-top: 0.25rem; /* mt-1 */
    }

    /* --- 3. Flexbox 사용 --- */
    .flex { display: flex; }
    .items-center { align-items: center; }
    /* 세로 방향 기준으로 정렬 */
    .justify-center { justify-content: center; }
    /* justify-content : center :  ABC  */
    .justify-between { justify-content: space-between; }
    /* justify-content : between : A  B  C */
    
    /* 소셜 버튼 간격 강화 (gap-4 equivalent) */
    .flex-row-gap-4 {
        display: flex; /* 기본 content 값은 flex-start : 왼쪽 abc */
        /* 1rem */
        gap: 1rem; 
    }

    .relative { position: relative; }
    .absolute { position: absolute; }


    /* --- 4. 버튼 & 액션 --- */

    /* 모든 기본 버튼 설정*/
    .btn-base {
        width: 100%;
        /* 버튼이 부모 요소 전체 너비를 꽉 채우게 설정 */
        padding: 0.75rem 1rem;
        /* 내부 여백 설정*/
        border-radius: 0.5rem;
        /* 버튼 모서리 둥글게*/
        transition: transform 0.2s, background-color 0.2s, box-shadow 0.2s;
        /* 버튼 애니메이션 효과 마우스 올리거나 클릭할 때 변화 */
        cursor: pointer;
        /* 갖다대면 손가락 모양 */
        box-sizing: border-box;
        /* padding과 border가 width:100% 안에 포함되게 함 레이아웃 깨짐 방지 */
        border: none;
        /* 기본 HTML 버튼이 가지고 있는 기존 검은 테두리 제거 */
        text-align: center;
        /* 텍스트 중앙정렬 */
    }
    
    /* 각 페이지의 메인 버튼
        (로그인, 회원가입하기, 아이디 찾기, 이메일 받기)
    */
    .btn-primary { 
        background-color: var(--color-primary);
        /* 버튼 배경색 설정 : #A094F2; 연보라 */
        color: #FFFFFF;
        /* 버튼 내부 텍스트 색상 흰색 설정 */
        font-weight: 600;
        /* 텍스트 굵기 : 약간 굵은 폰트 */
        box-shadow: 0 4px 10px -1px rgba(160, 148, 242, 0.3); 
        /* 버튼 아래에 그림자 부여 내용은 위 주석 참조 */
    }

    /* 각 페이지의 메인 버튼 갖다 댔을 때 반응 */
    .btn-primary:hover {
        background-color: #8F84E0; 
        /* 짙은 보라색으로 변경*/
        transform: translateY(-1px);
        /* 갖다 댔을때 살짝 위로 이동 */
        box-shadow: 0 6px 15px -1px rgba(160, 148, 242, 0.4);
        /* 그림자 더 크게 부여 */
    }
    
    /* 각 페이지의 메인 버튼 눌렀을 때 반응 */
    .btn-primary:active {
        background-color: #7A6ED5;
        /* 더 짙은 보라색으로 변경*/
        transform: translateY(1px);
        /* 갖다댔을 때 올라갔던 버튼을 다시 1픽셀 아래로 이동 */
    }

    /* 소셜 버튼(기능 연동 실패시 삭제) */
    .btn-social {
        padding: 0.625rem 1rem;
        /* 내부 여백 설정(가로, 세로 여백) */
        border-radius: 0.5rem;
        /* 테두리 깎기*/
        border: 1px solid #D1D5DB; 
        /* 테두리 얇은 색 부여*/
        color: var(--color-secondary); 
        /* 보조 색 부여 */
        background-color: var(--color-card);
        /* 카드 배경 색 (흰색 #FFFFFF;)*/
        transition: background-color 0.15s, border-color 0.15s, color 0.15s;
        /* hover나 action 변화 할 때 변화하는 애니메이션 시간*/
        display: flex;
        /* flex 컨테이너 설정*/
        align-items: center;
        /* 텍스트 중앙 정렬(세로 기준) : 없으면 default : baseline */
        justify-content: center; 
        /* 텍스트 중앙 정렬(가로 기준): 없으면 default : flex-start*/
        font-weight: 500;
        /* 글자 중간 폰트 */
        flex-grow: 1; 
        /* 버튼이 사용가능한 공간을 최대로 채우도록 함 (디폴트 값 0)
            없으면 다 안채워서 가로 크기 작아짐(세로 상관 x : padding과 내부 컨텐츠에 의해 결정)
        */
    }
    
    /* 소셜 버튼 갖다댔을 때*/
    .btn-social:hover {
        background-color: var(--color-bg); 
        /* 배경색 : 밝은 회색 #F2F2F2; */
        border-color: var(--color-primary);
        /* 테두리색 : #A094F2; */
        color: var(--color-primary); 
        /* 텍스트색 : #A094F2; */
    }
    
    /* 소셜 아이콘(깃허브, 구글) 크기 설정 (너무 크게 설정하면 일정이상 안커지고 버튼 크기만 커짐) */
    .icon-size { width: 1.25rem; height: 1.25rem; margin-right: 0.5rem; }

	/* 인증 완료 상태 버튼 스타일 */
	.btn-success-verified {
	    background-color: #4CAF50 !important; /* 초록색 */
	    color: #FFFFFF !important;
	    cursor: default !important;
	    box-shadow: 0 4px 10px -1px rgba(76, 175, 80, 0.3); 
	}

    /* --- 5. form 안의 input field(설명 텍스트) 스타일 정의 */
    /* 이메일, 비밀번호, 사용할 닉네임 등과 같은 텍스트 설정 */
    .input-label {
        display: block;
        /* label block요소로 변경 */
        font-size: 0.875rem;
        /* 글자 크기 약 14px */
        font-weight: 500;
        /* 글꼴 크기 중간 */
        margin-bottom: 0.25rem; 
        /* input 박스와 약간의 거리를 확보 */
        
    	color: var(--color-text) !important;
    	/* 다크 모드에서도 색상 고정 */
    }

    /* input 태그 기본 스타일 */
    .input-style {
        width: 100%;
        /* 입력 필드가 부모 요소의 전체 너비를 차지하게 설정 */
        padding: 0.625rem 1rem;
        /* 위아래 / 좌우 공간 설정 */
        border-radius: 0.5rem;
        /* 테두리 깎기 */
        outline: none;
        /* 눌렀을 때 기본 경계선 색 제거 */
        transition: border-color 0.15s, box-shadow 0.15s;
        /* 테두리 색상과 그림자가 변경될 때 부드럽게 변하게 만듦 */
        background-color: var(--color-card);
        /* 배경색 : #FFFFFF 흰색 */
        color: var(--color-text);
        /* 텍스트 색 : #0D0D0D 검은색 */
        border: 1px solid #E0E0E0; 
        /* 테두리 색 */
        box-sizing: border-box;
        /* width: 100%을 설정 했을 때 padding과 border가
            그 100% 너비 안으로 포함되도록 보장
            default 값이 content-box; 인데 padding 과 border를
            기본 크기에 추가로 더해져 부모 요소 크기보다 커질 수 있음 
        */
    }

    /* 눌렀을 때 색깔 바꾸기 */
    .input-style:focus {
        border-color: var(--color-primary);
        /* #A094F2; : 연보라색 테두리*/
        box-shadow: 0 0 0 2px rgba(160, 148, 242, 0.3); 
        /* 위에 box-shadow 설명 참조 */
    }
    
    /* 체크박스 스타일 설정(자동 로그인 체크박스) */
    .form-checkbox-style {
        appearance: none;
        /* 브라우저가 기본적으로 제공하는 체크박스 모양 제거 */
        width: 1rem; height: 1rem;
        /* 체크박스 크기 설정*/
        background-color: #F8F8F8;
        /* 체크박스 배경색을 아주 연한 회색으로 설정 */ 
        border: 1px solid #D1D5DB;
        /* 얇고 연한 회색 테두리 추가해서 경계 설정 */
        border-radius: 0.25rem;
        /* 모서리 살짝만 둥글게 만들기 */
        margin-right: 0.5rem;
        /* 체크박스 오른쪽에 여백 줘서 자동 로그인이랑 거리 벌리기 */
        cursor: pointer;
        /* 갖다대면 손가락 모양되게 설정 */
        transition: background-color 0.2s, border-color 0.2s;
        /* 애니메이션 설정 */
    }

    /* 체크박스 눌렀을 때 색깔 설정 */
    .form-checkbox-style:checked {
        background-color: var(--color-primary);
        border-color: var(--color-primary);
        /* 배경, 테두리 둘다 #A094F2; : 연보라색 테두리 */
    }

    /* input 안에 들어가는 텍스트 왼쪽 여백 줌(아이콘과 겹치면 안되서 여유롭게 설정)
    */
    .input-style-icon-padding {
        padding-left: 2.5rem;
    }

    /* 아이콘 크기 설정 */
    .w-4 { width: 1rem; } 
    .h-4 { height: 1rem; }
    
    /* 아이콘 왼쪽 여백 설정 */
    .left-3 { left: 0.75rem; } 
    
    /* top-half 와 transform-y-half는 
        문자 이모티콘과 자물쇠 이모티콘 중앙정렬 하는데 사용
    */
    .top-half { top: 50%; }
    .transform-y-half { transform: translateY(-50%); }
    

    /* 이메일 비밀번호 아이콘 색깔 설정 */
    .text-icon-gray { color: var(--color-text); opacity: 0.5; }



    /* --- 6. 로그인/회원가입/계정 찾기 탭 설정 --- */
    .tab-container {
        display: flex;
        /* 내부 요소 수평 방향으로 나란히 설정*/
        justify-content: center;
        /* 컨테이너 중앙에 위치시킴. 없으면 flex-start */
        margin-bottom: 1.5rem;
        /* 아래쪽 input 영역과 여백 설정 */
        font-weight: 500;
        /* 텍스트 굵기 설정 */
        /* border: none; */
        /* 테두리 제거 실질 적용 안됨 */ 
        /* font-size : 1rem; */
        /* button의 고집 실질 적용 안됨 */
    }

    .tab-button {
        padding: 0.5rem 1rem;
        /* 버튼 내부 상하 좌우 여백 설정 */ 
        color: #6B7280; 
        /* 텍스트 색상을 회색으로 변경 (비활성 탭 색상) */
        transition: color 0.15s;
        /* 색상 변경 시 0.15초 동안 부드럽게 전환되도록 설정 (hover 효과) */
        cursor: pointer;
        /* 마우스 커서 갖다대면 손가락 모양으로 변경 */
        border: none;
        /* div와 달리 button은 기본 테두리 스타일을 갖고 있는데 이를 제거 */
        background: none; 
        /* button 기본 배경색 제거 */ 
        font-size : 1rem;
        /* 폰트 크기 설정 */
        border-bottom: 2px solid transparent;
        /* transparent : 완전히 투명한 검은색 rgba(0, 0, 0, 0)
            active 상태 일때 border-bottom 2px 줄건데 비활성화 탭에는 안주면 밑으로 내려가보임 
        */
    }
    /* 비활성 탭에 마우스를 올렸을 때(hover) 연보라색 으로 변경 */
    .tab-button:hover:not(.tab-active) {
        color: var(--color-primary);
    }
    /* 활성화 상태 탭 스타일 설정 */
    .tab-active {
        color: var(--color-primary);
        /* 텍스트 색 연보라색으로 설정 */
        border-bottom: 2px solid var(--color-primary);
        /* 밑에 연보라색 밑줄 표시*/
        font-weight: 600;
        /* 좀 더 굵게 설정*/
    }
    
    /* --- 7. 링크와 기타 유틸리티 --- */
    .hidden { display: none !important; }
    a { text-decoration: none; transition: color 0.15s; }
    /* a 태그 밑에 밑줄 제거 */
    
    .link-secondary { color: var(--color-secondary); }
    /* secondary 색 브라운 골드 : #BFA07A;
        실제로 아이디/비밀번호 찾기에서는 color primary 색으로 덮어써서 당장에는 필요 없긴함.
    */
    
    .link-secondary:hover { color: var(--color-primary); text-decoration: underline; }
    /* 기본적으로 a 태그에 밑줄을 제거 했지만 가져다 댔을 때만 밑줄 생성*/
    
    /* 탭 버튼과 모든 링크의 밑줄 제거 (부트스트랩 보다 우선순위 높이기) */
	.auth-card a,
	.auth-card a:hover,
	.auth-card a:active {
    	text-decoration: none; 
    	/* transition: color 0.15s */ /* 색깔 변화가 아마 없을걸?? */ 
    	/* !important 없이 우선순위로 덮어쓰기 */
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

            <c:if test="${ not empty signupSuccess }">
                <div class="success-banner">
                    <i data-lucide="check-circle" class="success-icon"></i>
                    <p class="m-0">${ signupSuccess }</p>
                </div>
            </c:if>
            
            <c:if test="${ not empty errorMsg }">
			    <div class="error-banner">
			        <i data-lucide="alert-triangle" class="error-icon"></i> 
			        <p class="m-0">${ errorMsg }</p>
			    </div>
			</c:if>
            
            <nav class="tab-container">
                <a href="login" class="tab-button tab-active">로그인</a>
                <a href="signup" class="tab-button">회원가입</a>
                <a href="find" class="tab-button">계정 찾기</a>
            </nav>

            <div id="login-form">
            <!-- ${pageContext.request.contextPath}은 /community 를 의미할 것  -->
                <form action="${pageContext.request.contextPath}/member/login" method="POST">
                    <div class="mb-4">
                        <label for="login-id" class="input-label">아이디</label>
                        <input type="text" id="login-id" name="memberId" placeholder="아이디를 입력하세요." 
                            class="input-style" required value="${ savedId }">
                    </div>
                    <div class="mb-6">
                        <label for="login-pwd" class="input-label">비밀번호</label>
                        <input type="password" id="login-pwd" name="memberPwd" placeholder="비밀번호를 입력하세요." 
                            class="input-style" required autocomplete="new-password">
                    </div>
                    
                    <div class="flex justify-between items-center text-xs mb-6">
                        <label class="flex items-center text-sm text-gray-700 cursor-pointer">
                            <input type="checkbox" name="saveId" class="form-checkbox-style" 
                            		<c:if test="${ idSaved }">checked</c:if>>
                            아이디 저장
                        </label>
                        <a href="find" style="color:var(--color-primary);">아이디 / 비밀번호 찾기</a>
                        <!-- CSS 충돌 인해서 보조 링크 class="link-secondary" 삭제 -->
                    </div>

                    <button type="submit" class="btn-base btn-primary mb-4">
                        로그인
                    </button>
                </form>


                
                
            </div>
            
        </div>
    </div>
    
    <script>
        // 초기 아이콘 렌더링
        $(function() {
            lucide.createIcons();
        });
        
        /* [제거됨] 기존의 alert() 호출 및 session 제거 로직은 
            캔버스 환경에서 보이지 않고, Flash Attribute의 원칙(단발성 노출)을 깨뜨릴 수 있어 제거했습니다.
            성공 메시지는 이제 인라인 배너로 표시됩니다.
        */
    </script>
</body>
</html>
