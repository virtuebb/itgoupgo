<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- main_new_section.jsp: 메인 페이지 최신글 섹션 (2열 그리드) -->

<style>
/* ---------------------------------------------------- */
/* 1. 최신글 전체 섹션 레이아웃 */
/* ---------------------------------------------------- */
.new-posts-wrapper {
    margin: 0 0 3rem 0; 
    width: 100%;
}

/* 섹션 타이틀 (공지사항과 동일하게 진한 연보라색 계열로 통일) */
.new-posts-wrapper .section-title {
    font-size: 1.5rem;
    font-weight: bold;
    color: #483d8b; /* 진한 연보라색 계열로 통일 */
    margin-bottom: 1.5rem;
}

/* 2열 그리드 컨테이너 */
.new-posts-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 2rem;
}

@media (max-width: 992px) {
    .new-posts-grid {
        grid-template-columns: 1fr;
        gap: 2rem;
    }
}

/* 그리드 자식이 긴 텍스트로 인해 컬럼 너비를 강제 확장하지 않도록 허용 */
.new-posts-grid > div {
    min-width: 0;
    display: flex;
    flex-direction: column;
}

/* ---------------------------------------------------- */
/* 2. 게시글 목록 스타일 (공지사항과 통일) */
/* ---------------------------------------------------- */
.new-posts-list {
    padding-left: 0;
    list-style: none;
}

/* 리스트 항목이 내부 긴 콘텐츠로 인해 부모를 밀어내지 않도록 허용 */
.new-posts-list .list-group-item {
    overflow: hidden; /* 자식이 넘칠 경우 말줄임이나 잘림이 정상 동작하도록 */
}

/* 제목과 태그를 감싸는 왼쪽 컨테이너가 축소 가능하도록 설정 */
.new-posts-list .list-group-item > div:first-child {
    min-width: 0;
    display: flex;
    align-items: center;
}

/* 리스트 항목 (li): 공지사항 스타일 적용 */
.new-posts-list .list-group-item {
    background-color: #fff; /* 흰색 배경 유지 */
    color: var(--text-color);
    border: 1px solid var(--border-gray);
    margin-bottom: 0.5rem;
    border-radius: 0.6rem;
    transition: all 0.3s ease;
    padding: 15px 20px;
    cursor: pointer;
}

/* 항목 hover 효과: 공지사항과 동일 */
.new-posts-list .list-group-item:hover {
    background-color: #fcfcff;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.1);
}

