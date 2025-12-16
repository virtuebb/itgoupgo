<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>IT GO UP GO - 지식인 게시판</title>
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

/* 검색창 스타일 */
.search-container {
    display: flex;
    border-radius: 0.5rem; 
    border: 1px solid #ccc;
    overflow: hidden;
}

.search-container input[type="text"] {
    flex: 1;
    border: none; 
    padding: 0.5rem 0.75rem; 
    height: 40px; 
    background-color: transparent; 
    border-radius: 0;
}

.search-container input[type="text"]:focus {
    border-color: transparent; 
    box-shadow: none;
    outline: none;
}

.search-container button[type="submit"] {
    background-color: var(--color-primary); 
    border: none;
    color: white;
    padding: 0 0.5rem;
    cursor: pointer;
    font-size: 1.1rem; 
    transition: background-color 0.3s ease;
    flex-shrink: 0;
    min-width: 40px;
}

.search-container button[type="submit"]:hover {
    background-color: #8F84E0; 
}

/* 카테고리 버튼 스타일 */
.category-list {
    display: flex;
    gap: 10px;
    margin-bottom: 20px;
}

.category-list a {
    display: inline-block;
    cursor: pointer;
    border: 1px solid #ddd;
    padding: 8px 16px;
    font-weight: 500;
    font-size: 0.95rem;
    border-radius: 20px;
    background-color: #f7f7f7;
    color: #444;
    transition: all 0.2s ease;
    text-decoration: none;
}

.category-list a:hover {
    background-color: #ddd;
}

.category-list a.active {
    background-color: var(--color-primary);
    color: #fff;
    border-color: #8A6FEA;
    font-weight: 700;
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
    
    .search-area .form-select, .search-area input {
        max-width: none !important;
    }
    
    .search-area {
        flex-direction: column;
        gap: 0.5rem;
        justify-content: center;
    }

    .search-area form {
        width: 100%;
        max-width: none;
    }
    
    .board-container .d-flex.align-items-center > div {
        flex-basis: 100% !important;
        max-width: none !important;
        text-align: center !important;
    }
    
    .board-container .d-flex.align-items-center > div.flex-shrink-0 {
        margin-left: 0 !important;
    }

    .search-area {
        justify-content: center;
    }
    
    .search-area form > select,
    .search-area form > .search-container {
        width: 100% !important;
        max-width: none !important;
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
                    지식인 게시판
                </div>
                <div class="header-subtitle">
                    지식과 경험을 공유하는 공간입니다.
                </div>
                <div class="header-line"></div>
            </div>

            <%-- 카테고리 버튼 --%>
            <div class="category-list">
                <a href="${pageContext.request.contextPath}/knowledge/list?cpage=1&category="
                   class="${empty param.category ? 'active' : ''}">전체</a>
                <a href="${pageContext.request.contextPath}/knowledge/list?cpage=1&category=Java"
                   class="${param.category eq 'Java' ? 'active' : ''}">Java</a>
                <a href="${pageContext.request.contextPath}/knowledge/list?cpage=1&category=Javascript"
                   class="${param.category eq 'Javascript' ? 'active' : ''}">Javascript</a>
                <a href="${pageContext.request.contextPath}/knowledge/list?cpage=1&category=Database"
                   class="${param.category eq 'Database' ? 'active' : ''}">Database</a>
                <a href="${pageContext.request.contextPath}/knowledge/list?cpage=1&category=Network"
                   class="${param.category eq 'Network' ? 'active' : ''}">Network</a>
            </div>

            <%-- 검색/글쓰기 UI --%>
            <div class="d-flex justify-content-center mb-4">
                <div class="d-flex align-items-center flex-wrap" style="width: 100%; max-width: 1000px; gap: 1rem;">
                    
                    <div style="flex-grow: 1;"> 
                        <form action="list" method="get" id="searchForm" class="search-area d-flex" 
                            style="gap: 0.5rem; justify-content: center;"> 
                            
                            <%-- 검색 타입 --%>
                            <select name="searchType" class="form-select flex-shrink-0" style="width: 100px;">
                                <option value="title" <c:if test="${ param.searchType eq 'title' }">selected</c:if>>제목</option>
                                <option value="content" <c:if test="${ param.searchType eq 'content' }">selected</c:if>>내용</option>
                                <option value="writer" <c:if test="${ param.searchType eq 'writer' }">selected</c:if>>작성자</option>
                            </select>
                            
                            <div class="search-container flex-grow-1" style="max-width: 350px;">
							    <input type="text" name="keyword" placeholder="검색어를 입력하세요." 
							           value="<c:out value='${param.keyword}' />">
							    <button type="submit">🔍</button>
							</div>
                            
                            <input type="hidden" name="category" value="${ param.category }">
                            <input type="hidden" name="cpage" value="1">
                        </form>
                    </div>

                    <%-- 글쓰기 버튼 --%>
                    <div class="flex-shrink-0"> 
                        <c:if test="${ not empty sessionScope.loginUser }">
                            <a href="enrollForm" class="btn btn-primary-custom" style="white-space: nowrap;">
                                글쓰기 ➕
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>

            <%-- 검색 결과 표시 영역 --%>
            <c:if test="${ not empty param.searchType || not empty param.category }">
			    <div class="text-center mt-1 mb-4 text-muted">
			        <c:if test="${ not empty param.category }">
			            <span class="font-semibold">'<c:out value="${param.category}" />'</span> 카테고리
			        </c:if>
			        <c:if test="${ not empty param.searchType }">
			            <c:if test="${ not empty param.category }">내</c:if>
			            '${ param.searchType eq 'title' ? '제목' : (param.searchType eq 'content' ? '내용' : '작성자') }'에서
			            <span class="font-semibold">'<c:out value="${param.keyword}" />'</span>
			        </c:if>
			        검색 결과 (${ requestScope.pi.listCount }건)
			        <a href="list" class="btn btn-sm btn-outline-secondary ms-2">검색 초기화</a>
			    </div>
			</c:if>

            <div class="table-responsive">
                <table class="table board-table">
                    <thead>
                        <tr>
                            <th style="width: 10%;">번호</th>
                            <th style="width: 15%;">카테고리</th>
                            <th style="width: auto;">제목</th> 
                            <th style="width: 15%;">작성자</th>
                            <th style="width: 15%;">작성일</th>
                            <th style="width: 10%;">조회수</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${ empty requestScope.list }">
                                <tr>
                                    <td colspan="6" class="text-center">조회된 게시글이 없습니다.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="b" items="${ requestScope.list }">
                                    <tr onclick="location.href='detail?kno=${ b.knowledgeNo }&cpage=${ requestScope.pi.currentPage }'">
                                        <td>${ b.knowledgeNo }</td>
                                        <td>${ b.knowledgeCategory != null ? b.knowledgeCategory : '' }</td>
                                        <td class="text-start">
                                            ${ b.knowledgeTitle }
                                            <c:if test="${ b.replyCount > 0 }">
                                                <span class="comment-count small ms-1">(${ b.replyCount })</span>
                                            </c:if>
                                        </td>
                                        <td>${ b.memberNick }</td>
                                        <td>
                                            <fmt:formatDate value="${ b.knowledgeCreateDate }" pattern="yyyy-MM-dd" />
                                        </td>
                                        <td>${ b.knowledgeView }</td>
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
            
            <c:set var="condition" value="${ isKnowledgeSearch }" scope="request"/>
            
            <c:set var="queryParams" value="${ knowledgeSearchParams }" scope="request"/>

            <jsp:include page="../common/pagingbar.jsp"/>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp"/>
</body>
</html>