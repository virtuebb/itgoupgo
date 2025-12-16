<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>    
<%-- 
   공통 페이징 바 템플릿 (pagingbar.jsp) - 범용성 확보 완료
    이 JSP를 include 할 때는 다음 속성들이 request scope에 있어야 합니다:
    1. pi (PageInfo 객체): 페이징 정보
    2. listUrl (String): 목록 조회 기본 URL
    3. searchUrl (String): 검색 조회 기본 URL 
    4. condition (String): 검색 중 여부 ('Y' 또는 빈 문자열)
    🌟 [수정] queryParams (String): cpage를 제외한 모든 검색/필터링 조건이 담긴 쿼리 문자열 (예: &cat=1&key=...)
    아마 각자 기본 조회 jsp 파일에 변수 설정하고 페이징바 include하면 될겁니다.
--%>

<style>
	/* ---------------------------------------------------------------------- */
	/* 공통 페이징 바 스타일 */
	/* ---------------------------------------------------------------------- */
	.paging-area {
	    display: flex;
	    justify-content: center;
	    margin: 30px 0;
	}
	
	.pagination {
	    list-style: none;
	    display: flex;
	    gap: 5px; /* 버튼 간격: 5px */
	    padding: 0;
	}
	
	.page-item {
	    border-radius: 6px; /* 버튼 모서리 둥글게 */
	    box-shadow: 1px 2px 5px rgba(0,0,0,0.15);
	    background-color: #fff;
	    transition: all 0.2s ease-in-out;
	}
	
	.page-item a.page-link {
	    display: block;
	    padding: 8px 14px;
	    text-decoration: none;
	    color: #666;
	    font-weight: 500;
	    
	    /* ---------------------------------------------------------------------- */
	    /* [추가/수정] 버튼 크기 고정을 위한 스타일 */
	    min-width: 45px; /* 모든 버튼이 최소 이 너비를 가지도록 설정 */
	    text-align: center; /* 버튼 내부 텍스트 중앙 정렬 */
	    /* ---------------------------------------------------------------------- */
	    
	    /* 1. 파란색 포커스 테두리 (outline) 제거 */
	    outline: none !important;
	    /* 2. 링크 자체의 테두리도 제거 (page-item에서 이미 처리) */
	    border: none !important; 
	    /* 3. background-color를 투명하게 설정하여 page-item의 배경을 사용 */
	    background-color: transparent;
	    border-radius: 6px; /* a 태그에도 둥근 모서리 적용 */
	}
	
	/* 포커스/호버 시 파란색 테두리 방지 */
	.page-item a.page-link:focus, 
	.page-item a.page-link:hover {
	    box-shadow: none !important;
	    border: none !important;
	}
	
	/* 비활성화 버튼 스타일 */
	.page-item.disabled {
	    cursor: not-allowed;
	    background-color: #f8f9fa;
	    box-shadow: none;
	}
	.page-item.disabled .page-link {
	    color: #ccc;
	    cursor: not-allowed;
	}
	
	/* 현재 페이지 활성화 스타일 */
	.page-item.active {
	    background-color: var(--color-primary, #A094F2); /* 메인 색상 사용 */
	    box-shadow: 0 0 10px rgba(160, 148, 242, 0.5);
	}
	
	.page-item.active a.page-link {
	    color: #fff;
	    pointer-events: none; /* 클릭 불가 */
	}
</style>

<%-- 🔥 basePath에서 contextPath 제거 (슬래시로 시작하지 않도록) --%>
<c:set var="basePath" value="${ empty condition ? listUrl : searchUrl }"/>
<c:if test="${ basePath.startsWith(pageContext.request.contextPath) }">
    <c:set var="basePath" value="${ basePath.substring(pageContext.request.contextPath.length()) }"/>
</c:if>

<div class="paging-area">
    <ul class="pagination">
        
        <%-- [<<] 맨 처음 페이지로 --%>
        <c:choose>
            <c:when test="${ pi.currentPage eq 1 || pi.maxPage eq 0 }">
                <li class="page-item disabled"><a class="page-link" href="#">&laquo;</a></li>
            </c:when>
            <c:otherwise>
                <li class="page-item">
                    <c:url var="firstPageLink" value="${ basePath }">
                        <c:param name="cpage" value="1"/>
                        <c:forEach var="entry" items="${ queryParams }">
                            <c:if test="${ entry.key != 'cpage' }"> 
                                <c:param name="${ entry.key }" value="${ entry.value }"/>
                            </c:if>
                        </c:forEach>
                    </c:url>
                    <a class="page-link" href="${ firstPageLink }">&laquo;</a>
                </li>
            </c:otherwise>
        </c:choose>
        
        <%-- [<] 이전 페이지로 --%>
        <c:choose>
            <c:when test="${ pi.currentPage eq 1 || pi.maxPage eq 0 }">
                <li class="page-item disabled"><a class="page-link" href="#">&lt;</a></li>
            </c:when>
            <c:otherwise>
                <li class="page-item">
                    <c:url var="prevPageLink" value="${ basePath }">
                        <c:param name="cpage" value="${ pi.currentPage - 1 }"/>
                        <c:forEach var="entry" items="${ queryParams }">
                            <c:if test="${ entry.key != 'cpage' }"> 
                                <c:param name="${ entry.key }" value="${ entry.value }"/>
                            </c:if>
                        </c:forEach>
                    </c:url>
                    <a class="page-link" href="${ prevPageLink }">&lt;</a>
                </li>
            </c:otherwise>
        </c:choose>
        
        <%-- 페이징 숫자 (1 2 3 4 5 ...) --%>
        <c:forEach var="p" begin="${ pi.startPage }" end="${ pi.endPage }">
            <c:choose>
                <c:when test="${ pi.currentPage eq p }">
                    <li class="page-item active"><a class="page-link" href="#">${ p }</a></li>
                </c:when>
                <c:otherwise>
                    <li class="page-item">
                        <c:url var="pageLink" value="${ basePath }">
                            <c:param name="cpage" value="${ p }"/>
                            <c:forEach var="entry" items="${ queryParams }">
                                <c:if test="${ entry.key != 'cpage' }"> 
                                    <c:param name="${ entry.key }" value="${ entry.value }"/>
                                </c:if>
                            </c:forEach>
                        </c:url>
                        <a class="page-link" href="${ pageLink }">${ p }</a>
                    </li>
                </c:otherwise>
            </c:choose>
        </c:forEach>
        
        <%-- [>] 다음 페이지로 --%>
        <c:choose>
            <c:when test="${ pi.currentPage eq pi.maxPage || pi.maxPage eq 0 }">
                <li class="page-item disabled"><a class="page-link" href="#">&gt;</a></li>
            </c:when>
            <c:otherwise>
                <li class="page-item">
                    <c:url var="nextPageLink" value="${ basePath }">
                        <c:param name="cpage" value="${ pi.currentPage + 1 }"/>
                        <c:forEach var="entry" items="${ queryParams }">
                            <c:if test="${ entry.key != 'cpage' }"> 
                                <c:param name="${ entry.key }" value="${ entry.value }"/>
                            </c:if>
                        </c:forEach>
                    </c:url>
                    <a class="page-link" href="${ nextPageLink }">&gt;</a>
                </li>
            </c:otherwise>
        </c:choose>
        
        <%-- [>>] 맨 끝 페이지로 --%>
        <c:choose>
            <c:when test="${ pi.currentPage eq pi.maxPage || pi.maxPage eq 0 }">
                <li class="page-item disabled"><a class="page-link" href="#">&raquo;</a></li>
            </c:when>
            <c:otherwise>
                <li class="page-item">
                    <c:url var="maxPageLink" value="${ basePath }">
                        <c:param name="cpage" value="${ pi.maxPage }"/>
                        <c:forEach var="entry" items="${ queryParams }">
                            <c:if test="${ entry.key != 'cpage' }"> 
                                <c:param name="${ entry.key }" value="${ entry.value }"/>
                            </c:if>
                        </c:forEach>
                    </c:url>
                    <a class="page-link" href="${ maxPageLink }">&raquo;</a>
                </li>
            </c:otherwise>
        </c:choose>
    </ul>
</div>