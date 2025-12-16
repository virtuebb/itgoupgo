<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>마이페이지 공통 대시보드 (CSS 전용)</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <!-- 폰트 및 아이콘 로드 -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap" rel="stylesheet">
    <style>
        /* ==========================================================
           1. CSS Variables & Base Styles
           ========================================================== */

        :root {
            --sidebar-width: 256px;
            --primary-color: #4f46e5; /* Indigo-600 */
            --light-bg: #eef2ff; /* Indigo-50 */
            --active-bg: #6366f1; /* Indigo-500 */
            --text-color: #3730a3; /* Indigo-800 */
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: white;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            transition: padding-left 0.3s ease-in-out;
            min-width: 320px; /* 모바일 최소 너비 고려 */
            
        }

     
        @media (min-width: 1024px) { 
            body {
                padding-left: var(--sidebar-width);
            }
        }

        /*  2. Sidebar Styles & :target Logic (핵심 슬라이드 구현) */
        
        #sidebar-menu {
            width: var(--sidebar-width);
            background-color: var(--light-bg);
            padding: 24px 0;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.2);
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            z-index: 50;
            overflow-y: auto;
            
            /* 슬라이드 애니메이션 설정 */
            transform: translateX(0); 
            transition: transform 0.3s ease-in-out;

            /* 모바일 환경에서는 기본적으로 숨김 */
            transform: translateX(calc(var(--sidebar-width) * -1)); 
        }

        /* 데스크톱에서는 항상 보이게 설정 */
        @media (min-width: 1024px) { 
            #sidebar-menu {
                transform: translateX(0);
            }
        }

     

     

 
        
        /*Header & Navigation Styles========================================================== */

        

        .toggle-button {
            display: none; /* 기본적으로 숨김 */
            background: none;
            border: none;
            cursor: pointer;
            padding: 0;
            color: #374151;
            text-decoration: none; /* a 태그 스타일 제거 */
            font-size: 24px;
            line-height: 1;
        }
        

        .page-title {
            font-size: 28px;
            font-weight: bold;
            color: #1f2937;
        }

        /* Profile & Menu Item Styles */

        .profile-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 40px;
            padding: 16px 0;
            border-bottom: 1px solid #dcdfe5;
        }

        .profile-image-container {
            width: 200px;
            height: 120px;
            overflow: hidden;
            margin-bottom: 12px;
      
        }

        .profile-name {
            font-size: 20px;
            font-weight: bold;
            color: var(--text-color);
        }

        .menu-nav {
            display: flex;
            flex-direction: column;
            gap: 4px;
            padding: 0 16px;
        }

        .menu-item {
            display: flex;
            align-items: center;
            width: 100%;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.2s;
            cursor: pointer;
            /* a 태그의 기본 스타일 제거 */
            text-decoration: none; 
            color: var(--primary-color);
        }
        
        .menu-item-icon {
            width: 20px;
            height: 20px;
            margin-right: 12px;
        }

        .menu-item:hover {
            background-color: #c7d2fe; 
        }

        /* 활성 메뉴 스타일 (실제로는 서버에서 .menu-item-active 클래스를 동적으로 주입해야 함) */
        .menu-item-active {
            background-color: var(--active-bg);
            color: white !important; /* a 태그 색상 강제 오버라이드 */
            font-weight: 600;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        .menu-item-danger {
            color: #dc2626; /* Red-600 */
        }
        
        .menu-item-danger:hover {
            background-color: #fee2e2;
        }

        .menu-item-danger.menu-item-active {
            background-color: #dc2626;
            color: white !important;
        }

        
        .menu-item-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 20px;
            height: 20px;
            margin-right: 12px;
            font-size: 16px; /* 이모지 크기 조정 */
        }

        /* -------------------------------------------
           Main Content Area
           ------------------------------------------- */
        
        #main-content-area {
            padding: 40px 24px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .content-box {
            background-color: white; 
            padding: 30px; 
            border-radius: 10px; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

    <!-- 1. Sidebar (메뉴 바) - ID는 :target의 대상이 됩니다. -->
    <aside id="sidebar-menu">
        <!-- 모바일 닫기 버튼 (뒤로가기 해시를 제거합니다) -->
        <a href="#" class="toggle-button" style="position: absolute; top: 18px; right: 24px; font-size: 30px; color: #1f2937;">
            &times; <!-- 닫기 아이콘 -->
        </a>

        <!-- 프로필 섹션 -->
        <div class="profile-section">
            
 			<img src="${pageContext.request.contextPath}/resources/images/itgoupgo_logo.png" alt="로고"
 			class="profile-image-container">
            
            <span class="profile-name">${sessionScope.loginUser.memberNick}</span>
        </div>

        <!-- 메뉴 네비게이션 -->
		<nav class="menu-nav">
		    
		    <a href="${pageContext.request.contextPath}/myPage" 
		       class="menu-item ${currentPage eq 'myPage' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-user"></span>
		        내 정보 조회 및 수정
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/pwdEdit" 
		       class="menu-item ${currentPage eq 'pwdEdit' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-key"></span>
		        비밀번호 수정
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/myPost"
		       class="menu-item ${currentPage eq 'myPost' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-list"></span>
		        내 글 조회
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/myReply" 
		       class="menu-item ${currentPage eq 'myReply' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-message"></span>
		        내 댓글 조회
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/myBookmark" 
		       class="menu-item ${currentPage eq 'myBookmark' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-bookmark"></span>
		        내 북마크
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/myLike" 
		       class="menu-item ${currentPage eq 'myLike' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-heart"></span>
		        내 좋아요
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/message/messageBox" 
		       class="menu-item ${currentPage eq 'messageBox' ? 'menu-item-active' : ''}"
		       onclick="window.open(this.href, '쪽지함', 'width=560, height=800'); return false;">
		        <span class="menu-item-icon icon-mail"></span>
		        쪽지함
		    </a>
		    
		    <a href="${pageContext.request.contextPath}/myPage/deleteAccount" 
		       class="menu-item menu-item-danger ${currentPage eq 'deleteAccount' ? 'menu-item-active' : ''}">
		        <span class="menu-item-icon icon-logout"></span>
		        회원탈퇴
		    </a>
		    
		    <a href="${pageContext.request.contextPath}" class="menu-item">
		        <span class="menu-item-icon icon-home"></span>
		        홈으로 가기
		    </a>
		</nav>
    </aside>


   
</body>
</html>