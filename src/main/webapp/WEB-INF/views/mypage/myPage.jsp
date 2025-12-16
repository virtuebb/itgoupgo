<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>회원 정보 관리 (iOS White - 제한적 수정)</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<!-- jQuery CDN 추가 (AJAX 통신용) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
    body {
        font-family: 'Inter', sans-serif;
        background-color: #F8F8F8;
        margin: 0;
        min-height: 100vh;
    }

    #main-area {
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 1.5rem; 
    }

    #main-area > h2 {
        font-size: 2.25rem; 
        font-weight: 800; 
        margin-bottom: 3rem;
        color: #1F2937; 
        letter-spacing: -0.025em; 
    }
    
    #content-area {
        width: 100%;
        max-width: 50rem;
        background-color: #FFFFFF; 
        border-radius: 0.75rem; 
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -2px rgba(0, 0, 0, 0.06);
        overflow: hidden;
    }

    #content-area > h6 {
        font-size: 0.75rem; 
        color: #9CA3AF;
        padding: 1.5rem;
        padding-top: 2rem; 
        text-align: right; 
        background-color: #FFFFFF;
        border-bottom: 1px solid #F3F4F6; 
        font-weight: 500; 
    }

    .data-block {
        display: flex;
        flex-direction: row;
        justify-content: space-between;
        align-items: center;
        padding: 1.75rem 2rem;
        border-bottom: 1px solid #E5E7EB; 
        transition: all 0.2s ease-in-out;
    }
    
    .data-block.interactive:hover {
        background-color: #F9FAFB; 
        box-shadow: 0 0 0 1px #D8B4FE; 
        transform: translateY(-1px); 
        cursor: pointer;
    }

    .data-block:not(.interactive) {
        cursor: default;
    }

    .data-label {
        font-weight: 500;
        color: #9CA3AF;
        letter-spacing: 0.05em;
        text-transform: uppercase;
        font-size: 0.75rem; 
        margin-bottom: 0.25rem;
    }

    .data-value-group {
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        flex-grow: 1; 
    }
    
    .data-value-display {
        color: #1F2937; 
        font-size: 1.125rem; 
        font-weight: 600; 
        padding: 0.25rem 0; 
        display: inline-block;
    }
    
    .read-only-value {
        color: #9CA3AF; 
        font-size: 1rem;
        font-weight: 400;
        cursor: default;
        padding: 0.35rem 0; 
        display: inline-block;
    }

    #textDisplay7 {
        font-family: 'SF Mono', 'Consolas', 'Courier New', monospace;
        margin-top: 0.25rem;
    }

    .editable-input {
        outline: none;
        transition: all 0.2s ease-in-out;
        background-color: #F9FAFB; 
        color: #1F2937; 
        border: 1px solid #D1D5DB; 
        width: 100%; 
        text-align: left; 
        padding: 0.35rem 0.75rem; 
        font-size: 1.125rem;
        font-weight: 600;
        border-radius: 0.5rem; 
    }
    
    .editable-input:focus {
        border-color: #A78BFA; 
        box-shadow: 0 0 0 3px rgba(167, 139, 250, 0.4); 
    }

	/* 주소 검색 버튼을 위한 submit-button 오버라이드 (인라인 스타일 대신 사용 가능) */
    #address-search-button {
        padding: 0.35rem 1rem; 
        font-size: 1rem; 
        font-weight: 500; 
        border-radius: 0.5rem; 
        flex-shrink: 0; 
        min-width: 80px;
    }

    .chevron-icon {
        width: 1.25rem;
        height: 1.25rem; 
        color: #9CA3AF;
    }

    #content-area > form > div.submit-area {
        padding-top: 2.5rem; 
        padding-bottom: 2rem; 
        text-align: center; 
        background-color: #F9FAFB; 
        border-top: 1px solid #F3F4F6; 
    }
  
    .submit-button {
        padding: 0.75rem 3rem;
        background-color: #D946EF; 
        color: #FFFFFF; 
        font-weight: 700;
        border-radius: 9999px;
        font-size: 1.125rem;
        box-shadow: 0 10px 15px -3px rgba(217, 70, 239, 0.3), 0 4px 6px -4px rgba(217, 70, 239, 0.3);
        transition: all 0.2s ease-in-out; 
        letter-spacing: 0.025em; 
        border: none;
    }

    .submit-button:hover {
        background-color: #C026D3; 
        transform: scale(1.03); 
    }

    .submit-button:active {
        transform: scale(1.0);
    }
    
    /* 실시간 유효성 검사 메시지 스타일 */
    .validation-message {
        font-size: 0.75rem;
        margin-top: 0.5rem;
        font-weight: 500;
    }
    
    .error-message {
        color: #C00000;
    }
    
    .success-message {
        color: #4CAF50;
    }
    
    .hidden {
        display: none !important;
    }
    
    