/* 제목 링크 스타일 */
.new-posts-list .post-title {
    color: var(--text-dark);
    text-decoration: none;
    font-weight: 500;
    font-size: 1.05rem;
    display: block;
    /* flex 설정으로 제목이 남은 공간을 차지하되, flex-basis를 0으로 주어
       긴 텍스트가 부모 요소의 너비를 강제 확장하지 못하도록 함 */
    flex: 1 1 0;
    min-width: 0;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

/* 높은 우선순위로 강제 적용: 다른 라이브러리/글로벌 스타일이 덮어쓰는 경우 대비 */
.new-posts-list a.post-title {
    display: block !important;
    flex: 1 1 0 !important;
    min-width: 0 !important;
    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
}

.new-posts-list .post-title:hover {
    color: var(--main-color);
}

/* 게시판 태그 스타일 (메인 컬러로 통일) */
.new-posts-list .board-tag {
    background-color: #A094F2; /* 메인 컬러로 통일 */
    color: white;
    font-weight: bold;
    padding: 3px 10px;
    border-radius: 5px;
    font-size: 0.75rem;
    margin-right: 10px;
    flex-shrink: 0;
    min-width: 45px;
    text-align: center;
}

/* 날짜 스타일 */
.new-posts-list .post-date {
    font-size: 0.85rem;
    color: var(--text-light);
    margin-left: 15px;
    flex-shrink: 0;
    white-space: nowrap;
}

/* 데이터 없을 때 */
.no-data {
    text-align: center;
    padding: 2rem;
    color: var(--text-light);
}

/* 각 컬럼의 제목 */
.column-title {
    font-size: 1.2rem;
    font-weight: 600;
    color: #483d8b;
    margin-bottom: 1rem;
}
</style>

<script>
$(document).ready(function() {
    // 날짜를 상대 시간으로 변환하여 표시
    $('.new-posts-list .post-date').each(function() {
        var dateStr = $(this).data('timestamp');
        if (dateStr) {
            var timeAgo = calculateTimeAgo(new Date(dateStr));
            $(this).text(timeAgo);
        }
    });
    
    // 리스트 항목 클릭 이벤트
    $('.new-posts-list .list-group-item').on('click', function(e) {
        var href = $(this).data('href');
        var isLink = $(e.target).closest('a').length > 0;
        
        if (href && !isLink) {
            window.location.href = href;
        }
    });
});

// 시간 경과 계산 함수 (분, 시간, 일, 달 단위)
function calculateTimeAgo(date) {
    const now = new Date();
    const diffMs = now - date;
    const diffMins = Math.floor(diffMs / 60000);
    const diffHours = Math.floor(diffMs / 3600000);
    const diffDays = Math.floor(diffMs / 86400000);
    const diffMonths = Math.floor(diffDays / 30);
    
    if (diffMins < 1) {
        return '방금 전';
    } else if (diffMins < 60) {
        return diffMins + '분 전';
    } else if (diffHours < 24) {
        return diffHours + '시간 전';
    } else if (diffDays < 30) {
        return diffDays + '일 전';
    } else if (diffMonths < 12) {
        return diffMonths + '달 전';
    } else {
        // 1년 이상 지난 경우 날짜 형식으로 표시
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        return year + '-' + month + '-' + day;
    }
}
</script>

<!-- 최신글 섹션 (2열 그리드) -->
<div class="new-posts-wrapper">
    <h2 class="section-title"><i class="fa-solid fa-star me-2"></i>최신글</h2>

    <div class="new-posts-grid">
        <!-- 왼쪽 컬럼 (1-5) -->
        <div>
            <ul class="list-group new-posts-list">
                <c:choose>
                    <c:when test="${empty recentPostList}">
                        <li class="list-group-item">
                            <div class="no-data">
                                등록된 최신글이 없습니다.
                            </div>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="post" items="${recentPostList}" varStatus="status" begin="0" end="4">
                            <!-- 자유게시판 -->
                            <c:if test="${post.boardType == 'FREE'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/free/detail/${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag free">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/free/detail/${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 스터디게시판 -->
                            <c:if test="${post.boardType == 'STUDY'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag study">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 지식게시판 -->
                            <c:if test="${post.boardType == 'KNOWLEDGE'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag knowledge">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 정보게시판 -->
                            <c:if test="${post.boardType == 'INFO'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag info">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>

        <!-- 오른쪽 컬럼 (6-10) -->
        <div>
            <ul class="list-group new-posts-list">
                <c:choose>
                    <c:when test="${empty recentPostList}">
                        <li class="list-group-item">
                            <div class="no-data">
                                등록된 최신글이 없습니다.
                            </div>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="post" items="${recentPostList}" varStatus="status" begin="5" end="9">
                            <!-- 자유게시판 -->
                            <c:if test="${post.boardType == 'FREE'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/free/detail/${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag free">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/free/detail/${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 스터디게시판 -->
                            <c:if test="${post.boardType == 'STUDY'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag study">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 지식게시판 -->
                            <c:if test="${post.boardType == 'KNOWLEDGE'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag knowledge">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                            
                            <!-- 정보게시판 -->
                            <c:if test="${post.boardType == 'INFO'}">
                                <li class="list-group-item d-flex justify-content-between align-items-center"
                                data-href="${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}"> 
                                    <div class="d-flex align-items-center flex-grow-1">
                                        <span class="board-tag info">${post.boardLabel}</span>
                                        <a href="${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}" 
                                           class="text-reset post-title">
                                            ${post.postTitle}
                                        </a>
                                    </div>
                                    <span class="post-date" data-timestamp="${post.postCreateDateStr}">${post.postCreateDate}</span>
                                </li>
                            </c:if>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</div>