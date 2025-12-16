<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>IT GO UP GO - 공지사항</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
/* 게시판 공통 스타일 */
:root {
    --color-primary: #A094F2;
    --color-secondary: #BFA07A;
    --board-bg: #FFFFFF; 
    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    --table-head-bg-new: #f8f8ff;
    --link-color: #333;
    --link-hover-color: var(--color-primary);
}

.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-sm { font-size: 0.875rem; line-height: 1.25rem; }
.font-semibold { font-weight: 600; }

body {
    background-color: #F2F2F2;
}

.board-container {
    padding-top: 50px;
    padding-bottom: 50px;
}

/* 게시판 카드 컨테이너 스타일 */
.board-box {
    background-color: var(--board-bg);
    border-radius: 0.75rem; 
    box-shadow: var(--board-shadow);
    padding: 2rem;
}

/* 게시판 테이블 스타일 */
.board-table {
    --bs-table-bg: none;
    --bs-table-color: none;
    text-align: center;
}

.board-table thead th {
    background-color: var(--table-head-bg-new);
    color: var(--color-text);
    font-weight: 600;
    font-size: 1rem;
    padding: 0.75rem 1rem;
    text-align : center;
}

.board-table tbody tr:hover {
    background-color: #fcfcfd;
    cursor: pointer;
}

.board-table tbody td {
    border-bottom: 1px solid #eee;
    vertical-align: middle;
    padding: 1rem;
    font-size: 0.95rem;
    text-align: center;
}

/* 제목 링크 스타일 */
.board-title a {
    color: var(--link-color);
    text-decoration: none;
    transition: color 0.2s ease;
}

.board-title a:hover {
    color: var(--link-hover-color);
    text-decoration: underline;
}

/* 제목 셀은 왼쪽 정렬 유지 */
.board-table tbody td:nth-child(3) { 
    text-align: left;
}

/* '글쓰기' 버튼 스타일 */
.btn-primary-custom {
    background-color: var(--color-primary) !important;
    color: #FFFFFF !important;
    border-color: var(--color-primary) !important; 
    border-width: 1px !important;
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0 !important;
    border-color: #8F84E0 !important;
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
}

/* 게시판 헤더 스타일 */
.board-header {
    margin-bottom: 25px; 
    padding-top: 15px; 
    text-align: left; 
}

.header-title {
    font-size: 2rem; 
    font-weight: 700; 
    color: #1a1a1a;
    margin-bottom: 5px;
    border-left: 5px solid var(--color-primary); 
    padding-left: 15px; 
}

.header-subtitle {
    font-size: 0.9rem; 
    color: #777;
    margin-bottom: 25px;
    padding-left: 20px; 
}

.header-line {
    border-top: 1px solid #eee; 
    margin-bottom: 25px; 
}

/* 공지 배지 */
.notice-tag {
    font-size: 0.8rem;
    font-weight: 700;
    padding: 3px 9px;
    border-radius: 12px;
    color: white;
    background-color: var(--color-primary);
    margin-right: 8px;
    display: inline-block;
}

.notice-tag::before {
    content: "📢 ";
}

/* 상단바 수정 */
.top-bar {
    display: flex;
    justify-content: flex-end; /* space-between을 flex-end로 변경 */
    align-items: center;
    margin: 25px 0;
}

.notice-count {
    font-size: 0.95rem;
    color: #666;
}

/* 미디어 쿼리: 모바일 최적화 */
@media (max-width: 768px) {
    .board-area {
        padding: 20px 10px;
    }
    
    .board-table th, .board-table td {
        padding: 8px 5px;
        font-size: 0.85rem;
    }

    .board-table tbody td:nth-child(3) { 
        text-align: left;
    }
}
</style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp" />
    
    <div class="container board-container">
        <div class="board-box">
            <div class="board-header">
                <div class="header-title">
                    공지사항
                </div>
                <div class="header-subtitle">
                    중요한 소식과 업데이트를 확인하세요.
                </div>
                <div class="header-line"></div>
            </div>
            
            <div class="top-bar">
                
                <%-- 관리자만 글쓰기 버튼 표시 --%>
                <c:if test="${ isAdmin }">
                    <a href="write" class="btn btn-primary-custom">
                        <i class="fa-solid fa-pen-to-square me-1"></i> 글쓰기
                    </a>
                </c:if>
            </div>
            
            <div class="table-responsive">
                <table class="table board-table">
                    <thead>
                        <tr>
                            <th style="width: 10%;">번호</th>
                            <th style="width: 15%;">카테고리</th>
                            <th style="width: auto;">제목</th>
                            <th style="width: 20%;">작성일</th>
                            <th style="width: 12%;">조회수</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${ empty noticeList }">
                                <tr>
                                    <td colspan="5" style="padding: 80px 20px; color: #999; font-size: 18px;">
                                        등록된 공지사항이 없습니다.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="notice" items="${ noticeList }">
                                    <tr onclick="location.href='detail?noticeNo=${ notice.noticeNo }'">
                                        <td>${ notice.noticeNo }</td>
                                        <td>
                                            <span class="notice-tag">공지</span>
                                        </td>
                                        <td class="text-start">
                                            ${ notice.noticeTitle }
                                        </td>
                                        <td>${ notice.noticeCreateDate }</td>
                                        <td>${ notice.noticeView }</td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <%-- 페이징바 설정 변수 --%>
            <c:set var="listUrl" value="list"/>  
            <c:set var="searchUrl" value="list"/> 
            
            <c:set var="pi" value="${ pi }"/>
            
            <c:set var="condition" value="${ isNoticeSearch }" scope="request"/>
            
            <c:set var="queryParams" value="${ noticeSearchParams }" scope="request"/>
            
            <jsp:include page="../common/pagingbar.jsp"/>
       </div>
    </div>
       
    <jsp:include page="../common/footer.jsp" /> 
</body>
</html>