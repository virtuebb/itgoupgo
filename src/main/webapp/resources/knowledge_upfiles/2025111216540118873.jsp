<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IT GO UP GO - 지식인 게시글 상세</title>
    
    <c:set var="contextPath" value="${pageContext.request.contextPath}" />
    
    <style>
        /* 게시판 공통 스타일: studyDetailView와 동일한 변수 컨셉 */
        :root {
            --color-primary: #A094F2;
            --color-secondary: #BFA07A;
            --cat-success: #28a745;
            --cat-info: #17a2b8;
            --cat-warning: #ffc107;
            --cat-dark: #343a40;
            --board-bg: #FFFFFF;
            --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            --reply-bg: #f9f9ff;
        }
        
        body { 
            background-color: #F2F2F2;
        }
        
        .board-container {
            padding-top: 50px;
            padding-bottom: 50px;
            max-width: 900px;
            margin: auto;
        }
        
        .detail-card {
            background-color: var(--board-bg);
            border-radius: 10px;
            box-shadow: var(--board-shadow);
            padding: 30px;
        }
        
        /* 제목 영역 */
        .detail-title {
            border-bottom: 2px solid #eee;
            padding-bottom: 15px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .detail-title h2 {
            margin: 0;
            padding: 0;
            font-size: 1.5rem;
            font-weight: 700;
            color: #333;
        }

        /* 댓글 카운트: 제목 옆에 표시 (메인 인기글 색상과 동일하게) */
        .comment-count {
            color: var(--color-primary, #A094F2);
            font-weight: 700;
            margin-left: 0.6rem;
            font-size: 0.95rem;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
        }
        
        /* 정보 영역 */
        .detail-info {
            font-size: 0.9em;
            color: #6c757d;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f0f0f0;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }
        
        /* 내용 영역 */
        .detail-content {
            min-height: 200px;
            padding: 20px 0;
            line-height: 1.8;
            color: #333;
            white-space: pre-wrap;
            margin-bottom: 0 !important;
        }
        
        .detail-content > * {
            margin-bottom: 0 !important; 
            padding-bottom: 0; 
        }
        
        /* 카테고리 배지 공통 스타일 */
        .info-category-badge {
            padding: 0.35em 0.8em; 
            font-size: 1.05rem !important;
            font-weight: 600;
            line-height: 1;
            white-space: nowrap;
            border-radius: 50rem;
            color: #FFFFFF !important;
        }
        
        /* 카테고리별 색상 클래스 */
        .bg-cat-primary { background-color: var(--color-primary) !important; }
        .bg-cat-secondary { background-color: var(--color-secondary) !important; }
        .bg-cat-success { background-color: var(--cat-success) !important; }
        .bg-cat-info { background-color: var(--cat-info) !important; }
        .bg-cat-warning { background-color: var(--cat-warning) !important; color: #212529 !important; }
        .bg-cat-dark { background-color: var(--cat-dark) !important; }
        
        /* 액션 버튼 영역 스타일 */
        .btn-actions {
            margin-top: 30px;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }
        
        /* 커스텀 버튼 스타일 */
        .btn-secondary-custom {
            background-color: #6c757d;
            color: white;
            border: none;
            padding: 0.5rem 1.25rem;
            border-radius: 0.5rem;
            font-weight: 600;
            transition: background-color 0.2s ease;
        }
        .btn-secondary-custom:hover { background-color: #5a6268; }
        
        .btn-warning-custom {
            background-color: #ffc107;	
            color: #212529;	
            border: none;
            padding: 0.5rem 1.25rem;
            border-radius: 0.5rem;
            font-weight: 600;
            transition: background-color 0.2s ease;
            text-decoration: none;
        }
        .btn-warning-custom:hover { background-color: #e0a800; }

        .btn-danger-custom {
            background-color: #dc3545;	
            color: white;
            border: none;
            padding: 0.5rem 1.25rem;
            border-radius: 0.5rem;
            font-weight: 600;
            transition: background-color 0.2s ease;
        }
        .btn-danger-custom:hover { background-color: #c82333; }
        
        /* 댓글 영역 스타일 */
        .reply-area {
            margin-top: 40px; 
            padding-top: 20px;
            border-top: 1px solid #ddd;
            padding-bottom: 0;
            background-color: transparent;
            box-shadow: none;
        }
        
        .reply-header {
            font-size: 1.2em;
            font-weight: 700;
            color: #333;
            margin-bottom: 20px;
            border-bottom: none;
            padding-bottom: 0;
        }
        
        .reply-insert-form { 
            margin-bottom: 20px;
        }
        
        #reply-content {
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 5px;
            resize: vertical;
            padding: 10px;
            font-size: 0.95em;
            min-height: 80px; 
            max-height: 200px;
        }
        
        #reply-content:focus {
            outline: none;
            border-color: var(--color-primary);
        }
        
        #btn-reply-register {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
            line-height: 1.5;
            background-color: var(--color-primary);
            color: white;
            border: 1px solid var(--color-primary);
            border-radius: 0.25rem; 
            font-weight: 600;
            transition: background-color 0.2s ease;
        }
        
        #btn-reply-register:hover {
            background-color: #8F84E0;
        }
        
        .reply-list {
            padding: 0;
            list-style: none;
            margin: 20px 0;
        }
        
        .reply-item {
            background-color: var(--reply-bg);
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 10px;
            border-left: 3px solid var(--color-primary);
            border-bottom: none;
        }
        
        .reply-item:last-child {
            border-bottom: none;
        }
        
        .reply-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.85em; 
            color: #666; 
            margin-bottom: 5px;
        }
        
        .reply-writer {
            font-weight: bold; 
            color: #333;
            font-size: 1em;
        }
        
        .reply-date {
            font-size: 1em;
            color: #999;
        }
        
        .reply-content-text {
            color: #333;
            margin-left: 0;
            line-height: 1.5; 
            margin-top: 5px;
            word-wrap: break-word;
        }
        
        .reply-action-btn {
            background: none;
            border: none;
            color: #aaa;
            font-size: 0.7em; 
            cursor: pointer;
            margin-left: 10px;
            transition: color 0.2s;
        }
        
        .reply-action-btn:hover {
            color: var(--color-primary);
        }
        
        .reply-login-alert {
            text-align: center;
            padding: 20px;
            border: 1px solid #ddd;
            background-color: #fff;
            color: #6c757d;
            border-radius: 5px;
        }
        
        .btn-primary-custom {
            background-color: var(--color-primary) !important;
            color: #FFFFFF !important;
            border-color: var(--color-primary) !important; 
            transition: background-color 0.2s ease, transform 0.2s ease;
        }

        .btn-primary-custom:hover {
            background-color: #8F84E0 !important;
            border-color: #8F84E0 !important;
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
        }
        
        /* 댓글 수정 폼 스타일 */
        .update-form {
            margin-top: 10px;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        
        .update-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            resize: vertical;
            box-sizing: border-box;
            font-size: 0.95em;
            min-height: 80px;
        }
        
        .update-input:focus {
            outline: none;
            border-color: var(--color-primary);
        }
        
        .update-buttons {
            align-self: flex-end;
        }
        
        .update-buttons button {
            padding: 5px 15px;
            border-radius: 4px;
            font-size: 0.875rem;
            color: white;
            margin-left: 5px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.2s ease;
        }
        
        .save-btn {
            background-color: #2ecc71;
        }
        .save-btn:hover {
            background-color: #27ae60;
        }
        .cancel-btn {
            background-color: #e74c3c;
        }
        .cancel-btn:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp" />
    
    <div class="container board-container">
        <div class="detail-card">
        
            <%-- 1. 상세조회 카테고리/제목 부분 --%>
            <div class="detail-title">
                <c:choose>
                    <c:when test="${ know.knowledgeCategory eq 'Javascript' }">
                        <span class="info-category-badge bg-cat-primary">Javascript</span>
                    </c:when>
                    <c:when test="${ know.knowledgeCategory eq 'Database' }">
                        <span class="info-category-badge bg-cat-info">Database</span>
                    </c:when>
                    <c:when test="${ know.knowledgeCategory eq 'Network' }">
                        <span class="info-category-badge bg-cat-dark">Network</span>
                    </c:when>
                    <c:otherwise>
                        <span class="info-category-badge bg-cat-dark">카테고리 없음</span>
                    </c:otherwise>
                </c:choose>
                <h2 class="text-break">
                    ${ know.knowledgeTitle }
                    <span class="comment-count" id="title-comment-count">
                        <i class="fa-regular fa-comment"></i>
                        <c:choose>
                            <c:when test="${ not empty replyCount }">
                                <c:out value="${ replyCount }" />
                            </c:when>
                            <c:when test="${ not empty replyList }">
                                <c:out value="${ fn:length(replyList) }" />
                            </c:when>
                            <c:otherwise>0</c:otherwise>
                        </c:choose>
                    </span>
                </h2>
            </div>
            
            <%-- 상세 정보 (작성자, 날짜, 조회수) --%>
            <div class="detail-info">
                <div>
                    <span>작성자: ${ know.memberNick } </span>
                </div>
                <div>
                    <span>작성일: ${ know.knowledgeCreateDate }</span>
                    <span class="ms-3"><i class="fa-regular fa-eye"></i> ${ know.knowledgeView }</span>
                </div>
            </div>
            
            <%-- 게시글 내용 --%>
            <div class="detail-content">${ know.knowledgeContent }</div>
            
            <%-- 첨부파일 영역 (있는 경우) --%>
            <c:if test="${not empty know.attachment}">
                <div style="margin-top: 20px; padding: 15px; background-color: #f8f9fa; border-radius: 5px;">
                    <i class="fas fa-paperclip"></i>
                    첨부파일: ${know.attachment.originName}
                    <a href="${contextPath}/knowledge/download?fno=${know.attachment.fileNo}" 
                       style="margin-left: 10px; color: var(--color-primary); text-decoration: none;">
                        다운로드
                    </a>
                </div>
            </c:if>
            
            <%-- 액션 버튼 --%>
            <div class="btn-actions">
                <c:if test="${ not empty loginUser and loginUser.memberNo eq know.memberNo }">
                    <a href="updateForm?kno=${ know.knowledgeNo }" class="btn-warning-custom btn-update">수정</a>
                    <button type="button" class="btn-danger-custom btn-delete" onclick="deleteBoard(<c:out value='${ know.knowledgeNo }'/>);">삭제</button>
                </c:if>
                <button type="button" class="btn-secondary-custom" onclick="location.href='list';">목록으로</button>
            </div>

            <%-- 2. 댓글 영역 --%>
            <div class="reply-area">
            
                <%-- 댓글 헤더 --%>
                <div class="reply-header">
                    <i class="fa-solid fa-comment-dots me-2"></i>댓글 (<span id="replyCount">0</span>)
                </div>
                
                <%-- 댓글 작성 폼 --%>
                <c:choose>
                    <c:when test="${ not empty sessionScope.loginUser }">
                        <div class="reply-insert-form">
                            <div class="mb-2">
                                <textarea class="form-control" id="reply-content" rows="3" placeholder="댓글을 입력하세요."></textarea>
                            </div>
                            <div class="d-flex justify-content-end">
                                <button type="button" class="btn-primary-custom" id="btn-reply-register" onclick="insertReply();">댓글 등록</button>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="reply-login-alert">
                            댓글을 작성하려면 <a href="/community/member/login" style="color: var(--color-primary); font-weight: bold;">로그인</a>해주세요.
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <%-- 댓글 목록 --%>
                <ul class="reply-list" id="reply-list">
                    <%-- 댓글 목록이 JavaScript로 로딩될 영역 --%>
                </ul>
            </div>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp"/>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <script>
        // 전역 변수 선언
        var contextPath = '${pageContext.request.contextPath}';
    var knowledgeNo = <c:out value="${empty know.knowledgeNo ? 0 : know.knowledgeNo}" />;
    var loginUserNo = <c:out value="${empty loginUser.memberNo ? 'null' : loginUser.memberNo}" />;
        
        console.log('contextPath:', contextPath);
        console.log('knowledgeNo:', knowledgeNo);
        console.log('loginUserNo:', loginUserNo);

        // 게시글 삭제 함수
        function deleteBoard(kno) {
            if (!kno || isNaN(kno) || kno <= 0) {
                console.error("deleteBoard: Invalid kno received.", kno);
                alert("게시글 번호가 유효하지 않아 삭제를 진행할 수 없습니다."); 
                return;
            } 
            if (confirm("정말로 이 게시글을 삭제하시겠습니까?")) { 
                location.href = 'delete?kno=' + kno;
            } 
        }

        // 1. 댓글 조회
        function selectReplyList() {
            console.log('댓글 목록 조회 시작...');
            fetch(contextPath + '/knowledge/rlist?kno=' + knowledgeNo)
                .then(function(response) {
                    return response.json();
                })
                .then(function(list) {
                    console.log('조회된 댓글 수:', list.length);
                    displayReplyList(list);
                })
                .catch(function(error) {
                    console.error('댓글 목록 조회 실패:', error);
                });
        }

        function displayReplyList(list) {
            var replyListUl = document.getElementById('reply-list');
            var replyCountSpan = document.getElementById('replyCount');
            
            replyListUl.innerHTML = ''; 
            replyCountSpan.innerHTML = list.length;
            var titleCountSpan = document.getElementById('title-comment-count');
            if (titleCountSpan) { titleCountSpan.textContent = list.length; }
           
            if (list.length === 0) {
                replyListUl.innerHTML = '<li class="reply-item"><div class="reply-content-text" style="text-align:center; color:#6c757d;">첫 댓글을 작성해주세요!</div></li>';
                return;
            }

            for (var i = 0; i < list.length; i++) {
                var reply = list[i];
                var isAuthor = loginUserNo !== null && loginUserNo === reply.memberNo;
                
                var escapedContent = reply.replyContent.replace(/'/g, "\\'").replace(/\n/g, '\\n');
                
                var actionHtml = '';
                if (isAuthor) {
                    actionHtml = '<div>' +
                        '<span class="reply-action-btn" onclick="showUpdateForm(' + reply.replyNo + ', \'' + escapedContent + '\')">수정</span>' +
                        '<span class="reply-action-btn" onclick="deleteReply(' + reply.replyNo + ');">삭제</span>' +
                        '</div>';
                }

                var itemHtml = '<li class="reply-item" data-rno="' + reply.replyNo + '">' +
                    '<div class="reply-meta">' +
                        '<div><span class="reply-writer">' + reply.memberNick + '</span>' +
                        '<span class="reply-date ms-3">' + reply.replyCreateDate + '</span></div>' +
                        '<div>' +
                            actionHtml +
                        '</div>' +
                    '</div>' +
                    '<div class="reply-content-text" id="content-' + reply.replyNo + '">' + reply.replyContent + '</div>' +
                    '<div id="update-form-' + reply.replyNo + '"></div>' +
                    '</li>';
                
                replyListUl.insertAdjacentHTML('beforeend', itemHtml);
            }
        }

        // 2. 댓글 등록
        function insertReply() {
            console.log('댓글 등록 버튼 클릭됨');
            console.log('로그인 사용자 번호:', loginUserNo);
            
            if (loginUserNo === null) {
                alert('댓글 작성을 위해 로그인이 필요합니다.');
                return;
            }

            var contentInput = document.getElementById('reply-content');
            var replyContent = contentInput.value.trim();

            if (replyContent.length === 0) {
                alert('댓글 내용을 입력해주세요.');
                return;
            }

            var data = {
                knowledgeNo: knowledgeNo,
                replyContent: replyContent,
                memberNo: loginUserNo
            };

            console.log('전송할 데이터:', data);

            fetch(contextPath + '/knowledge/rinsert', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=UTF-8' },
                body: JSON.stringify(data)
            })
            .then(function(response) {
                return response.text();
            })
            .then(function(result) {
                console.log('서버 응답:', result);
                if (result === 'success') {
                    alert('댓글이 성공적으로 등록되었습니다.');
                    contentInput.value = '';
                    selectReplyList();
                } else {
                    alert('댓글 등록에 실패했습니다.');
                }
            })
            .catch(function(error) {
                console.error('댓글 등록 실패:', error);
                alert('댓글 등록 중 오류가 발생했습니다.');
            });
        }

        // 3. 댓글 수정 폼 표시
        function showUpdateForm(replyNo, currentContent) {
            var contentDiv = document.getElementById('content-' + replyNo);
            var updateFormDiv = document.getElementById('update-form-' + replyNo);

            currentContent = currentContent.replace(/\\n/g, '\n').replace(/\\'/g, "'");

            contentDiv.style.display = 'none';
            updateFormDiv.innerHTML = '<div class="update-form">' +
                '<textarea id="update-input-' + replyNo + '" class="update-input">' + currentContent + '</textarea>' +
                '<div class="update-buttons">' +
                    '<button class="save-btn" onclick="updateReply(' + replyNo + ');">저장</button>' +
                    '<button class="cancel-btn" onclick="hideUpdateForm(' + replyNo + ', \'' + currentContent.replace(/'/g, "\\'").replace(/\n/g, '\\n') + '\')">취소</button>' +
                '</div>' +
            '</div>';
            
            document.getElementById('update-input-' + replyNo).focus();
        }

        function hideUpdateForm(replyNo, originalContent) {
            var contentDiv = document.getElementById('content-' + replyNo);
            var updateFormDiv = document.getElementById('update-form-' + replyNo);
            
            originalContent = originalContent.replace(/\\n/g, '\n').replace(/\\'/g, "'");
            
            contentDiv.style.display = 'block';
            contentDiv.textContent = originalContent;
            updateFormDiv.innerHTML = '';
        }

        // 4. 댓글 수정
        function updateReply(replyNo) {
            var updateInput = document.getElementById('update-input-' + replyNo);
            var updatedContent = updateInput.value.trim();

            if (updatedContent.length === 0) {
                alert('수정할 내용을 입력해주세요.');
                return;
            }

            var data = {
                replyNo: replyNo,
                replyContent: updatedContent
            };

            fetch(contextPath + '/knowledge/rupdate', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=UTF-8' },
                body: JSON.stringify(data)
            })
            .then(function(response) {
                return response.text();
            })
            .then(function(result) {
                if (result === 'success') {
                    alert('댓글이 성공적으로 수정되었습니다.');
                    selectReplyList();
                } else {
                    alert('댓글 수정에 실패했습니다.');
                }
            })
            .catch(function(error) {
                console.error('댓글 수정 실패:', error);
            });
        }

        // 5. 댓글 삭제
        function deleteReply(replyNo) {
            if (!confirm('정말로 이 댓글을 삭제하시겠습니까?')) {
                return;
            }

            fetch(contextPath + '/knowledge/rdelete', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=UTF-8' },
                body: JSON.stringify({ replyNo: replyNo })
            })
            .then(function(response) {
                return response.text();
            })
            .then(function(result) {
                if (result === 'success') {
                    alert('댓글이 성공적으로 삭제되었습니다.');
                    selectReplyList();
                } else {
                    alert('댓글 삭제에 실패했습니다.');
                }
            })
            .catch(function(error) {
                console.error('댓글 삭제 실패:', error);
            });
        }
        
        // 페이지 로드 시 댓글 목록 조회
        document.addEventListener('DOMContentLoaded', function() {
            console.log('페이지 로드 완료, 댓글 목록 조회 시작');
            selectReplyList();
        });
    </script>
</body>
</html>