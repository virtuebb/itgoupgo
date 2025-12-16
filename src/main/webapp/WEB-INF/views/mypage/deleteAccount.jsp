<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 탈퇴</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR&display=swap" rel="stylesheet">
<style>
  
    #main-area {
        flex: 1;
        padding: 50px;
        min-width : 1600px;
		min-height : 1000px;
		background-color : #f5f5f5;
		overflow: overflow; /* 넘친 부분을 숨김 */
		text-align : center;
    }

    #content-area {
        width: 600px;
        margin: auto;
        background-color: white;
        border-radius: 10px;
        padding: 40px;
        text-align: left;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    label {
        display: block;
        font-weight: bold;
        margin: 15px 0 5px 0;
    }

    input[type="password"], textarea {
        width: 100%;
        padding: 10px;
        border-radius: 5px;
        border: 1px solid #ccc;
        margin-bottom: 20px;
        font-size: 14px;
    }

    .checkbox-container {
        margin-bottom: 15px;
        display: flex;          
 	    align-items: center;
    }

    .checkbox-container input {
        margin: 14px 8px 0px 0px;
    }

    .checkbox-container a {
        text-decoration: underline;
        color: #3182ce;
        margin-left: 5px;
    }

    button {
        width: 100%;
        padding: 12px;
        background-color: #e53e3e;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        margin-top : 70px;
    }

    button:hover {
        background-color: #c53030;
    }
    
    td > img {
	transition: transform 0.2s ease;
	}
	
	td > img:hover {
	   cursor: pointer;      /* 마우스 커서 손모양으로 변경 */
   	   transform: scale(1.1); /* 이미지 10% 확대 */
	}

</style>
</head>
<body>

<c:set var="currentPage" value="deleteAccount" scope="request"/>
<jsp:include page="myPageCommon.jsp" />

<div id="main-area">
    <h2>회원 탈퇴</h2>
    <div id="content-area">
        <form action="${pageContext.request.contextPath}/myPage/deleteAccount/delete" method="POST" onsubmit="return validateForm()">
            <label for="password">비밀번호 확인</label>
            <input type="password" id="password" name="userPwd" placeholder="비밀번호를 입력하세요" required minlength="6" maxlength="20">

            <label for="reason">탈퇴 사유 (선택)</label>
            <textarea id="reason" name="reason" placeholder="서비스 이용에 불편한 점이 있었다면 알려주세요."></textarea>

            <div class="checkbox-container">
                <input type="checkbox" id="privacy" name="privacy" required>
                <label for="privacy">
                    개인정보 처리방침에 동의합니다.
                    <a href="${pageContext.request.contextPath}/policy/privacyPolicy.jsp" target="_blank">내용보기</a>
                </label>
            </div>

            <div class="checkbox-container">
                <input type="checkbox" id="terms" name="terms" required>
                <label for="terms">
                    이용약관에 동의합니다.
                    <a href="${pageContext.request.contextPath}/policy/termsOfUse.jsp" target="_blank">내용보기</a>
                </label>
            </div>

            <div class="checkbox-container">
                <input type="checkbox" id="confirm" name="confirm" required>
                <label for="confirm">모든 정보가 삭제되며 복구할 수 없음을 이해했습니다.</label>
            </div>

            <button type="submit">회원 탈퇴하기</button>
        </form>
    </div>
</div>

<script>
function validateForm() {
    const pwd = document.getElementById('password').value.trim();
    const privacyChecked = document.getElementById('privacy').checked;
    const termsChecked = document.getElementById('terms').checked;
    const confirmChecked = document.getElementById('confirm').checked;

    if (pwd.length < 6) {
        alert('비밀번호는 최소 6자 이상이어야 합니다.');
        return false;
    }
    if (!privacyChecked) {
        alert('개인정보 처리방침에 동의해 주세요.');
        return false;
    }
    if (!termsChecked) {
        alert('이용약관에 동의해 주세요.');
        return false;
    }
    if (!confirmChecked) {
        alert('탈퇴 내용을 충분히 이해했는지 확인해 주세요.');
        return false;
    }
    return true;
}
</script>

</body>
</html>
