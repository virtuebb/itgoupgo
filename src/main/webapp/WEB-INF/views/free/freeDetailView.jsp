<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 자유 게시판 상세</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
	/* 게시판 공통 스타일 */
	:root {
	    --color-primary: #A094F2;
	    --color-secondary: #BFA07A;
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
	}
	
	.detail-title h2 {
	    margin: 0;
	    padding: 0;
	    font-size: 1.5rem; 
	    font-weight: 700;
	    color: #333;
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
	    margin-bottom: 0 !important;
	}
	
	.detail-content > * {
	    margin-bottom: 0 !important; 
	    padding-bottom: 0; 
	}
	
	.detail-content img {
	    max-width: 100%; 
	    height: auto;
	}
    
    /* 좋아요/싫어요 UI */
    .vote-area {
        margin-top: 20px;
        display: flex;
        gap: 5px;
        align-items: center;
        justify-content: flex-end;
    }
    .vote-btn {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 10px 14px;
        border-radius: 999px;
        background: rgba(255,255,255,0.9);
        color: #333;
        border: 1px solid #e7e9ee;
        cursor: pointer;
        font-weight: 700;
        box-shadow: 0 4px 10px rgba(22,22,30,0.04);
        transition: background 0.12s, transform 0.08s, color 0.12s;
    }
    .vote-btn:hover { transform: translateY(-2px); }
    .vote-btn svg { width: 20px; height: 20px; fill: currentColor; }
    .vote-btn.active { background: var(--color-primary); color: #fff; border-color: transparent; }
    .vote-count { font-size: 0.95rem; color: inherit; }
    .vote-sep { width: 1px; height: 26px; background: #e6e9ef; margin: 0 8px; }
	
	/* 액션 버튼 영역 */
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
	.btn-secondary-custom:hover {
	    background-color: #5a6268;
	}
	
	.btn-warning-custom {
	    background-color: #ffc107;	
	    color: #212529;	
	    border: none;
	    padding: 0.5rem 1.25rem;
	    border-radius: 0.5rem;
	    font-weight: 600;
	    transition: background-color 0.2s ease;
	}
	.btn-warning-custom:hover {
	    background-color: #e0a800;
	}

	.btn-danger-custom {
	    background-color: #dc3545;	
	    color: white;
	    border: none;
	    padding: 0.5rem 1.25rem;
	    border-radius: 0.5rem;
	    font-weight: 600;
	    transition: background-color 0.2s ease;
	}
	.btn-danger-custom:hover {
	    background-color: #c82333;
	}
	
	/* =================================== */
	/* 댓글 영역 스타일 */
	/* =================================== */
	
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
	
	/* 댓글 입력 폼 */
	.reply-insert-form {
	    margin-bottom: 20px;
	}
	
	#replyContent {
	    width: 100%;
	    border: 1px solid #ccc;
	    border-radius: 5px;
	    resize: vertical;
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
	
	/* 로그인 안 했을 때 메시지 */
	.reply-login-alert {
	    text-align: center;
	    padding: 20px;
	    border: 1px solid #ddd;
	    background-color: #fff;
	    color: #6c757d;
	    border-radius: 5px;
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
	
	/* Primary 버튼 스타일 추가 */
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
</style>
</head>
<body>

    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        
        <div class="detail-card">
            
            <c:if test="${!empty fb}">
                <div class="detail-title">
                    <h2>${fb.freeTitle}</h2>
                </div>
                
				<div class="detail-info">
                   <div>
                       <span>작성자: ${fb.writerId}</span>
                   </div>
                   <div>
                       <span>작성일: 
                           <fmt:formatDate value="${fb.freeCreateDate}" pattern="yyyy.MM.dd HH:mm"/>
                       </span>
                       <span class="ms-3"><i class="fa-regular fa-eye"></i> ${fb.freeView}</span>
                   </div>
               </div>
                
                <div class="detail-content">
                    ${fb.freeContent}
                </div>
                
                <!-- 좋아요/싫어요 영역 -->
                <div class="vote-area" id="voteArea">
                    <!-- like -->
                    <button type="button" id="likeBtn" class="vote-btn" title="좋아요">
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 21h4V9H2v12zm19-11c0-1.11-.89-2-2-2h-6.31l.95-4.57.03-.32c0-.41-.17-.79-.44-1.06L12.17 2 6.59 7.59C6.22 7.95 6 8.45 6 9v9c0 1.1.9 2 2 2h7c.82 0 1.54-.5 1.84-1.25L22 10.5c.09-.23.14-.47.14-.72v-0.5z"/></svg>
                        <span class="vote-count" id="likeCountSpan">0</span>
                    </button>

                    <div class="vote-sep" aria-hidden="true"></div>

                    <!-- dislike -->
                    <button type="button" id="dislikeBtn" class="vote-btn" title="싫어요">
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M22 3h-4v12h4V3zM2 13c0 1.11.89 2 2 2h6.31l-.95 4.57-.03.32c0 .41.17.79.44 1.06L11.83 22l5.58-5.59c.37-.36.59-.86.59-1.41V4c0-1.1-.9-2-2-2H8c-.82 0-1.54.5-1.84 1.25L2 13.5C1.91 13.73 1.86 13.97 1.86 14.22V14z"/></svg>
                        <span class="vote-count" id="dislikeCountSpan">0</span>
                    </button>
                </div>
                
                <div class="btn-actions">
                    <c:if test="${ not empty loginUser and loginUser.memberNo eq fb.memberNo }">
                        <button type="button" class="btn-warning-custom btn-update">수정</button>
                        <button type="button" class="btn-danger-custom btn-delete">삭제</button>	
                    </c:if>
                    
                    <button type="button" class="btn-secondary-custom" onclick="location.href='/community/free/list';">목록으로</button>
                </div>
                
                <!-- 삭제용 Hidden form -->
                <form action="delete/${fb.freeNo}" method="post" id="deleteForm">
                    <input type="hidden" name="freeNo" value="${fb.freeNo}">
                </form>

                <%-- =================================== --%>
                <%-- 댓글 영역 (Reply Area) 시작  --%>
                <%-- =================================== --%>
                <div class="reply-area">
                    
                    <div class="reply-header">
                        <i class="fa-solid fa-comment-dots me-2"></i>댓글 (<span id="replyCount">0</span>)
                    </div>
                    
                    <%-- 댓글 입력 폼 --%>
                    <c:choose>
                        <c:when test="${ not empty loginUser }">
                            <div class="reply-insert-form">
                                <form action="reply/insert" method="post" id="replyInsertForm">
                                    <input type="hidden" name="freeNo" value="${ fb.freeNo }">
                                    <div class="mb-2">
                                        <textarea class="form-control" id="replyContent" name="freeReplyContent" rows="3" placeholder="${ loginUser.memberNick }님, 댓글을 입력하세요. (최대 250자)" maxlength="250"></textarea>
                                    </div>
                                    <div class="d-flex justify-content-end">
                                        <button type="button" id="btn-reply-register" class="btn-primary-custom">댓글 등록</button>
                                    </div>
                                </form>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="reply-login-alert">
                                댓글을 작성하려면 <a href="/community/member/login" style="color: var(--color-primary); font-weight: bold;">로그인</a>해주세요.
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <%-- 댓글 목록이 표시될 영역 --%>
                    <ul class="reply-list" id="replyListArea">
                        <%-- 댓글 목록이 AJAX로 로드되어 여기에 추가됩니다. --%>
                    </ul>
                    
                </div>
                <%-- 댓글 영역 끝 --%>

            </c:if>

            <c:if test="${empty fb}">
                <p style="text-align:center; color:red;">게시글을 찾을 수 없습니다.</p>
                <div class="btn-actions">
                    <button type="button" class="btn-secondary-custom" onclick="location.href='list';">목록으로</button>
                </div>
            </c:if>
            
        </div> <%-- detail-card 끝 --%>
    </div>

    <jsp:include page="../common/footer.jsp"/>

    <script>
        $(function() {
            // =======================================
            // 필수 추가: 게시글 번호 (FREE_NO) 변수 선언
            const FREE_NO = ${ fb.freeNo };
            // =======================================
            
            // 1. 게시글 삭제 버튼 클릭 이벤트 
            $('.btn-delete').on('click', function() {
                const freeNo = ${ fb.freeNo };
                if (confirm("정말로 게시글을 삭제하시겠습니까? 삭제된 파일은 복구할 수 없습니다.")) {
                    document.getElementById('deleteForm').submit();
                }
            });

            // 2. 게시글 수정 버튼 클릭 이벤트 
            $('.btn-update').on('click', function() {
                const freeNo = ${ fb.freeNo };	
                location.href = 'updateForm/' + freeNo;
            });
            
            // ---------- 좋아요/싫어요 로직 ----------
            const likeUrlBase = '/community/free';

            function getCsrfHeader(xhr) {
                const header = $('meta[name="_csrf_header"]').attr('content');
                const token = $('meta[name="_csrf"]').attr('content');
                if (header && token) xhr.setRequestHeader(header, token);
            }

            function loadLikeStatus() {
                $.ajax({
                    url: likeUrlBase + '/like/status',
                    type: 'GET',
                    data: { freeNo: FREE_NO },
                    success: function(res) {
                        if (!res) return;
                        if (res.status === 'success' && res.data) {
                            const d = res.data;
                            $('#likeCountSpan').text(d.likeCount || 0);
                            $('#dislikeCountSpan').text(d.dislikeCount || 0);
                            $('#likeBtn').toggleClass('active', !!d.liked);
                            $('#dislikeBtn').toggleClass('active', !!d.disliked);
                        }
                    },
                    error: function() { console.log('like status load error'); }
                });
            }

            // 토글 공통
            function toggleVote(action) {
                const btn = (action === 'like') ? $('#likeBtn') : $('#dislikeBtn');
                btn.prop('disabled', true);
                $.ajax({
                    url: likeUrlBase + '/' + action,
                    type: 'POST',
                    data: { freeNo: FREE_NO },
                    beforeSend: function(xhr){ getCsrfHeader(xhr); },
                    success: function(res) {
                        if (!res) { alert('응답 없음'); return; }
                        if (res.status === 'loginRequired') { alert('로그인 후 이용해주세요.'); return; }
                        if (res.status === 'success' && res.data) {
                            const d = res.data;
                            $('#likeCountSpan').text(d.likeCount || 0);
                            $('#dislikeCountSpan').text(d.dislikeCount || 0);
                            if (action === 'like') {
                                $('#likeBtn').toggleClass('active', !!d.liked);
                                $('#dislikeBtn').toggleClass('active', !!d.disliked);
                            } else {
                                $('#dislikeBtn').toggleClass('active', !!d.disliked);
                                $('#likeBtn').toggleClass('active', !!d.liked);
                            }
                        }
                    },
                    error: function() { alert('요청 중 오류가 발생했습니다.'); },
                    complete: function() { btn.prop('disabled', false); }
                });
            }

            // 클릭 핸들러
            $('#likeBtn').on('click', function(){ toggleVote('like'); });
            $('#dislikeBtn').on('click', function(){ toggleVote('dislike'); });

            // 초기 상태 로드
            loadLikeStatus();
            
            // ===================================
            // 댓글 기능 AJAX 시작
            // ===================================
            
            // 페이지 로딩 시 댓글 목록 조회 함수 호출
            selectReplyList();
            
            // 댓글 등록 버튼 클릭 이벤트
            $('#btn-reply-register').on('click', function() {
                
                if (${ empty loginUser }) {
                    alert("로그인 후 댓글을 등록할 수 있습니다.");
                    return;
                }
                
                const replyContent = $('#replyContent').val().trim();
                
                if (replyContent.length === 0) {
                    alert("댓글 내용을 입력해주세요.");
                    $('#replyContent').focus();
                    return;
                }
                
                $.ajax({
                    url: "${pageContext.request.contextPath}/free/reply/insert",
                    type: "POST",
                    data: { 
                        freeNo: FREE_NO,
                        freeReplyContent: replyContent 
                    },
                    success: function(result) {
                        if (result === "success") {
                            $('#replyContent').val('');
                            selectReplyList();
                        } else if (result === "loginRequired") {
                            alert("로그인 후 댓글을 등록할 수 있습니다.");
                        } else {
                            alert("댓글 등록에 실패했습니다. 잠시 후 다시 시도해주세요.");
                        }
                    },
                    error: function() {
                        alert("댓글 등록 중 서버 통신 오류가 발생했습니다.");
                    }
                });
            });
            
            // 댓글 목록 조회 AJAX 함수
            function selectReplyList() {
                $.ajax({
                    url: "${pageContext.request.contextPath}/free/reply/list",
                    data: { freeNo: FREE_NO },
                    dataType: "json",
                    success: function(replyList) {
                        displayReplyList(replyList);
                    },
                    error: function(xhr, status, error) {
                        console.error("댓글 목록 조회 실패:", error);
                        const $listArea = $('#replyListArea');
                        $listArea.html('<li class="reply-item"><div class="reply-content-text" style="color:#dc3545;">댓글을 불러오는데 실패했습니다.</div></li>');
                    }
                });
            }
            
            // 날짜 포맷팅 함수 (공통)
            function formatReplyDate(dateString) {
                if (!dateString) return '작성일 정보 없음';
                try {
                    const date = new Date(dateString);
                    if (isNaN(date.getTime())) return dateString;
                    const year = date.getFullYear();
                    const month = String(date.getMonth() + 1).padStart(2, '0');
                    const day = String(date.getDate()).padStart(2, '0');
                    const hours = String(date.getHours()).padStart(2, '0');
                    const minutes = String(date.getMinutes()).padStart(2, '0');
                    return year + '.' + month + '.' + day + ' ' + hours + ':' + minutes;
                } catch (e) {
                    return dateString;
                }
            }

            // 댓글 내용 안전하게 처리: 서버에서 이미 이스케이프(&lt; &gt; 등)를 한 경우
            // 중복 인코딩을 피하기 위해 간단한 검사 후 줄바꿈만 <br>로 변환합니다.
            function escapeHtmlOnce(str) {
                if (!str) return '';
                // 서버에서 이미 &lt; &gt; &amp; 등으로 치환된 경우
                if (str.indexOf('&lt;') !== -1 || str.indexOf('&gt;') !== -1 || str.indexOf('&amp;') !== -1 || /&#\d+;/.test(str)) {
                    return str.replace(/\n/g, '<br>');
                }
                // 그렇지 않으면 클라이언트에서 기본 이스케이프를 수행하고 줄바꿈을 <br>로
                return str.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/\n/g, '<br>');
            }
            
            // 댓글 목록 HTML 생성 및 표시 함수
            function displayReplyList(replyList) {
                const $listArea = $('#replyListArea');
                const $replyCount = $('#replyCount');
                $listArea.empty();
                
                // 댓글 개수 업데이트
                $replyCount.text(replyList ? replyList.length : 0);
                
                if (!replyList || replyList.length === 0) {
                    $listArea.html('<li class="reply-item"><div class="reply-content-text" style="text-align:center; color:#6c757d;">첫 댓글을 작성해주세요!</div></li>');
                    return;
                }
                
                $.each(replyList, function(index, reply) {
                    if (!reply) return;
                    
                    let html = '<li class="reply-item" data-replyno="' + (reply.freeReplyNo || '') + '">';
                    html += '<div class="reply-meta">';
                    html += '<div><span class="reply-writer">' + (reply.writerId || '알 수 없음') + '</span>';
                    html += '<span class="ms-3">' + formatReplyDate(reply.freeReplyDate) + '</span></div>';
                    html += '<div>';
                    
                    // 현재 로그인 사용자와 댓글 작성자가 같을 경우에만 수정/삭제 버튼 표시
                    const loginUserNo = ${ not empty loginUser ? loginUser.memberNo : 0 };
                    if (loginUserNo !== 0 && loginUserNo === reply.memberNo) {
                        const escapedContent = (reply.freeReplyContent || '').replace(/'/g, "\\'").replace(/\n/g, '\\n');
                        html += '<span class="reply-action-btn btn-reply-update" data-replyno="' + reply.freeReplyNo + '" data-content="' + escapedContent + '">수정</span>';
                        html += '<span class="reply-action-btn btn-reply-delete" data-replyno="' + reply.freeReplyNo + '">삭제</span>';
                    }
                    
                    html += '</div>';
                    html += '</div>'; // .reply-meta
                    
                    // 댓글 내용을 줄 바꿈 허용하여 표시 (XSS 방지)
                    const contentHtml = escapeHtmlOnce(reply.freeReplyContent || '');
                    html += '<div class="reply-content-text" id="content-' + reply.freeReplyNo + '">' + contentHtml + '</div>';
                    html += '<div id="update-form-' + reply.freeReplyNo + '"></div>';
                    html += '</li>';
                    
                    $listArea.append(html);
                });
            }
            
            // 댓글 수정 폼 표시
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
                    '<button class="save-btn" onclick="updateFreeReply(' + replyNo + ');">저장</button>' +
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
                const contentHtml = originalContent.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/\n/g, '<br>');
                
                contentDiv.html(contentHtml).show();
                updateFormDiv.empty();
            };
            
            // 댓글 수정 저장
            window.updateFreeReply = function(replyNo) {
                const updateInput = $('#update-input-' + replyNo);
                const updatedContent = updateInput.val().trim();
                
                if (updatedContent.length === 0) {
                    alert('수정할 내용을 입력해주세요.');
                    return;
                }
                
                $.ajax({
                    url: "${pageContext.request.contextPath}/free/reply/update",
                    type: "POST",
                    data: { 
                        freeReplyNo: replyNo,
                        freeReplyContent: updatedContent
                    },
                    success: function(result) {
                        if (result === "success") {
                            alert("댓글이 성공적으로 수정되었습니다.");
                            selectReplyList();
                        } else if (result === "loginRequired") {
                            alert("로그인 후 댓글을 수정할 수 있습니다.");
                        } else {
                            alert("댓글 수정에 실패했습니다.");
                        }
                    },
                    error: function() {
                        alert("댓글 수정 중 서버 통신 오류가 발생했습니다.");
                    }
                });
            };
            
            // 댓글 삭제 버튼 클릭 이벤트 (동적 요소에 이벤트 위임)
            $(document).on('click', '.btn-reply-delete', function() {
                const replyNo = $(this).data('replyno');
                
                if (confirm("정말로 이 댓글을 삭제하시겠습니까?")) {
                    $.ajax({
                        url: "${pageContext.request.contextPath}/free/reply/delete",
                        type: "POST",
                        data: { freeReplyNo: replyNo },
                        success: function(result) {
                            if (result === "success") {
                                alert("댓글이 삭제되었습니다.");
                                selectReplyList();
                            } else if (result === "loginRequired") {
                                alert("로그인 후 댓글을 삭제할 수 있습니다.");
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
        });
    </script>
</body>
</html>