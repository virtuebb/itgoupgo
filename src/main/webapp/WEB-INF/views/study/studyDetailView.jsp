<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 스터디 모집 상세</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
	/* 게시판 공통 스타일: infoListView의 변수 컨셉을 따름 */
	:root {
	    --color-primary: #A094F2;
	    --color-secondary: #BFA07A; /* 브라운 골드 */
	    /* 카테고리 전용 색상 변수 추가 */
	    --cat-success: #28a745; /* Bootstrap Success */
	    --cat-info: #17a2b8;    /* Bootstrap Info */
	    --cat-warning: #ffc107; /* Bootstrap Warning */
	    --cat-dark: #343a40;    /* Bootstrap Dark */
	    --board-bg: #FFFFFF;
	    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	    --reply-bg: #f9f9ff; /* 댓글 영역 배경 */
	}
	
	body { background-color: #F2F2F2;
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
	    display: flex; /* 제목과 뱃지를 인라인으로 배치 */
	    align-items: center;
	    gap: 10px;
	}
	.detail-title h2 { /* 기존 h2 스타일 재정의 */
	    margin: 0;
	    padding: 0;
	    font-size: 1.5rem;
	    font-weight: 700;
	    color: #333; /* 색상 명시 */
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
	    white-space: pre-wrap; /* 줄 바꿈 유지 */
	    margin-bottom: 0 !important;
	}
	
	/* 내용 내부 자식 요소 마진 제거 */
	.detail-content > * {
	    margin-bottom: 0 !important; 
	    padding-bottom: 0; 
	}
	
	/* 카테고리 뱃지 공통 스타일 */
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
	.btn-secondary-custom { /* 목록 버튼 */
	    background-color: #6c757d;
	    color: white;
	    border: none;
	    padding: 0.5rem 1.25rem;
	    border-radius: 0.5rem;
	    font-weight: 600;
	    transition: background-color 0.2s ease;
	}
	.btn-secondary-custom:hover { background-color: #5a6268; }
	
	.btn-warning-custom { /* 수정 버튼 */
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

	.btn-danger-custom { /* 삭제 버튼 */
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
	
	/* 댓글 입력 폼 컨테이너 */
	.reply-insert-form { 
	    margin-bottom: 20px;
	}
	
	#replyContent {
	    width: 100%;
	    border: 1px solid #ccc; /* 테두리 추가 */
	    border-radius: 5px;
	    resize: vertical; /* 수직 리사이즈 허용 */
	    padding: 10px;
	    font-size: 0.95em;
	    min-height: 80px; 
	    max-height: 200px;
	}
	
	#replyContent:focus {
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
	
	/* 댓글 리스트 */
	.reply-list {
	    padding: 0;
	    list-style: none;
	    margin: 20px 0;
	}
	
	.reply-item { /* li에 적용할 클래스 */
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
	
	/* 로그인 안 했을 때 메시지 */
	.reply-login-alert {
	    text-align: center;
	    padding: 20px;
	    border: 1px solid #ddd;
	    background-color: #fff;
	    color: #6c757d;
	    border-radius: 5px;
	}
	
	/* 추가: studyDetailView의 기본 버튼 스타일 재정의 */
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
    <jsp:include page="../common/menubar.jsp"/>
    
    <div class="container board-container">
        <div class="detail-card">
        
            <%-- 1. 상세조회 카테고리/제목 부분 (스터디 게시판 카테고리로 변경 완료) --%>
            <div class="detail-title">
                <c:choose>
                    <%-- 💻 Frontend (Primary: 연보라) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Frontend' }">
                        <span class="info-category-badge bg-cat-primary">💻 프론트엔드</span>
                    </c:when>
                    <%-- 🖥️ Backend (Info: 파랑) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Backend' }">
                        <span class="info-category-badge bg-cat-info">🖥️ 백엔드</span>
                    </c:when>
                    <%-- 📱 Mobile (Success: 초록) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Mobile' }">
                        <span class="info-category-badge bg-cat-success">📱 모바일</span>
                    </c:when>
                    <%-- 📊 Data Science (Secondary: 브라운 골드) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Data Science' }">
                        <span class="info-category-badge bg-cat-secondary">📊 데이터 사이언스</span>
                    </c:when>
                    <%-- ⚙️ Database/Infra (Dark: 어두운 회색) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Database/Infra' }">
                        <span class="info-category-badge bg-cat-dark">⚙️ DB/인프라</span>
                    </c:when>
                    <%-- 📚 Algorithm/CS (Warning: 노랑) --%>
                    <c:when test="${ sBbs.studyCategory eq 'Algorithm/CS' }">
                        <span class="info-category-badge bg-cat-warning">📚 알고리즘/CS</span>
                    </c:when>
                    <%-- 🤖 AI (인공지능) (Primary 재사용: 연보라) --%>
                    <c:when test="${ sBbs.studyCategory eq 'AI' }">
                        <span class="info-category-badge bg-cat-primary">🤖 AI (인공지능)</span>
                    </c:when>
                    <%-- 기본 카테고리 (혹시 모를 경우) --%>
                    <c:otherwise>
                        <span class="info-category-badge bg-cat-dark">카테고리 없음</span>
                    </c:otherwise>
                </c:choose>
                <h2 class="text-break">${ sBbs.studyTitle }</h2>
            </div>
            
            <%-- 상세 정보 (작성자, 날짜, 조회수) --%>
            <div class="detail-info">
                <div>
                    <span>작성자: ${ sBbs.writerNickName } </span>
                </div>
                <div>
                    <span>작성일:
                    	 ${ sBbs.studyCreateDate }
                    </span>
                    <span class="ms-3"><i class="fa-regular fa-eye"></i> ${ sBbs.studyView }</span>
                </div>
            </div>
            
            <%-- 게시글 내용 (클래스 변경) --%>
            <div class="detail-content">${ sBbs.studyContent }</div>
            
            <%-- 액션 버튼 (infoDetailView 커스텀 버튼 스타일 적용) --%>
            <div class="btn-actions">
                <c:if test="${ not empty loginUser and loginUser.memberNo eq sBbs.memberNo }">
                    <a href="updateForm?studyNo=${ sBbs.studyNo }" class="btn-warning-custom btn-update">수정</a>
                    <button type="button" class="btn-danger-custom btn-delete" onclick="deleteBoard(${ sBbs.studyNo });">삭제</button>
                </c:if>
                <button type="button" class="btn-secondary-custom" onclick="location.href='list';">목록으로</button>
            </div>

            <%-- 2. 댓글 영역 (댓글 입력 폼이 먼저 오도록 구조 변경 및 스타일 통일) --%>
            <div class="reply-area">
            
                <%-- 댓글 헤더 (infoDetailView 스타일 적용) --%>
                <div class="reply-header">
                    <i class="fa-solid fa-comment-dots me-2"></i>댓글 (<span id="replyCount">0</span>)
                </div>
                
                <%-- 댓글 작성 폼 (목록보다 앞으로 이동) --%>
                <c:choose>
                    <c:when test="${ not empty sessionScope.loginUser }">
                        <div class="reply-insert-form">
                            <form action="insertReply" method="post" id="replyInsertForm">
                                <input type="hidden" name="studyNo" value="${ sBbs.studyNo }">
                                <div class="mb-2">
                                    <textarea class="form-control" id="replyContent" name="replyContent" rows="3" placeholder="${ loginUser.memberNick }님, 댓글을 입력하세요. (최대 250자)" maxlength="250"></textarea>
                                </div>
                                <div class="d-flex justify-content-end">
                                    <%-- 버튼에 id와 커스텀 스타일 적용 --%>
                                    <button type="submit" class="btn-primary-custom" id="btn-reply-register">댓글 등록</button>
                                </div>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <%-- 로그인 안 했을 때 메시지 (infoDetailView 스타일 적용) --%>
                        <div class="reply-login-alert">
                            댓글을 작성하려면 <a href="/community/member/login" style="color: var(--color-primary); font-weight: bold;">로그인</a>해주세요.
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <%-- 댓글 목록 --%>
                <ul class="reply-list" id="replyListArea">
                    <%-- 댓글 목록이 AJAX로 로딩될 영역 --%>
                </ul>
            </div>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp"/>
    
    <script>
        $(function() {
            // ===================================
            // 1. 댓글 기능 AJAX 시작
            // ===================================

            // 1-1. 페이지 로딩 시 댓글 목록 조회 함수 호출
            selectReplyList(); 

            // 1-2. 댓글 등록 폼 제출 이벤트 
            $('#replyInsertForm').on('submit', function(e) {
                e.preventDefault();

                const replyContent = $('#replyContent').val().trim();

                if (replyContent.length === 0) {
                    alert("댓글 내용을 입력해주세요.");
                    return;
                }

                $.ajax({
                    url: "insertReply", // /study/insertReply
                    type: "POST",
                    data: $(this).serialize(),
                    success: function(result) {
                        if (result) { // true 반환
                            $('#replyContent').val(''); // 입력창 비우기
                            selectReplyList(); // 댓글 목록 새로고침
                        } else {
                            alert("댓글 등록에 실패했습니다.");
                        }
                    },
                    error: function() {
                        alert("댓글 등록 중 서버 통신 오류가 발생했습니다.");
                    }
                });
            });

            // 1-3. 댓글 목록 조회 함수
            function selectReplyList() {
                const studyNo = ${ sBbs.studyNo };
                
                $.ajax({
                    url: "selectReplyList", // /study/selectReplyList
                    data: { studyNo: studyNo },
                    dataType: "json", // 응답 타입을 JSON으로 지정
                    success: function(replyList) {
                        // 댓글 목록을 HTML로 만들어서 영역에 채우기
                        displayReplyList(replyList);
                    },
                    error: function() {
                        const $listArea = $('#replyListArea');
                        $listArea.html('<li class="reply-item"><div class="reply-content-text" style="color:#dc3545;">댓글을 불러오는데 실패했습니다.</div></li>');
                    }
                });
            }

            // 1-4. 댓글 목록 HTML 생성 및 표시 함수
            function displayReplyList(list) {
                const $listArea = $('#replyListArea');
                $listArea.empty(); // 기존 목록 비우기
                
                // 댓글 개수 업데이트
                $('#replyCount').text(list.length); 

                if (list.length === 0) {
                    $listArea.html('<li class="reply-item"><div class="reply-content-text" style="text-align:center; color:#6c757d;">첫 댓글을 작성해주세요!</div></li>');
                    return;
                }

                $.each(list, function(index, reply) {
                    // li에 infoDetailView의 스타일 클래스 적용
                    let html = '<li class="reply-item">'; 
                    
                    // 작성자 정보 및 날짜
                    html += '<div class="reply-meta">';
					html += '<div>';
                    html += '<span class="reply-writer">' + reply.writerNickName + '</span>';
					html += '<span class="ms-3">' + reply.replyCreateDate + '</span>';
					html += '</div>';
                    html += '<div>';
                   

                    // 로그인 유저와 댓글 작성자가 같을 경우에만 수정/삭제 버튼 표시
                    <c:if test="${ not empty sessionScope.loginUser }">
                        if (${ sessionScope.loginUser.memberNo } === reply.memberNo) {
                            // 댓글 내용을 이스케이프 처리하여 수정 폼에 전달
                            const escapedContent = (reply.replyContent || '').replace(/'/g, "\\'").replace(/\n/g, '\\n');
                            html += '<span class="reply-action-btn btn-reply-update" data-replyno="' + reply.replyNo + '" data-content="' + escapedContent + '">수정</span>';
                            html += '<span class="reply-action-btn btn-reply-delete" data-replyno="' + reply.replyNo + '">삭제</span>';
                        }
                    </c:if>
                    html += '</div>';
                    html += '</div>'; // .reply-meta
                    
                    // 댓글 내용을 줄 바꿈 허용하여 표시
                    const contentHtml = reply.replyContent.replace(/\n/g, '<br>');
                    html += '<div class="reply-content-text" id="content-' + reply.replyNo + '">' + contentHtml + '</div>';
                    html += '<div id="update-form-' + reply.replyNo + '"></div>';
                    html += '</li>';
                    
                    $listArea.append(html);
                });
            }
            
            // 1-5. 댓글 수정 폼 표시
            $(document).on('click', '.btn-reply-update', function() {
                const replyNo = $(this).data('replyno');
                const currentContent = $(this).data('content').replace(/\\n/g, '\n').replace(/\\'/g, "'");
                const contentDiv = $('#content-' + replyNo);
                const updateFormDiv = $('#update-form-' + replyNo);
                
                contentDiv.hide();
                updateFormDiv.html(
                    '<div class="update-form">' +
                    '<textarea id="update-input-' + replyNo + '" class="update-input">' + 
                    currentContent.replace(/</g, '&lt;').replace(/>/g, '&gt;') + 
                    '</textarea>' +
                    '<div class="update-buttons">' +
                    '<button class="save-btn" onclick="updateStudyReply(' + replyNo + ');">저장</button>' +
                    '<button class="cancel-btn" onclick="hideUpdateForm(' + replyNo + ', \'' + 
                    currentContent.replace(/'/g, "\\'").replace(/\n/g, '\\n') + '\')">취소</button>' +
                    '</div>' +
                    '</div>'
                );
                
                $('#update-input-' + replyNo).focus();
            });
            
            // 댓글 수정 폼 숨기기
            window.hideUpdateForm = function(replyNo, originalContent) {
                const contentDiv = $('#content-' + replyNo);
                const updateFormDiv = $('#update-form-' + replyNo);
                
                originalContent = originalContent.replace(/\\n/g, '\n').replace(/\\'/g, "'");
                const contentHtml = originalContent.replace(/\n/g, '<br>');
                
                contentDiv.html(contentHtml).show();
                updateFormDiv.empty();
            };
            
            // 댓글 수정 저장
            window.updateStudyReply = function(replyNo) {
                const updateInput = $('#update-input-' + replyNo);
                const updatedContent = updateInput.val().trim();
                
                if (updatedContent.length === 0) {
                    alert('수정할 내용을 입력해주세요.');
                    return;
                }
                
                $.ajax({
                    url: "updateReply", // /study/updateReply
                    type: "POST",
                    data: { 
                        replyNo: replyNo,
                        replyContent: updatedContent
                    },
                    success: function(result) {
                        if (result) {
                            alert("댓글이 성공적으로 수정되었습니다.");
                            selectReplyList();
                        } else {
                            alert("댓글 수정에 실패했습니다.");
                        }
                    },
                    error: function() {
                        alert("댓글 수정 중 서버 통신 오류가 발생했습니다.");
                    }
                });
            };
            
            // 1-6. 댓글 삭제 버튼 클릭 이벤트 (동적 요소에 이벤트 위임)
            $(document).on('click', '.btn-reply-delete', function() {
                const replyNo = $(this).data('replyno');
                
                if (confirm("정말로 이 댓글을 삭제하시겠습니까?")) {
                    $.ajax({
                        url: "deleteReply", // /study/deleteReply
                        type: "POST",
                        data: { replyNo: replyNo },
                        success: function(result) {
                            if (result) { // true 반환
                                alert("댓글이 삭제되었습니다.");
                                selectReplyList(); // 댓글 목록 새로고침
                            } else {
                                alert("댓글 삭제에 실패했습니다.");
                            }
                        },
                        error: function() {
                            alert("댓글 삭제 중 서버 통신 오류가 발생했습니다.");
                        }
                    });
                }
            });
            
            // ===================================
            // 2. 수정/삭제 버튼 클릭 이벤트
            // ===================================
            // 삭제 버튼의 클래스를 매핑해줍니다.
            $(document).on('click', '.btn-delete', function() {
            	const studyNo = ${ sBbs.studyNo };
                if (confirm("정말로 이 게시글을 삭제하시겠습니까?")) { 
                    location.href = 'delete?studyNo=' + studyNo;
                }
            });
        });
    </script>
</body>
</html>