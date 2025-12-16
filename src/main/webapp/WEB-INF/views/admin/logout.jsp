<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>로그아웃 완료</title>
  
  <%-- 기존 관리자 스타일 시트를 그대로 사용 --%>
  <link rel="stylesheet" href="<c:url value="/resources/css/adminStyle.css" />">
  
  <style>
    /* 전체 페이지 레이아웃: 화면 중앙 정렬 */
    body {
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        height: 100vh; /* 뷰포트 전체 높이 사용 */
        margin: 0;
        background-color: #f4f7f6; 
    }
    
    /* 메시지 컨테이너 스타일 */
    .logout-container {
        background: #fff;
        padding: 40px 60px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        text-align: center;
        max-width: 600px;
        width: 90%;
    }

    .logout-container h1 {
        color: #5a5ce8; 
        font-size: 2.5em;
        margin-bottom: 10px;
        
        /* 🚨 이 부분이 핵심 수정입니다. */
        white-space: nowrap; /* 텍스트가 한 줄로 유지되도록 강제 */
        overflow: hidden;    /* 혹시 컨테이너를 넘어가는 경우 숨김 */
        text-overflow: ellipsis; /* 너무 길면 ... 처리 (선택 사항) */
    }

    .logout-container p {
        color: #666;
        font-size: 1.1em;
        margin-bottom: 30px;
    }

    /* 메인으로 버튼 스타일 */
    .main-button {
        display: inline-block;
        margin-top: 20px;
        padding: 12px 25px;
        background: #5a5ce8; /* 메인 색상 */
        color: #fff;
        border-radius: 8px;
        text-decoration: none;
        font-weight: bold;
        transition: background 0.3s ease;
    }

    .main-button:hover {
        background: #4648cc; /* 호버 시 색상 진하게 */
    }
  </style>
</head>
<body>
    <div class="logout-container">
        <h1>🚪 로그아웃 완료</h1>
        <p>IT GO, UP GO 관리자 페이지에서 나갑니다.</p>
        
        <%-- 메인 페이지로 이동하는 링크 (Controller에서 이 페이지를 포워드하여 보여주므로, 메인 페이지 "/"로 이동해야 합니다.) --%>
        <a href="<c:url value="/" />" class="main-button">메인으로 돌아가기</a>
    </div>
    <jsp:include page="adminFooter.jsp" />
</body>
</html>