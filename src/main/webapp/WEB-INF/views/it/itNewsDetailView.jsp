<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${itDetail.itTitle} - IT 뉴스</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .detail-container { 
        	max-width: 900px; 
        	margin: 0 auto; 
        }
        .article-header { 
        	border-bottom: 2px solid #dee2e6; 
        	padding-bottom: 1rem; 
        	margin-bottom: 2rem; 
        }
        .article-meta { 
        	display: flex; 
        	gap: 2rem; 
        	flex-wrap: wrap; 
        	color: #6c757d; 
        	font-size: 0.9rem; 
        }
        .article-meta span { 
        	display: flex; 
        	align-items: center; 
        	gap: 0.5rem; 
        }
        .article-thumbnail { 
	        max-width: 100%; 
	        height: auto; 
	        border-radius: 0.5rem; 
	        box-shadow: 0 4px 6px rgba(0,0,0,0.1); 
        }
        .article-content { 
	        line-height: 1.8; 
	        font-size: 1.05rem; 
	        color: #333; 
	        white-space: pre-wrap; 
	        word-wrap: break-word; 
        }
        .bookmark-btn { 
        	transition: all 0.3s; 
        }
        .bookmark-btn:hover { 
        	transform: scale(1.1); 
        	background-color: #A094F2; /* 배경색을 #A094F2로 변경 */
            border-color: #A094F2; /* 테두리색도 동일하게 변경 */
            color: white; /* 마우스 오버 시 아이콘/글자 색을 흰색으로 변경 */
        }
        .bookmarked { 
        	color: #ffc107; 
        }
        
        /* 1. 북마크가 '추가된 상태'일 때 (btn-warning 상태) - 색상 변경 */
        /* 부트스트랩 스타일보다 우선하도록 !important 사용 */
        .bookmark-btn.btn-warning {
            background-color: #A094F2 !important; 
            border-color: #A094F2 !important;     
            color: white !important; /* 아이콘과 글자색 흰색으로 */
        }
        
        /* 2. 북마크가 '추가된 상태'에서 마우스 오버 시 (btn-warning:hover 상태) */
        /* 약간 어둡게 하거나 투명도를 조절하여 호버 효과를 줍니다. */
        .bookmark-btn.btn-warning:hover {
            background-color: #8C80E1 !important; /* 살짝 진한 색상 */
            border-color: #8C80E1 !important;     
            color: white !important;
        }

        /* 3. 북마크가 '추가 안 된 상태'에서 마우스 오버 시 (btn-outline-warning:hover 상태) */
        .bookmark-btn.btn-outline-warning:hover {
            background-color: #A094F2 !important; 
            border-color: #A094F2 !important; 
            color: white !important; 
        }

        /* .bookmarked 클래스는 아이콘 색상을 설정하지만, 
           위의 btn-warning 스타일이 더 구체적이라 불필요하거나 덮어쓰입니다.
           혹시 몰라 유지하되, 위에서 white로 강제했기 때문에 이 부분은 큰 의미가 없습니다. */
        .bookmarked { 
        	color: #ffc107;
        }
        
    </style>
</head>
<body>
	<jsp:include page="../common/menubar.jsp" />
    <div class="container my-5 detail-container">
        <!-- 헤더 -->
        <div class="article-header">
            <div class="d-flex justify-content-between align-items-start mb-3">
                <h2 class="fw-bold">${itDetail.itTitle}</h2>
                
                <!-- 북마크 버튼 -->
                <c:choose>
                    <c:when test="${isLogin}">
                        <a href="${pageContext.request.contextPath}/it/bookmark?no=${itDetail.itNo}&redirect=detail" 
                           class="bookmark-btn btn ${isBookmarked ? 'btn-warning' : 'btn-outline-warning'}"
                           title="${isBookmarked ? '북마크 해제' : '북마크 추가'}">
                            <i class="bi ${isBookmarked ? 'bi-bookmark-fill' : 'bi-bookmark'}"></i>
                            <span class="badge bg-secondary">${bookmarkCount}</span>
                        </a>
                    </c:when>
                    <c:otherwise>
                        <button class="btn btn-outline-secondary" 
                                onclick="alert('로그인 후 이용 가능합니다.'); location.href='${pageContext.request.contextPath}/member/login';">
                            <i class="bi bi-bookmark"></i>
                            <span class="badge bg-secondary">${bookmarkCount}</span>
                        </button>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="article-meta">
                <span><i class="bi bi-building"></i><strong>언론사:</strong> ${itDetail.newspaper}</span>
                <span><i class="bi bi-person"></i><strong>기자:</strong> ${itDetail.reporter}</span>
                <span><i class="bi bi-calendar-event"></i><strong>등록일:</strong> ${itDetail.itCreateDate}</span>
                <span><i class="bi bi-eye"></i><strong>조회수:</strong> ${itDetail.itView}</span>
            </div>
        </div>
        
        <!-- 썸네일 -->
        <c:if test="${not empty itDetail.thumbnail}">
            <div class="text-center mb-4">
                <img src="${itDetail.thumbnail}" alt="뉴스 썸네일" class="article-thumbnail">
            </div>
        </c:if>

        <!-- 알림 메시지 -->
        <c:if test="${not empty alertMsg}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${alertMsg}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- 본문 -->
        <div class="article-content mb-5">
            <c:choose>
                <c:when test="${not empty itDetail.itContent}">
                    <div style="white-space: pre-wrap;">${itDetail.itContent}</div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-info">
                        <i class="bi bi-info-circle"></i> 본문 내용이 없습니다.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- 버튼 영역 -->
        <div class="d-flex justify-content-between align-items-center border-top pt-4">
            <a href="${pageContext.request.contextPath}/it/list" class="btn btn-outline-secondary">
                <i class="bi bi-list"></i> 목록으로
            </a>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp" />
</body>
</html>