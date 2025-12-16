<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
          rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<jsp:include page="../common/menubar.jsp" />
  <title>오류가 발생했습니다</title>
  <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
  <style>
    /* ------------------------------------------- */
    /* 404 페이지용 Sticky Footer 및 중앙 정렬 CSS 추가 */
    /* ------------------------------------------- */
    html, body {
      height: 100%;
      margin: 0;
      padding: 0;
    }
    
    body {
      background-color: #f8f9fa;
      color: #333;
      font-family: 'Noto Sans KR', sans-serif;
      text-align: center;
      
      /* Flexbox Sticky Footer 핵심 */
      display: flex;
      flex-direction: column;
      min-height: 100vh; /* 화면 전체 높이를 사용하도록 설정 */
      padding-top: 0 !important; /* 기존 padding-top 제거 */
    }

    /* main-content는 menubar와 footer 사이의 남은 공간을 모두 차지합니다. */
    .main-content {
        flex: 1; /* 남은 공간을 모두 차지하여 푸터를 바닥으로 밉니다. */
        display: flex;
        flex-direction: column;
        justify-content: center; /* 수직 중앙 정렬 */
        align-items: center; /* 수평 중앙 정렬 */
        padding: 20px; /* 여백 추가 */
    }
    
    h1 {
      font-size: 100px;
      color: #ff4c4c;
      margin-bottom: 20px;
    }
    h3 {
        font-size: 2em;
    }
    a {
      color: #007bff;
      text-decoration: none;
    }
    a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  
  	<div class="main-content">
        <h1>⚠️ 오류가 발생했습니다</h1>
        <p>${errorMsg}</p>
        <small>${errorDetail}</small>
        <br><br>
        <a href="${pageContext.request.contextPath}/">메인으로 돌아가기</a>
    </div>
  
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  
  <jsp:include page="../common/footer.jsp" />
</body>
</html>