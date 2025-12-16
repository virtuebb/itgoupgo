<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 정보나눔 상세</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
	/* 게시판 공통 스타일: infoListView의 변수 컨셉을 따름 */
	:root {
	    --color-primary: #A094F2;
	    --color-secondary: #BFA07A; /* 브라운 골드 [cite: 2] */
	    /* 카테고리 전용 색상 변수 추가 */
	    --cat-success: #28a745; /* Bootstrap Success */
	    --cat-info: #17a2b8;    /* Bootstrap Info */
	    --cat-warning: #ffc107; /* Bootstrap Warning */
	    --cat-dark: #343a40;    /* Bootstrap Dark */
	    --board-bg: #FFFFFF;
	    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	    --reply-bg: #f9f9ff; /* 댓글 영역 배경 (studyDetailView.jsp 값) */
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
	
	.detail-title {
	    border-bottom: 2px solid #eee;
	    padding-bottom: 15px;
	    margin-bottom: 20px;
	}
	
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
	
	.detail-content {
	    min-height: 50px;
	    padding: 5px 0;
	    line-height: 1.8;
	    color: #333;	
	    /* [추가] 혹시 모를 브라우저의 기본 하단 마진도 명시적으로 제거 */
	    margin-bottom: 0 !important;
	}
	
	/* 🌟 [핵심 수정] detail-content 내부의 모든 직계 자식 요소의 하단 마진을 강제 제거 */
	/* 내용이 <p> 태그로 묶이든, 다른 블록 요소로 묶이든, 그 하단 여백을 없앱니다. */
	.detail-content > * {
	    margin-bottom: 0 !important; 
	    padding-bottom: 0; 
	}
	
	.detail-content img {
	    max-width: 100%; 
	    height: auto;
	}
    
    /* [수정] 이미지 전용 영역 스타일 */
    .image-preview-area {
    		/* [수정] 상단 마진을 0으로 설정하여 detail-content와 간격을 최소화합니다. */
        margin-top: 0 !important;
        margin-bottom: 20px;
        padding-bottom: 0; /* 내부 패딩 제거 */
        /* 구분선 제거 */
    }

	/* [수정] 이미지 크기 제한 및 스타일 (가장 중요) */
    .image-preview-area img {
        display: block;
        margin-bottom: 15px; /* 이미지 간 간격 */
        max-height: 400px; /* 최대 높이 제한 */
        object-fit: contain;
        width: auto; /* 이미지 비율 유지 */
        max-width: 100%; /* 반응형 유지 */
        border-radius: 5px; /* 모서리 살짝 둥글게 */
    }

	.file-attach-area {
	    margin-top: 30px;
	    padding-top: 15px;
	    border-top: 1px dashed #ddd;
	}
	
	.file-item a {
	    color: var(--color-primary);
	    text-decoration: none;
	}
	
	.file-item a:hover {
	    text-decoration: underline;
	}
	
	.btn-actions {
	    margin-top: 30px;
	    display: flex;
	    justify-content: flex-end;
	    gap: 10px;
	}
	
	/* 버튼 스타일은 유지 */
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
	
	/* 🌟 [추가] 북마크 버튼 스타일 */
	.bookmark-btn {
	    cursor: pointer;
	    transition: color 0.2s, transform 0.1s;
	    font-size: 1.1em;
	    padding: 0 5px; /* 버튼 패딩 최소화 */
	    /* 기존 버튼 스타일과 차별화를 위해 배경/테두리 제거 */
	    border: none; 
	    background: none;
	    
	    margin-left: 30px;
	}
	
	.bookmark-icon {
	    /* 기본 아이콘: 빈 아이콘 */
	    color: #6c757d; /* 회색 */
	}
	
	/* 북마크된 상태 아이콘: 채워진 아이콘 (Primary 색상 적용) */
	.bookmark-icon.marked {
	    color: var(--color-primary); /* #A094F2 */
	}
	
	/* 북마크 버튼 호버 효과 */
	.bookmark-btn:hover .bookmark-icon {
	    color: #8F84E0; /* 호버 시 색상 강조 */
	    transform: scale(1.1);
	}
	
	/* 텍스트 스타일 */
	.bookmark-text {
	    font-size: 0.9em;
	    margin-left: 5px;
	    vertical-align: middle;
	    color: #6c757d;
	}
	.bookmark-icon.marked + .bookmark-text {
	    color: var(--color-primary); /* 마크된 상태의 텍스트도 색상 적용 */
	}
	
	/* =================================== */
	/* 🌟 댓글 영역 스타일 추가 🌟 */
	/* =================================== */
	
	.reply-area {
	    margin-top: 40px; /* studyDetailView.jsp와 유사하게 40px로 수정 */
	    padding-top: 20px;
	    border-top: 1px solid #ddd; /* studyDetailView.jsp 스타일 적용 */
	    padding-bottom: 0; /* 불필요한 패딩 제거 */
	    background-color: transparent; /* detail-card 외부에 있으므로 배경/그림자 제거 */
	    box-shadow: none;
	}
	
	.reply-header {
	    font-size: 1.2em;
	    font-weight: 700;
	    color: #333;
	    margin-bottom: 20px;
	    /* 기존 border-bottom 제거 및 studyDetailView.jsp의 <h2> 스타일로 통일 고려 */
	    /* studyDetailView에서는 별도 header 태그 없이 <h4>로 시작하므로, 여기서는 border-bottom을 제거하고 아래 list를 통일 */
	    border-bottom: none; 
	    padding-bottom: 0;
	}
	
	/* 댓글 입력 폼 */
	.reply-form-container {
	    margin-bottom: 20px; /* 아래 목록과 간격 조정 */
	    padding: 0;
	    border: none;
	    background-color: transparent;
	}
	
	#replyContent {
	    width: 100%;
	    border: 1px solid #ccc; /* 테두리 추가 */
	    border-radius: 5px;
	    resize: vertical; /* 수직 리사이즈 허용 */
	    padding: 10px;
	    font-size: 0.95em;
	    min-height: 80px; /* 최소 높이 지정 */
	    max-height: 200px;
	}
	
	#replyContent:focus {
	    outline: none;
	    border-color: var(--color-primary);
	}
	
	#btn-reply-register {
	    flex-shrink: 0;
	    width: auto;
	    height: auto;
	    margin-left: 0;
	    padding: 0.25rem 0.5rem; /* Bootstrap btn-sm 유사 패딩 */
	    font-size: 0.875rem; /* Bootstrap btn-sm 유사 폰트 크기 */
	    line-height: 1.5;
	    background-color: var(--color-primary);
	    color: white;
	    border: 1px solid var(--color-primary);
	    border-radius: 0.25rem; /* 5px 대신 0.25rem */
	    font-weight: 600;
	    transition: background-color 0.2s ease;
	    
	    /* 폼 전체가 아닌 버튼만 있으므로 flex-shrink 등의 속성 제거 */
	    align-self: flex-end; /* 부모 div가 flex일 경우 */
	}
	
	#btn-reply-register:hover {
	    background-color: #8F84E0;
	}
	
	/* 댓글 리스트 */
	.reply-list {
	    padding: 0;
	    list-style: none;
	    margin: 20px 0; /* studyDetailView.jsp와 동일 */
	}
	
	.reply-item {
	    /* studyDetailView.jsp 스타일로 변경 */
	    background-color: var(--reply-bg); /* studyDetailView.jsp에서 정의된 #f9f9ff */
	    border-radius: 5px;
	    padding: 15px;
	    margin-bottom: 10px; /* 댓글 간 구분 여백 */
	    border-left: 3px solid var(--color-primary); /* 핵심 구분 테두리 */
	    border-bottom: none; /* 기존 점선 테두리 제거 */
	}
	
	.reply-item:last-child {
	    border-bottom: none;
	}
	
	.reply-meta {
	    /* studyDetailView.jsp 스타일과 유사하게 수정 */
	    display: flex;
	    justify-content: space-between;
	    align-items: center;
	    font-size: 0.85em; /* studyDetailView.jsp와 유사 */
	    color: #666; /* studyDetailView.jsp와 유사 */
	    margin-bottom: 5px;
	}
	
	.reply-writer {
	    font-weight: bold; /* studyDetailView.jsp와 동일 */
	    color: #333; /* studyDetailView.jsp와 동일 */
	    font-size: 1em; /* 부모의 0.85em에 맞춰서 상대적으로 키움 */
	}
	
	.reply-date {
	    font-size: 1em;
	    color: #999;
	}
	
	.reply-content-text {
	    color: #333;
	    margin-left: 0; /* 왼쪽 여백 제거 */
	    line-height: 1.5; /* studyDetailView.jsp와 유사 */
	    margin-top: 5px; /* studyDetailView.jsp와 유사 */
	    word-wrap: break-word;
	}
	
	.reply-controls {
	    margin-top: 5px;
	    text-align: right;
	}
	
	.reply-controls button {
	    background: none;
	    border: none;
	    color: #aaa; /* studyDetailView.jsp와 동일 */
	    font-size: 0.7em; /* studyDetailView.jsp와 동일 */
	    cursor: pointer;
	    margin-left: 10px;
	    transition: color 0.2s;
	}
	
	.reply-controls button:hover {
	    color: var(--color-primary);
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
	
	/* 로그인 안 했을 때 메시지 */
	.reply-login-alert {
	    text-align: center;
	    padding: 20px;
	    /* studyDetailView.jsp의 .text-center .p-3 .border .rounded 스타일과 유사하게 변경 */
	    border: 1px solid #ddd;
	    background-color: #fff;
	    color: #6c757d;
	    border-radius: 5px;
	}
	
	/* 🌟 [추가] 카테고리 뱃지 공통 스타일 🌟 */
	.info-category-badge {
	    /* 모서리를 더 둥글게 만들기 위해 기존 rounded-pill 클래스를 사용하지만,
	       패딩을 늘려 여백을 확보합니다. */
	    padding: 0.35em 0.8em; /* 상하 패딩 증가, 좌우 패딩 증가 */
	    font-size: 1.05rem !important; /* 글꼴 크기 약간 키움 */
	    font-weight: 600;
	    line-height: 1; /* 높이 고정 */
	    white-space: nowrap;
	    border-radius: 50rem; /* pill 형태 보장 */
	    color: #FFFFFF !important; /* 기본 글꼴 색상은 흰색으로 강제 */
	}
	
	/* 🌟 카테고리별 색상 클래스 (배경만 지정) 🌟 */
	.bg-cat-primary { background-color: var(--color-primary) !important; }
	.bg-cat-secondary { background-color: var(--color-secondary) !important; }
	.bg-cat-success { background-color: var(--cat-success) !important; }
	.bg-cat-info { background-color: var(--cat-info) !important; }
	.bg-cat-warning { background-color: var(--cat-warning) !important; color: #212529 !important; } /* Warning은 텍스트를 검은색으로 */
	.bg-cat-dark { background-color: var(--cat-dark) !important; }
	
	/* detail-title 스타일 조정 */
	.detail-title {
	    border-bottom: 2px solid #eee;
	    padding-bottom: 15px;
	    margin-bottom: 20px;
	    display: flex; /* 제목과 뱃지를 인라인으로 배치하기 위해 flex 적용 */
	    align-items: center;
	    gap: 10px;
	}
	
	/* 기존 h2 스타일을 재정의하여 detail-title 내부의 h2에 적용 */
	.detail-title h2 {
	    margin: 0;
	    padding: 0;
	    font-size: 1.5rem; 
	    font-weight: 700;
	}
</style>

</head>
<body>

    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        
        <div class="detail-card">
            
            <%-- 🌟 [수정] detail-title에 flex 스타일 적용 및 카테고리 뱃지에 커스텀 스타일 적용 🌟 --%>
            <div class="detail-title">
                <c:choose>
                    <%-- 🎓 개발자 교육/부트캠프 (Primary: 연보라) --%>
                    <c:when test="${ iBbs.infoCategory eq 'BOOTCAMP' }">
                        <span class="info-category-badge bg-cat-primary">🎓 개발자 교육/부트캠프</span>
                    </c:when>
                    
                    <%-- 🚀 핵심 기술 트렌드 (Secondary: 브라운 골드) --%>
                    <c:when test="${ iBbs.infoCategory eq 'TECH_TREND' }">
                        <span class="info-category-badge bg-cat-secondary">🚀 핵심 기술 트렌드</span>
                    </c:when>
                    
                    <%-- 🛠️ 실무 개발 노하우 (Success: 초록) --%>
                    <c:when test="${ iBbs.infoCategory eq 'KNOWHOW' }">
                        <span class="info-category-badge bg-cat-success">🛠️ 실무 개발 노하우</span>
                    </c:when>
                    
                    <%-- 📚 추천 자료 & 학습 (Info: 파랑) --%>
                    <c:when test="${ iBbs.infoCategory eq 'RESOURCES' }">
                        <span class="info-category-badge bg-cat-info">📚 추천 자료 & 학습</span>
                    </c:when>
                    
                    <%-- 📢 개발자 행사 & 모임 (Warning: 노랑, 텍스트 검은색) --%>
                    <c:when test="${ iBbs.infoCategory eq 'EVENT' }">
                        <span class="info-category-badge bg-cat-warning">📢 개발자 행사 & 모임</span>
                    </c:when>
                    
                    <%-- 💼 채용/커리어 인사이트 (Dark: 진회색) --%>
                    <c:when test="${ iBbs.infoCategory eq 'CAREER' }">
                        <span class="info-category-badge bg-cat-dark">💼 채용/커리어 인사이트</span>
                    </c:when>
                    
                    <c:otherwise>
                        <%-- 기본 (Secondary: 회색) --%>
                        <span class="info-category-badge text-bg-secondary">기타: ${ iBbs.infoCategory }</span>
                    </c:otherwise>
                </c:choose>
                <h2>${ iBbs.infoTitle }</h2>
            </div>
            
			<div class="detail-info">
                <div>
                    <span>작성자: ${ iBbs.writerNickName }</span>
                    
                    <%-- [추가] 북마크 버튼 영역 (로그인 시에만) --%>
                    <c:if test="${ not empty loginUser }">
                    <button type="button" class="bookmark-btn" 
                            data-infono="${ iBbs.infoNo }">
                        
                        <c:choose>
                            <c:when test="${ isBookmarked }">
                                <i class="fa-solid fa-bookmark bookmark-icon marked"></i>
                                <span class="bookmark-text">북마크 취소</span>
                            </c:when>
                            <c:otherwise>
                                <i class="fa-regular fa-bookmark bookmark-icon"></i>
                                <span class="bookmark-text">북마크</span>
                            </c:otherwise>
                        </c:choose>
                    </button>
                    </c:if>
                </div>
                <div>
                    <span>작성일: 
                        <fmt:parseDate value="${ iBbs.infoCreateDate }" pattern="yyyy-MM-dd HH:mm:ss" var="dateObj" />
                        <fmt:formatDate value="${ dateObj }" pattern="yyyy.MM.dd HH:mm"/>
                    </span>
                    <span class="ms-3"><i class="fa-regular fa-eye"></i> ${ iBbs.infoView }</span>
                </div>
            </div>
            
            <div class="detail-content">
                ${ iBbs.infoContent }
            </div>
            
            <c:if test="${ not empty iBbs.fileList }">
                <div class="image-preview-area">
                    
                    <c:forEach var="file" items="${ iBbs.fileList }">
                        <c:set var="fileName" value="${ file.originName }" />
                        <c:set var="ext" value="${ fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase() }" />
                        
                        <c:if test="${ ext eq 'jpg' || ext eq 'jpeg' || ext eq 'png' || ext eq 'gif' || ext eq 'bmp' }">
                            
                            <%-- 🌟 첨부 이미지 제목 텍스트 및 구분선 로직 제거 🌟 --%>
                            <img src="download?fileNo=${ file.fileNo }" 
                                 alt="${ file.originName }" 
                                 class="img-fluid rounded mb-3"> 
                        </c:if>
                    </c:forEach>
                </div>
            </c:if>
            <c:if test="${ not empty iBbs.fileList }">
                <div class="file-attach-area">
                    <h5 class="mb-3"><i class="fa-solid fa-paperclip me-2"></i>첨부 파일 (${ iBbs.fileList.size() }개)</h5>
                    <ul class="list-unstyled mt-3">
                        <c:forEach var="file" items="${ iBbs.fileList }">
                            <li class="file-item mb-1">
                                <a href="#" class="file-download-link" data-fileno="${ file.fileNo }">	
                                    <i class="fa-solid fa-download me-2"></i>
                                    ${ file.originName }
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </c:if>
            <div class="btn-actions">
                <c:if test="${ not empty loginUser and loginUser.memberNo eq iBbs.memberNo }">
                    <button type="button" class="btn-warning-custom btn-update">수정</button>
                    <button type="button" class="btn-danger-custom btn-delete">삭제</button>	
                </c:if>
                
                <button type="button" class="btn-secondary-custom" onclick="location.href='list';">목록으로</button>
            </div>
            

        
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
					    <div class="reply-insert-form"> <%-- studyDetailView.jsp의 클래스 사용 --%>
					        <form action="insertReply" method="post" id="replyInsertForm">
					            <input type="hidden" name="infoNo" value="${ iBbs.infoNo }"> <%-- infoNo 추가 --%>
					            <div class="mb-2">
					                <textarea class="form-control" id="replyContent" name="replyContent" rows="3" placeholder="${ loginUser.memberNick }님, 댓글을 입력하세요. (최대 250자)" maxlength="250"></textarea>
					            </div>
					            <div class="d-flex justify-content-end">
					                <button type="button" id="btn-reply-register" class="btn btn-primary btn-sm btn-primary-custom">댓글 등록</button>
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
    		</div> <%-- detail-card 끝 --%>
    </div>

    <jsp:include page="../common/footer.jsp"/>
    
    <script>
        $(function() {
        		// =======================================
            // 💡 필수 추가: 게시글 번호 (INFO_NO) 변수 선언
            // 댓글 기능(selectReplyList, insertReply)에서 전역적으로 사용하기 위해 선언합니다.
            const INFO_NO = ${ iBbs.infoNo };
            // =======================================
            	
	        // 1. 게시글 삭제 버튼 클릭 이벤트 
	        $('.btn-delete').on('click', function() {
	            const infoNo = ${ iBbs.infoNo };
	            if (confirm("정말로 게시글을 삭제하시겠습니까? 삭제된 파일은 복구할 수 없습니다.")) {
	                location.href = 'delete?infoNo=' + infoNo;
	            }
	        });
	
	        // 2. 게시글 수정 버튼 클릭 이벤트 
	        $('.btn-update').on('click', function() {
	            const infoNo = ${ iBbs.infoNo };	
	            location.href = 'updateForm?infoNo=' + infoNo;
	        });
	        
            // 3. 첨부 파일 다운로드 클릭 이벤트 
            $('.file-download-link').on('click', function(e) {
	            e.preventDefault();
	            const fileNo = $(this).data('fileno');	
	            
	            if (fileNo) {
	                // Controller의 @GetMapping("/download")로 요청
	                location.href = 'download?fileNo=' + fileNo;
	            }
            });
            
         	// 4. 북마크 토글 기능 AJAX
            $('.bookmark-btn').on('click', function() {
                const $btn = $(this);
                const infoNo = $btn.data('infono');
                
                // 로그인 여부 체크는 Controller에서도 하지만, 클라이언트 경고를 위해 추가
                if (!${ not empty loginUser }) {
                    alert("로그인 후 북마크 기능을 이용할 수 있습니다.");
                    return;
                }
                
                $.ajax({
                    url: "bookmark", // /info/bookmark (Controller의 RequestMapping 기준)
                    type: "POST",
                    data: { infoNo: infoNo },
                    success: function(result) {
                        const $icon = $btn.find('.bookmark-icon');
                        const $text = $btn.find('.bookmark-text');
                        
                        if (result === "INSERTED") {
                            // 등록 성공 시
                            $icon.removeClass('fa-regular').addClass('fa-solid marked');
                            $text.text('북마크 취소');
                            alert("게시글을 북마크했습니다!");
                        } else if (result === "DELETED") {
                            // 삭제 성공 시
                            $icon.removeClass('fa-solid marked').addClass('fa-regular');
                            $text.text('북마크');
                            alert("북마크을 취소했습니다.");
                        } else if (result === "NOLOGIN") {
                            // Controller에서 NOLOGIN을 반환할 경우
                            alert("로그인 후 북마크 기능을 이용할 수 있습니다.");
                        } else {
                            // ERROR를 반환하거나 예상치 못한 오류 발생 시
                            alert("북마크 처리 중 오류가 발생했습니다.");
                        }
                    },
                    error: function() {
                        alert("서버 통신 중 오류가 발생했습니다. 잠시 후 다시 시도해주세요.");
                    }
                });
            });
         	
         	// ===================================
            // 🌟 5. 댓글 기능 AJAX 시작 🌟
            // ===================================
            
            // 5-1. 페이지 로딩 시 댓글 목록 조회 함수 호출
            selectReplyList();
            
            // 5-2. 댓글 등록 버튼 클릭 이벤트
            $('#btn-reply-register').on('click', function() {
            	
            	if (${ empty loginUser }) {
            		// 이 영역은 로그인 상태에서만 보이지만, JS 로직 상 다시 한번 방어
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
                    url: "insertReply", // /info/insertReply
                    type: "POST",
                    data: { 
                    	infoNo: INFO_NO,
                    	replyContent: replyContent 
                    },
                    success: function(result) {
                        if (result) { // true 반환
                            $('#replyContent').val(''); // 입력창 비우기
                            selectReplyList(); // 댓글 목록 새로고침
                        } else {
                            alert("댓글 등록에 실패했습니다. 잠시 후 다시 시도해주세요.");
                        }
                    },
                    error: function() {
                        alert("댓글 등록 중 서버 통신 오류가 발생했습니다.");
                    }
                });
            });
            
            // 5-3. 댓글 목록 조회 AJAX 함수
            function selectReplyList() {
                $.ajax({
                    url: "replyList", // /info/replyList
                    data: { infoNo: INFO_NO },
                    dataType: "json", // 응답 타입을 JSON으로 지정
                    success: function(replyList) {
                    	// 댓글 목록을 HTML로 만들어서 영역에 채우기
                        displayReplyList(replyList);
                    },
                    error: function() {
                        // console.error("댓글 목록 조회 실패");
                        const $listArea = $('#replyListArea');
                        $listArea.html('<li class="reply-item"><div class="reply-content-text" style="color:#dc3545;">댓글을 불러오는데 실패했습니다.</div></li>');
                    }
                });
            }
            
            // 5-4. 댓글 목록 HTML 생성 및 표시 함수
            function displayReplyList(replyList) {
                const $listArea = $('#replyListArea');
                $listArea.empty(); // 기존 목록 비우기
                
                if (replyList.length === 0) {
                    $listArea.html('<li class="reply-item"><div class="reply-content-text" style="text-align:center; color:#6c757d;">아직 등록된 댓글이 없습니다.</div></li>');
                    return;
                }
                
                $.each(replyList, function(index, reply) {
                    let html = '<li class="reply-item" data-replyno="' + reply.replyNo + '">';
                    html += '<div class="reply-meta">';
                    html += '<div><span class="reply-writer">' + reply.writerNickName + '</span>';
                    html += '<span class="reply-date ms-3">' + reply.replyCreateDate + '</span></div>';
                    
                    // 현재 로그인 사용자와 댓글 작성자가 같을 경우에만 수정/삭제 버튼 표시
                    const loginUserNo = ${ not empty loginUser ? loginUser.memberNo : 0 };
                    if (loginUserNo !== 0 && loginUserNo === reply.memberNo) {
                    	html += '<div class="reply-controls">';
                    	// 댓글 내용을 이스케이프 처리하여 수정 폼에 전달
                    	const escapedContent = (reply.replyContent || '').replace(/'/g, "\\'").replace(/\n/g, '\\n');
                    	html += '<button type="button" class="btn-reply-update" data-replyno="' + reply.replyNo + '" data-content="' + escapedContent + '">수정</button>';
                    	html += '<button type="button" class="btn-reply-delete" data-replyno="' + reply.replyNo + '">삭제</button>';
                    	html += '</div>';
                    }
                    
                    html += '</div>'; // .reply-meta
                    
                    // 댓글 내용을 줄 바꿈 허용하여 표시
                    const contentHtml = reply.replyContent.replace(/\n/g, '<br>');
                    html += '<div class="reply-content-text" id="content-' + reply.replyNo + '">' + contentHtml + '</div>';
                    html += '<div id="update-form-' + reply.replyNo + '"></div>';
                    html += '</li>';
                    
                    $listArea.append(html);
                });
            }
            
            // 5-5. 댓글 수정 폼 표시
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
                    '<button class="save-btn" onclick="updateInfoReply(' + replyNo + ');">저장</button>' +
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
            window.updateInfoReply = function(replyNo) {
                const updateInput = $('#update-input-' + replyNo);
                const updatedContent = updateInput.val().trim();
                
                if (updatedContent.length === 0) {
                    alert('수정할 내용을 입력해주세요.');
                    return;
                }
                
                $.ajax({
                    url: "updateReply", // /info/updateReply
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
            
            // 5-6. 댓글 삭제 버튼 클릭 이벤트 (동적 요소에 이벤트 위임)
            $(document).on('click', '.btn-reply-delete', function() {
                const replyNo = $(this).data('replyno');
                
                if (confirm("정말로 이 댓글을 삭제하시겠습니까?")) {
                    $.ajax({
                        url: "deleteReply", // /info/deleteReply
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
        });
    </script>
</body>
</html>