<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>비밀번호 수정 페이지</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
/* main 영역*/
	#main-area {
		min-width : 1600px;
		height : 1000px;
		background-color : white;
		display: flex;
	    flex-direction: column;
	    justify-content: center;
	    align-items: center;
	    text-align: center;
	}
	
	#content-area {
		width : 80%;
		height : 80%;
		background-color : white;
		text-align: center;
		border-radius : 10px;
		display: flex;
	    flex-direction: column;
	    justify-content: center;
	    align-items: center;
	    text-align: center;
	}
	
	
	form {
		width : 1000px;
		padding : 70px 60px 90px 0px;
  		margin : 0px 100px 100px 100px;
		border : 1px solid gray;
		border-radius : 10px;
  		box-shadow: 2px 2px 10px rgba(0,0,0,0.2);

	}
	
	form > table {
  		width : 1000px;
  	
   	} 
   	
   	form td{
   		border : none;
        padding : 8px;
        font-size : 18px;
        height : 70px;
    }
    
    table td:nth-child(2) {
   	 	text-align: right;
    }
    
    td>input {
	    font-size: 18px;
	    border : 1px solid lightgray;
	    text-align: right;
	    padding: 5px;
	    width : 250px;
	    border-radius: 5px;
	    box-shadow: 2px 2px 5px rgba(0,0,0,0.2);
	    transition: all 0.3s ease;
	
	}
	
	td > input:focus {
	    outline: none; 
	    border-color: #6B5B95;
	    box-shadow: 0 0 5px #6B5B95;
	}
	
	button {   
	    padding: 4px 25px;
	    font-size : 14px;
	   	border-radius : 5px;
	   	border : none;
   		background : linear-gradient(to right, #9189e2, skyblue);
   		color : white;
    }
    
    button:hover {
    	transform: scale(1.05);
	}
	
	/* 실시간 유효성 검사 메시지 스타일 */
	.validation-message {
	    font-size: 14px;
	    margin-top: 5px;
	    text-align: right;
	    padding-right: 10px;
	}
	
	.error-message {
	    color: #C00000;
	}
	
	.success-message {
	    color: #4CAF50;
	}
	
	.hidden {
	    display: none;
	}
</style>	
</head>
<body>
	<c:set var="currentPage" value="pwdEdit" scope="request"/>
	<jsp:include page="myPageCommon.jsp" />
	<div id="main-area">
		<h2>비밀번호 수정</h2>
		<div id="content-area">
			<br>
			<form action="${pageContext.request.contextPath}/myPage/updatePassword" method="post" onsubmit="return validatePasswordForm(event);">
				<table>
		            <tr>
		                <td>현재 비밀번호</td>
		                <td>
		                	<input type="password" id="curPwd" name="curPwd" required>
		                </td>
		            </tr>
		            <tr>
		                <td>새 비밀번호</td>
		                <td>
		                	<input type="password" id="newPwd1" name="newPwd1" required>
		                	<div id="pwd-strength-message" class="validation-message hidden"></div>
		                </td>
		             </tr>
		            <tr>
					    <td>새 비밀번호 확인</td>
					    <td>
					    	<input type="password" id="newPwd2" name="newPwd2" required>
					    	<div id="pwd-match-message" class="validation-message hidden"></div>
					    </td>
					</tr>    
				
				</table>	
				<br><br><br><br><br><br><br><br>
				<button type="submit">수정하기</button>	
								
			</form>
		</div>
	</div>
	
	<script>
		// 실시간 비밀번호 강도/복잡성 확인
		function checkPasswordStrengthRealTime() {
		    const pwd = document.getElementById('newPwd1').value;
		    const messageElement = document.getElementById('pwd-strength-message');
		    
		    if (pwd.length === 0) {
		        messageElement.classList.add('hidden');
		        return false;
		    }
		    
		    const isLengthValid = pwd.length >= 8 && pwd.length <= 16;
		    const hasLetter = /[A-Za-z]/.test(pwd);
		    const hasNumber = /[0-9]/.test(pwd);
		    const hasSpecial = /[^A-Za-z0-9]/.test(pwd); 
		    
		    let message = '';
		    let isValid = true;
		
		    if (!isLengthValid) {
		        message = '비밀번호는 8자 이상 16자 이하여야 합니다.';
		        messageElement.className = 'validation-message error-message';
		        isValid = false;
		    } else if (!hasLetter || !hasNumber || !hasSpecial) {
		        message = '영문, 숫자, 특수문자를 모두 포함해야 합니다.';
		        messageElement.className = 'validation-message error-message';
		        isValid = false;
		    } else {
		        message = '안전한 비밀번호입니다.';
		        messageElement.className = 'validation-message success-message';
		    }
		
		    messageElement.classList.remove('hidden');
		    messageElement.textContent = message;
		    return isValid;
		}
		
		// 실시간 비밀번호 일치 여부 확인
		function checkPasswordMatchRealTime() {
		    const pwd = document.getElementById('newPwd1').value;
		    const pwdConfirm = document.getElementById('newPwd2').value;
		    const messageElement = document.getElementById('pwd-match-message');
		    
		    if (pwdConfirm.length === 0) {
		        messageElement.classList.add('hidden');
		        return false;
		    }
		
		    if (pwd === pwdConfirm) {
		        messageElement.classList.remove('hidden');
		        messageElement.className = 'validation-message success-message';
		        messageElement.textContent = '비밀번호가 일치합니다.';
		        return true;
		    } else {
		        messageElement.classList.remove('hidden');
		        messageElement.className = 'validation-message error-message';
		        messageElement.textContent = '비밀번호가 일치하지 않습니다.';
		        return false;
		    }
		}
		
		// 폼 제출 시 최종 유효성 검사
		function validatePasswordForm(event) {
		    const curPwd = document.getElementById('curPwd').value;
		    const newPwd1 = document.getElementById('newPwd1').value;
		    const newPwd2 = document.getElementById('newPwd2').value;
		    
		    // 1. 현재 비밀번호 입력 확인
		    if (curPwd.trim() === '') {
		        alert('현재 비밀번호를 입력해주세요.');
		        event.preventDefault();
		        return false;
		    }
		    
		    // 2. 새 비밀번호 복잡성 검사
		    if (!checkPasswordStrengthRealTime()) {
		        alert('새 비밀번호는 8~16자, 영문/숫자/특수문자를 모두 포함해야 합니다.');
		        event.preventDefault();
		        return false;
		    }
		    
		    // 3. 비밀번호 일치 확인
		    if (!checkPasswordMatchRealTime()) {
		        alert('새 비밀번호와 비밀번호 확인이 일치하지 않습니다.');
		        event.preventDefault();
		        return false;
		    }
		    
		    // 4. 현재 비밀번호와 새 비밀번호 동일 여부 확인
		    if (curPwd === newPwd1) {
		        alert('새 비밀번호는 현재 비밀번호와 달라야 합니다.');
		        event.preventDefault();
		        return false;
		    }
		    
		    return true;
		}
		
		// 이벤트 리스너 등록
		document.addEventListener('DOMContentLoaded', function() {
		    document.getElementById('newPwd1').addEventListener('input', function() {
		        checkPasswordStrengthRealTime();
		        checkPasswordMatchRealTime();
		    });
		    
		    document.getElementById('newPwd2').addEventListener('input', checkPasswordMatchRealTime);
		});
	</script>
	
	<c:if test="${not empty sessionScope.alertMsg and sessionScope.alertMsg != ''}">
	    <script>
	        alert('${sessionScope.alertMsg}');
	    </script>
	    <c:remove var="alertMsg" scope="session"/>
	</c:if>
	
	<c:if test="${not empty errorMsg and errorMsg != ''}">
	    <script>
	        alert('${errorMsg}');
	    </script>
	</c:if>

</body>
</html>