</style>
</head>
<body class="min-h-screen">
    <c:set var="currentPage" value="myPage" scope="request"/>
	<jsp:include page="myPageCommon.jsp" />
    <div id="main-area">
        <h2>회원 정보 센터</h2>
        
        <div id="content-area">
            
            <h6>
                * [닉네임, 이메일, 주소, 전화번호] 필드 값을 클릭하여 수정 모드 전환
            </h6>
            
            <form action="${pageContext.request.contextPath}/myPage/updateMember" method="post" onsubmit="return validateMemberForm(event);">
                <input type="hidden" name="memberId" value="${sessionScope.loginUser.memberId}" />
                
                <!-- 1. 아이디 (ID) - 조회 전용 -->
                <div class="data-block">
                    <div class="data-value-group">
                        <div class="data-label">아이디</div>
                        <span id="textDisplay7" class="read-only-value">
                            ${sessionScope.loginUser.memberId}
                        </span>
                        <input type="hidden" id="textInput7" name="memberId" value="${sessionScope.loginUser.memberId}" /> 
                    </div>
                </div>

                <!-- 2. 이름 (Name) - 조회 전용 -->
                <div class="data-block">
                    <div class="data-value-group">
                        <div class="data-label">이름</div>
                        <span id="textDisplay1" class="read-only-value">
                            ${sessionScope.loginUser.memberName}
                        </span>
                        <input type="hidden" id="textInput1" name="memberName" value="${sessionScope.loginUser.memberName}" />
                    </div>
                </div>

                <!-- 3. 닉네임 수정 가능 -->
                <div class="data-block interactive" onclick="showInput('2')">
                    <div class="data-value-group">
                        <div class="data-label">닉네임</div>
                        <span id="textDisplay2" class="data-value-display">
                            ${sessionScope.loginUser.memberNick}
                        </span>
                        <input type="text" id="textInput2" name="memberNick" value="${sessionScope.loginUser.memberNick}" 
                               class="editable-input" style="display:none;" onblur="hideInput('2')" />
                        <div id="nick-validation-message" class="validation-message hidden"></div>
                    </div>
                   
                    <svg class="chevron-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 0 1 .02-1.06L11.168 10 7.23 6.29a.75.75 0 1 1 1.04-1.08l4.5 4.25a.75.75 0 0 1 0 1.08l-4.5 4.25a.75.75 0 0 1-1.06-.02Z" clip-rule="evenodd" />
                    </svg>
                </div>
                
                <!-- 4. 이메일 수정 가능 -->
                <div class="data-block interactive" onclick="showInput('3')">
                    <div class="data-value-group">
                        <div class="data-label">이메일</div>
                        <span id="textDisplay3" class="data-value-display">
                            ${sessionScope.loginUser.email}
                        </span>
                        <input type="email" id="textInput3" name="email" value="${sessionScope.loginUser.email}" 
                               class="editable-input" style="display:none;" onblur="hideInput('3')" />
                        <div id="email-validation-message" class="validation-message hidden"></div>
                    </div>
                    <svg class="chevron-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 0 1 .02-1.06L11.168 10 7.23 6.29a.75.75 0 1 1 1.04-1.08l4.5 4.25a.75.75 0 0 1 0 1.08l-4.5 4.25a.75.75 0 0 1-1.06-.02Z" clip-rule="evenodd" />
                    </svg>
                </div>
                
                <!-- 5. 주소 수정 가능 -->
                <div class="data-block interactive" onclick="showInput('4')">
                    <div class="data-value-group" style="width: 100%;">
                        <div class="data-label">주소</div>
                        <span id="textDisplay4" class="data-value-display">
                            ${sessionScope.loginUser.postCode} ${sessionScope.loginUser.addrMain} ${sessionScope.loginUser.addrDetail}
                        </span>
                        
                        <div id="address-input-group" style="display:none; width: 100%; margin-top: 0.5rem;"> 
                            <div style="display: flex; gap: 0.5rem; margin-bottom: 0.5rem;">
                                <input type="text" id="textInput4_post" value="${sessionScope.loginUser.postCode}" 
                                       class="editable-input" placeholder="우편번호" readonly style="flex-grow: 1; width: 100px; font-weight: 400; background-color: #ECECEC;" />
                                
                                <button type="button" id="address-search-button" class="submit-button" 
                                        onclick="execDaumPostcode(event)">
                                    주소 검색
                                </button>
                            </div>
                            
                            <input type="text" id="textInput4_main" value="${sessionScope.loginUser.addrMain}" 
                                   class="editable-input" placeholder="기본 주소" readonly style="margin-bottom: 0.5rem; font-weight: 400; background-color: #ECECEC;" />
                            
                            <input type="text" id="textInput4_detail" value="${sessionScope.loginUser.addrDetail}" 
                                   class="editable-input" placeholder="상세 주소" />
                        </div>
                    </div>
                    <svg class="chevron-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 0 1 .02-1.06L11.168 10 7.23 6.29a.75.75 0 1 1 1.04-1.08l4.5 4.25a.75.75 0 0 1 0 1.08l-4.5 4.25a.75.75 0 0 1-1.06-.02Z" clip-rule="evenodd" />
                    </svg>
                </div>
                
                <input type="hidden" id="textInput4" name="addrMain" value="${sessionScope.loginUser.addrMain}" />
                <input type="hidden" id="textInput9" name="postCode" value="${sessionScope.loginUser.postCode}" />
                <input type="hidden" id="textInput10" name="addrDetail" value="${sessionScope.loginUser.addrDetail}" />
                
                <!-- 6. 전화번호 수정 가능 -->
                <div class="data-block interactive" onclick="showInput('5')">
                    <div class="data-value-group">
                        <div class="data-label">전화번호</div>
                        <span id="textDisplay5" class="data-value-display">
                            ${sessionScope.loginUser.phone}
                        </span>
                        <input type="tel" id="textInput5" name="phone" value="${sessionScope.loginUser.phone}" 
                               class="editable-input" 
                               placeholder="010-xxxx-xxxx" style="display:none;" onblur="hideInput('5')" />
                    </div>
                    <svg class="chevron-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 0 1 .02-1.06L11.168 10 7.23 6.29a.75.75 0 1 1 1.04-1.08l4.5 4.25a.75.75 0 0 1 0 1.08l-4.5 4.25a.75.75 0 0 1-1.06-.02Z" clip-rule="evenodd" />
                    </svg>
                </div>
                
                 <!-- 7. 생년월일 (Birthdate)  -->
                <div class="data-block interactive" onclick="showInput('6')">
                    <div class="data-value-group">
                        <div class="data-label">생년월일</div>
                        <span id="textDisplay6" class="data-value-display">
                            ${sessionScope.loginUser.memberBirthDate}
                        </span>
                        <input type="date" id="textInput6" name="memberBirthDate" value="${sessionScope.loginUser.memberBirthDate}" 
                            class="editable-input" style="display:none;" onblur="hideInput('6')" />
                    </div>
                    <svg class="chevron-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 0 1 .02-1.06L11.168 10 7.23 6.29a.75.75 0 1 1 1.04-1.08l4.5 4.25a.75.75 0 0 1 0 1.08l-4.5 4.25a.75.75 0 0 1-1.06-.02Z" clip-rule="evenodd" />
                    </svg>
                </div>
                
                <!-- 8. 가입일 - 조회 전용 -->
                <div class="data-block" style="border-bottom: none;">
                    <div class="data-value-group">
                        <div class="data-label">가입일</div>
                        <span id="textDisplay8" class="read-only-value">
                            ${sessionScope.loginUser.enrollDate}
                        </span>
                         <input type="hidden" id="textInput8" name="enrollDate" value="${sessionScope.loginUser.enrollDate}" />
                    </div>
                </div>

                <div class="submit-area">
                    <button type="submit" class="submit-button">
                        정보 업데이트
                    </button>
                </div>
               
            </form>
            
        </div>	
        
    </div>		

    <script>
        // 닉네임 중복 체크 상태 변수
        let isNickChecked = false;
        let isNickAvailable = false;
        let originalNickname = '${sessionScope.loginUser.memberNick}'; // 원본 닉네임 저장

     	// 주소 검색 API 실행 함수 추가
        function execDaumPostcode(event) {
            // 버튼 클릭 시 부모 요소의 showInput 이벤트 실행 방지
            if (event) event.stopPropagation(); 
            
            new daum.Postcode({
                oncomplete: function(data) {
                    let addr = data.userSelectedType === 'R' ? data.roadAddress : data.jibunAddress;
                    
                    // 1. UI Input 업데이트
                    document.getElementById('textInput4_post').value = data.zonecode; 
                    document.getElementById('textInput4_main').value = addr; 
                    
                    // 2. Form Hidden Input 업데이트 (최종 제출용)
                    document.getElementById('textInput9').value = data.zonecode;    // postCode
                    document.getElementById('textInput4').value = addr;            // addrMain
                    
                    // 3. 상세 주소 초기화 및 포커스 이동 (UI 및 Hidden Input 모두)
                    const detailInputUI = document.getElementById('textInput4_detail');
                    detailInputUI.value = "";
                    document.getElementById('textInput10').value = ""; // addrDetail
                    detailInputUI.focus(); 
                }
            }).open();
        }
        
        // 닉네임 실시간 유효성 검사
        function validateNicknameFormatRealTime() {
            const nickname = $('#textInput2').val();
            const messageElement = $('#nick-validation-message');
            const nickNameRegex = /^[a-zA-Z0-9가-힣\u3131-\u318E]{2,8}$/;

            messageElement.addClass('hidden');

            if (nickname.trim().length === 0) {
                return false; 
            }
            
            // 원본 닉네임과 동일한 경우 중복 체크 불필요
            if (nickname === originalNickname) {
                isNickChecked = true;
                isNickAvailable = true;
                messageElement.removeClass('hidden');
                messageElement.removeClass('error-message').addClass('success-message');
                messageElement.text('현재 사용 중인 닉네임입니다.');
                return true;
            }
            
            if (!nickNameRegex.test(nickname)) {
                messageElement.removeClass('hidden');
                messageElement.removeClass('success-message').addClass('error-message');
                messageElement.text('닉네임은 2~8자, 영문/한글/숫자만 사용 가능합니다.');
                isNickChecked = false;
                isNickAvailable = false;
                return false;
            }
            
            // 형식이 유효하면 중복 체크 필요
            checkNicknameDuplication(nickname);
            return true;
        }

        // 닉네임 중복 체크 AJAX
        function checkNicknameDuplication(nickname) {
            const messageElement = $('#nick-validation-message');
            
            $.ajax({
                url: '${pageContext.request.contextPath}/member/nickCheck',
                type: 'GET',
                data: { checkNick: nickname },
                success: function(result) {
                    isNickChecked = true;
                    
                    if (result.trim() === 'NNNNY') {
                        // 사용 가능
                        isNickAvailable = true;
                        messageElement.removeClass('hidden');
                        messageElement.removeClass('error-message').addClass('success-message');
                        messageElement.text('✓ 사용 가능한 닉네임입니다.');
                    } else if (result.trim() === 'NNNNN') {
                        // 사용 불가
                        isNickAvailable = false;
                        messageElement.removeClass('hidden');
                        messageElement.removeClass('success-message').addClass('error-message');
                        messageElement.text('✗ 이미 사용 중인 닉네임입니다.');
                    } else {
                        isNickAvailable = false;
                        messageElement.removeClass('hidden');
                        messageElement.removeClass('success-message').addClass('error-message');
                        messageElement.text('닉네임 확인 중 오류가 발생했습니다.');
                    }
                },
                error: function() {
                    isNickAvailable = false;
                    isNickChecked = false;
                    messageElement.removeClass('hidden');
                    messageElement.removeClass('success-message').addClass('error-message');
                    messageElement.text('서버 통신 오류가 발생했습니다.');
                }
            });
        }

        // 이메일 실시간 유효성 검사
        function validateEmailFormatRealTime() {
            const email = $('#textInput3').val();
            const messageElement = $('#email-validation-message');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            messageElement.addClass('hidden');

            if (email.trim().length === 0) {
                return false; 
            } 
            
            if (!emailRegex.test(email)) {
                messageElement.removeClass('hidden');
                messageElement.removeClass('success-message').addClass('error-message');
                messageElement.text('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
                return false;
            }
            
            messageElement.addClass('hidden');
            return true;
        }

        function showInput(num) {
            // 수정 가능 필드 ID: 2(닉네임), 3(이메일), 4(주소), 5(전화번호), 6(생년월일)
            if (!['2', '3', '4', '5', '6'].includes(num)) {
                return; 
            }

            // 모든 활성화된 입력 필드를 숨김 (한 번에 하나만 수정 가능)
            document.querySelectorAll('.editable-input').forEach(function(el) {
                // 주소 UI 필드는 onblur을 사용하지 않으므로, 주소 블록이 아닌 경우에만 hideInput 호출 시도
                const otherNum = el.id.replace('textInput', '').replace(/_[a-z]+/g, '');
                
                // 현재 클릭된 블록이 아닌 다른 블록에 대해 hideInput을 호출
                if (otherNum !== num && el.style.display !== 'none' && !el.id.startsWith('textInput4_')) {
                    // 주소 블록에서 다른 블록 클릭 시 주소 UI를 숨기기 위해 hideInput('4')를 호출
                    if (document.getElementById('address-input-group').style.display !== 'none') {
                        hideInput('4');
                    }
                    // 일반 블록에 대해 hideInput을 호출 (onblur 대신)
                    if (['2', '3', '5', '6'].includes(otherNum)) {
                         hideInput(otherNum);
                    }
                }
            });
            
            // ⭐ 주소(4) 블록 처리: 기존 로직 오버라이드
            if (num === '4') {
                const group = document.getElementById('address-input-group');
                const display = document.getElementById('textDisplay4');
                
                display.style.display = 'none';
                group.style.display = 'block';
                document.getElementById('textInput4_detail').focus(); // 상세 주소에 포커스
                return;
            }

            // 일반 수정 블록 로직 (2, 3, 5, 6)
            const span = document.getElementById('textDisplay' + num);
            const input = document.getElementById('textInput' + num);

            span.style.display = 'none';
            // input이 hidden이 아니면 block으로 표시하고 포커스
            const originalType = input.getAttribute('data-original-type');
            input.type = originalType || 'text'; // 원래 타입으로 복원 (hidden이 아님)
            input.style.display = 'block';
            
            // input이 보이는 상태에서 포커스를 잡아줘야 포커스 스타일이 적용됨
            setTimeout(() => {
                input.focus();
            }, 50); 
        }

        function hideInput(num) {
            const span = document.getElementById('textDisplay' + num);
            const input = document.getElementById('textInput' + num);
            
            // ⭐ 주소(4) 블록 처리
            if (num === '4') {
                const post = $('#textInput4_post').val();
                const main = $('#textInput4_main').val();
                const detail = $('#textInput4_detail').val();
                
                // 1. 숨김 처리되는 폼 필드 업데이트 (Form Submission용)
                $('#textInput9').val(post);    // postCode
                $('#textInput4').val(main);    // addrMain
                $('#textInput10').val(detail); // addrDetail
                
                // 2. 통합 표시 (textDisplay4) 업데이트 및 표시
                span.textContent = `${post} ${main} ${detail}`;
                span.style.display = 'inline-block';
                
                // 3. UI 그룹 숨김
                $('#address-input-group').css('display', 'none');
                return;
            }

            // 일반 수정 블록 로직 (2, 3, 5, 6)
            // 업데이트된 내용을 Span에 반영
            if (input.value.trim() !== '') {
                span.textContent = input.value; 
            }
            
            // input 필드를 다시 숨기고 type="hidden"으로 변경하여 form 제출 시 포함되게 함
            input.style.display = 'none';
            input.type = 'hidden'; 
            span.style.display = 'inline-block'; // display: inline-block 유지
        }

        // 초기 로드 시 모든 수정 가능한 input을 숨기고 type을 hidden으로 설정
        document.addEventListener('DOMContentLoaded', function() {
            // 수정 가능 필드 ID: 2, 3, 5, 6
            ['2', '3', '5', '6'].forEach(function(num) {
                const input = document.getElementById('textInput' + num);
                if (input) {
                    // 원래 input type을 data-original-type에 저장 (예: text, email, tel)
                    if (input.type !== 'hidden') {
                       input.setAttribute('data-original-type', input.type);
                    }
                    input.type = 'hidden'; 
                }
            });
            // Read-Only 및 Hidden 필드 ID: 1, 4, 7, 8, 9, 10
            ['1', '4', '7', '8', '9', '10'].forEach(function(num) {
                const input = document.getElementById('textInput' + num);
                if (input) {
                    input.type = 'hidden';
                }
            });
        });

        // 폼 제출 시 최종 유효성 검사
        function validateMemberForm(event) {
        	
        	// 주소 블록이 열려있다면 닫아주면서 값 업데이트
            if ($('#address-input-group').css('display') !== 'none') {
                hideInput('4');
            }
        	
            const nickname = $('#textInput2').val();
            const email = $('#textInput3').val();
            const nickNameRegex = /^[a-zA-Z0-9가-힣\u3131-\u318E]{2,8}$/;
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            
            // 1. 닉네임 검사
            if (nickname.trim() === '') {
                alert('닉네임은 필수 입력 항목입니다.');
                event.preventDefault();
                return false;
            }
            
            if (!nickNameRegex.test(nickname)) {
                alert('닉네임은 2~8자, 영문/한글/숫자만 사용 가능합니다.');
                event.preventDefault();
                return false;
            }
            
            // 닉네임이 변경되었고 중복 체크가 완료되지 않았거나 사용 불가능한 경우
            if (nickname !== originalNickname && (!isNickChecked || !isNickAvailable)) {
                alert('닉네임 중복 확인이 필요하거나 사용 불가능한 닉네임입니다.');
                event.preventDefault();
                return false;
            }
            
            // 2. 이메일 검사
            if (email.trim() === '') {
                alert('이메일 주소는 필수 입력 항목입니다.');
                event.preventDefault();
                return false;
            }
            
            if (!emailRegex.test(email)) {
                alert('유효한 이메일 주소 형식을 입력해주세요. (예: member@example.com)');
                event.preventDefault();
                return false;
            }
            
         	// 3. 주소 검사 (옵션: 기본 주소는 필수)
            const postCode = $('#textInput9').val();
            const addrMain = $('#textInput4').val();
            
            if (postCode.trim() === '' || addrMain.trim() === '') {
                alert('우편번호와 기본 주소는 필수 입력 항목입니다.');
                event.preventDefault();
                return false;
            }
            
            return true;
        }

        $(document).ready(function() {
            // 초기 input type="hidden" 설정 (DOMContenLoaded와 중복되지만 안전을 위해 유지)
            // 수정 가능 필드 ID: 2, 3, 5, 6
            ['2', '3', '5', '6'].forEach(function(num) {
                const input = document.getElementById('textInput' + num);
                if (input) {
                    if (input.type !== 'hidden') {
                       input.setAttribute('data-original-type', input.type);
                    }
                    input.type = 'hidden'; 
                }
            });
            // Read-Only 및 Hidden 필드 ID: 1, 4, 7, 8, 9, 10
            ['1', '4', '7', '8', '9', '10'].forEach(function(num) {
                const input = document.getElementById('textInput' + num);
                if (input) {
                    input.type = 'hidden';
                }
            });
            
            // 닉네임 입력 필드에 실시간 검사 이벤트 리스너 추가
            $('#textInput2').on('input', function() {
                // 입력값이 변경되면 중복 체크 상태 초기화
                if ($(this).val() !== originalNickname) {
                    isNickChecked = false;
                    isNickAvailable = false;
                }
                validateNicknameFormatRealTime();
            });
            
            // 이메일 입력 필드에 실시간 검사 이벤트 리스너 추가
            $('#textInput3').on('input', validateEmailFormatRealTime);
        });

    </script>

    <c:if test="${not empty sessionScope.alertMsg}">
        <script>
            alert('${alertMsg}');
        </script>
        <c:remove var="alertMsg" scope="session"/>
    </c:if>

</body>
</html>