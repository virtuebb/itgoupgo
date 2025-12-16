<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 정보나눔</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
/* 게시판 공통 스타일: 로그인/회원가입 폼의 변수 사용 */
:root {
    --color-primary: #A094F2; /* 연보라 - 메인 액션 */
    --color-secondary: #BFA07A; /* 브라운 골드 - 보조 액션/경계 */
    --board-bg: #FFFFFF; /* 컨테이너 배경 */
    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* 컨테이너 그림자 */
    --link-color: #333;
    --link-hover-color: var(--color-primary);
    --table-head-bg-new: #f8f8ff; /* 🌟 수정: 새로운 헤더 배경색 */
}

/* 유틸리티 클래스 (로그인/회원가입에서 정의된 간격/텍스트 스타일 재사용) */
.mt-4 { margin-top: 1rem; }
.mb-4 { margin-bottom: 1rem; }
.text-sm { font-size: 0.875rem; line-height: 1.25rem; }
.font-semibold { font-weight: 600; }

body {
    background-color: #F2F2F2; /* --color-bg와 동일하게 유지 */
}

.board-container {
    padding-top: 50px;
    padding-bottom: 50px;
}

/* 1. 게시판 카드 컨테이너 스타일 */
.board-box {
    background-color: var(--board-bg);
    border-radius: 0.75rem; /* 로그인 폼의 auth-card와 동일한 둥근 모서리 */
    box-shadow: var(--board-shadow);
    padding: 2rem; /* 로그인 폼의 auth-card와 유사한 패딩 */
}

/* 2. 게시판 테이블 스타일 */
.board-table {
    /* 부트스트랩 기본 스타일 reset */
    --bs-table-bg: none; 
    --bs-table-color: none;
    text-align: center
}

.board-table thead th {
    background-color: var(--table-head-bg-new);
    color: var(--color-text);
    /* border-bottom: 2px solid var(--color-primary);*/ /* 강조 테두리 */
    font-weight: 600; /* font-semibold */
    font-size: 1rem;
    padding: 0.75rem 1rem;
    text-align : center;
}

.board-table tbody tr {
    /* 홀수/짝수 줄 배경색 제거 */
}

.board-table tbody tr:hover {
    background-color: #fcfcfd; /* 호버 시 아주 미세한 배경색 변화 */
    cursor: pointer;
}

.board-table tbody td {
    border-bottom: 1px solid #eee; /* 아주 얇은 구분선 */
    vertical-align: middle;
    padding: 1rem;
    font-size: 0.95rem;
    text-align: center;
}

/* 3. 제목 링크 스타일 */
.board-title a {
    color: var(--link-color);
    text-decoration: none;
    transition: color 0.2s ease;
}

.board-title a:hover {
    color: var(--link-hover-color); /* 연보라색으로 변경 */
    text-decoration: underline;
}

/* 🌟 제목 셀은 왼쪽 정렬 유지 */
.board-table tbody td:nth-child(3) { 
    text-align: left;
}

/* 4. '글쓰기' 버튼 스타일 (메인 액션) */
.btn-primary-custom {
    /* 배경색과 텍스트 색상을 !important로 강제 */
    background-color: var(--color-primary) !important; 
    color: #FFFFFF !important;
    
    /* Bootstrap의 기본 border를 재정의하고 !important로 강제 
      (이게 있어서 잘 적용 됐다.)*/
    border-color: var(--color-primary) !important; 
    border-width: 1px !important; 
    
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0 !important; /* 호버 색상도 강제 */
    border-color: #8F84E0 !important; /* 호버 시 테두리 색상도 강제 */
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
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
    
    /* 🌟 수정: 모바일에서 flex-wrap으로 인해 검색창과 버튼이 세로로 나열될 때의 기본 설정 */
    .search-area .form-select, .search-area input {
        /* flex-basis: 100% !important; 이 줄은 제거 */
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
    
    /* 🌟 수정: 검색 관련 요소를 담는 두 개의 상위 div (검색 폼과 글쓰기 버튼)가 가로 전체를 차지하도록 */
    .board-container .d-flex.align-items-center > div {
        flex-basis: 100% !important;
        max-width: none !important;
        /* text-align: left !important; 이전에 주석 처리했던 코드 복원 (정렬 문제 해결) */
        text-align: center !important;
    }
    
    /* 🌟 추가: 글쓰기 버튼이 'margin-left: auto'에 의해 왼쪽으로 가는 것을 방지 */
    .board-container .d-flex.align-items-center > div.flex-shrink-0 {
        margin-left: 0 !important;
    }
    
    /* 🌟 추가: 검색 폼 내부의 justify-content: flex-start를 덮어씁니다. */
    .search-area {
        justify-content: center; 
    }
    
    /* 🌟 추가: search-area form 내부의 select 박스와 검색 컨테이너가 가로 전체를 차지하도록 설정 */
    .search-area form > select,
    .search-area form > .search-container {
        width: 100% !important;
        max-width: none !important;
    }
    
    /* 🌟 모바일에서 테이블의 중앙 정렬을 명확히 함 */
    .board-table tbody td:nth-child(3) { 
        text-align: left;
    }
}

/* 게시판 헤더 컨테이너 스타일 */
.board-header {
    margin-bottom: 25px; /* 헤더 영역 하단 여백 조정 */
    padding-top: 15px; 
    text-align: left; /* 혹시 모를 중앙 정렬 클래스 오버라이드 */
}

/* 1. 제목 스타일: 왼쪽에 세로선 (infoListView의 메인 색상 사용) */
.header-title {
    font-size: 2rem; /* knowledgeListView.jsp: 2rem */
    font-weight: 700; /* knowledgeListView.jsp: 700  */
    color: #1a1a1a;
    margin-bottom: 5px;
    /* 🌟 제목 왼쪽에 세로선 추가 🌟 */
    border-left: 5px solid var(--color-primary); /* knowledgeListView.jsp: #8A6FEA  */
    padding-left: 15px; /* knowledgeListView.jsp: 15px  */
}

/* 2. 부제 스타일 */
.header-subtitle {
    font-size: 0.9rem; /* knowledgeListView.jsp: 0.9rem */
    color: #777;
    margin-bottom: 25px; /* knowledgeListView.jsp: 25px */
    padding-left: 20px; /* knowledgeListView.jsp: 20px */
}

/* 3. 긴 구분 가로선 (게시판 테이블 위 구분선) */
.header-line {
    /* 🌟 긴 구분 가로선 추가 🌟 */
    border-top: 1px solid #eee; /* knowledgeListView.jsp: 1px solid #eee  */
    margin-bottom: 25px; /* knowledgeListView.jsp: 25px  */
}

/* ------------------------------------------------ */
/* 🌟 2. knowledgeListView.jsp 검색창 스타일 */
/* ------------------------------------------------ */

/* 검색창과 버튼을 그룹화하는 컨테이너 */
.search-container {
    display: flex;
    border-radius: 0.5rem; 
    border: 1px solid #ccc;
    overflow: hidden;
}

/* 검색 입력창 스타일 (테두리 제거 및 컨테이너에 맞춤) */
.search-container input[type="text"] {
    flex: 1;
    border: none; 
    padding: 0.5rem 0.75rem; 
    height: 40px; 
    background-color: transparent; 
    border-radius: 0;
}

/* 검색 입력창 포커스 시 스타일 제거 */
.search-container input[type="text"]:focus {
    border-color: transparent; 
    box-shadow: none;
}

/* 검색 버튼 스타일 (메인 색상 사용) */
.search-container button[type="submit"] {
    background-color: var(--color-primary); 
    border: none;
    color: white;
    /* 🌟 수정: 좌우 패딩을 0.5rem로 줄여 좁은 화면에서도 아이콘이 보이도록 수정 */
    padding: 0 0.5rem; /* 기존: 0 1rem */ 
    cursor: pointer;
    font-size: 1.1rem; 
    transition: background-color 0.3s ease;
    flex-shrink: 0;
    /* 🌟 추가: 아이콘이 잘리지 않도록 최소 너비 지정 */
    min-width: 40px; 
}

.search-container button[type="submit"]:hover {
    background-color: #8F84E0; 
}
</style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        <div class="board-box">

            <div class="board-header">
                <div class="header-title">
                    정보나눔 게시판
                </div>
                <div class="header-subtitle">
                    개발 관련 유용한 정보들을 얻어가세요.
                </div>
                <div class="header-line"></div>
            </div>

            <div class="d-flex justify-content-center mb-4">
                
                <div class="d-flex align-items-center flex-wrap" style="width: 100%; max-width: 1000px; gap: 1rem;">
                    
                    <div style="flex-grow: 1;"> 
                        <form action="list" method="get" id="searchForm" class="search-area d-flex" onsubmit="return validateSearch();" 
                              style="gap: 0.5rem; justify-content: center;"> 
                            
                            <select name="infoCategory" class="form-select flex-grow-1" style="max-width: 180px;">
                                <option value="">카테고리</option>
                                <option value="BOOTCAMP" <c:if test="${ infoSearchParams.infoCategory eq 'BOOTCAMP' }">selected</c:if>>🎓 개발자 교육/부트캠프</option>
                                <option value="TECH_TREND" <c:if test="${ infoSearchParams.infoCategory eq 'TECH_TREND' }">selected</c:if>>🚀 핵심 기술 트렌드</option>
                                <option value="KNOWHOW" <c:if test="${ infoSearchParams.infoCategory eq 'KNOWHOW' }">selected</c:if>>🛠️ 실무 개발 노하우</option>
                                <option value="RESOURCES" <c:if test="${ infoSearchParams.infoCategory eq 'RESOURCES' }">selected</c:if>>📚 추천 자료 & 학습</option>
                                <option value="EVENT" <c:if test="${ infoSearchParams.infoCategory eq 'EVENT' }">selected</c:if>>📢 개발자 행사 & 모임</option>
                                <option value="CAREER" <c:if test="${ infoSearchParams.infoCategory eq 'CAREER' }">selected</c:if>>💼 채용/커리어 인사이트</option>
                            </select>
                            
                            <select name="searchType" class="form-select flex-shrink-0" style="width: 100px;">
                                <option value="title" <c:if test="${ infoSearchParams.searchType eq 'title' }">selected</c:if>>제목</option>
                                <option value="content" <c:if test="${ infoSearchParams.searchType eq 'content' }">selected</c:if>>내용</option>
                                <option value="writer" <c:if test="${ infoSearchParams.searchType eq 'writer' }">selected</c:if>>작성자</option>
                            </select>
                            
                            <div class="search-container flex-grow-1" style="max-width: 350px;">
                                <input type="text" name="keyword" placeholder="검색어를 입력하세요." 
                                       value="${ infoSearchParams.keyword }">
                                       
                                <button type="submit">
                                    🔍
                                </button>
                            </div>
                            
                            <input type="hidden" name="cpage" value="1">
                        </form>
                    </div>
    
                    <div class="flex-shrink-0"> 
                        <c:if test="${ not empty loginUser and loginUser.memberId eq 'admin'}">
                            <a href="enrollForm" class="btn btn-primary-custom" style="white-space: nowrap;">
                                글쓰기 ➕
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>
            
            <c:if test="${ not empty infoSearchParams.searchType || not empty infoSearchParams.infoCategory}">
                <div class="text-center mt-1 mb-4 text-muted">
                    <c:if test="${ not empty infoSearchParams.infoCategory }">
                        <span class="font-semibold">${ infoSearchParams.infoCategory eq 'BOOTCAMP' ? '🎓 개발자 교육/부트캠프' : 
                          (infoSearchParams.infoCategory eq 'TECH_TREND' ? '🚀 핵심 기술 트렌드' :
                          (infoSearchParams.infoCategory eq 'KNOWHOW' ? '🛠️ 실무 개발 노하우' : 
                          (infoSearchParams.infoCategory eq 'RESOURCES' ? '📚 추천 자료 학습' : 
                          (infoSearchParams.infoCategory eq 'EVENT' ? '📢 개발자 행사 & 모임' : 
                          (infoSearchParams.infoCategory eq 'CAREER' ? '💼 채용/커리어 인사이트' : ''))))) }</span>
                    </c:if>
                    <c:if test="${ not empty infoSearchParams.searchType }">
                         <c:if test="${ not empty infoSearchParams.infoCategory }">내</c:if>
                         '${ infoSearchParams.searchType eq 'title' ? '제목' : (infoSearchParams.searchType eq 'content' ? '내용' : '작성자') }'에서
                        <span class="font-semibold">'${ infoSearchParams.keyword }'</span>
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
                            <th style="width: auto;">제목</th> <th style="width: 15%;">작성자</th>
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
                                <c:forEach var="bbs" items="${ requestScope.list }">
                                    <tr onclick="location.href='detail?infoNo=${ bbs.infoNo }&cpage=${ requestScope.pi.currentPage }'">
                                        <td>${ bbs.infoNo }</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${ bbs.infoCategory eq 'BOOTCAMP' }">🎓 개발자 교육/부트캠프</c:when>
                                                <c:when test="${ bbs.infoCategory eq 'TECH_TREND' }">🚀 핵심 기술 트렌드</c:when>
                                                <c:when test="${ bbs.infoCategory eq 'KNOWHOW' }">🛠️ 실무 개발 노하우</c:when>
                                                <c:when test="${ bbs.infoCategory eq 'RESOURCES' }">📚 추천 자료 & 학습</c:when>
                                                <c:when test="${ bbs.infoCategory eq 'EVENT' }">📢 개발자 행사 & 모임</c:when>
                                                <c:when test="${ bbs.infoCategory eq 'CAREER' }">💼 채용/커리어 인사이트</c:when>
                                                <c:otherwise>${ bbs.infoCategory }</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-start">
                                            ${ bbs.infoTitle }
                                            <c:if test="${ bbs.replyCount > 0 }">
                                                <span class="comment-count small ms-1">(${ bbs.replyCount })</span>
                                            </c:if>
                                        </td>
                                        <td>${ bbs.writerNickName }</td>
                                        <td>
                                            <fmt:parseDate value="${ bbs.infoCreateDate }" pattern="yyyy-MM-dd HH:mm:ss" var="parsedDate" />
                                            <fmt:formatDate value="${ parsedDate }" pattern="yyyy-MM-dd" />
                                        </td>
                                        <td>${ bbs.infoView }</td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <%-- 🌟 [수정] 페이징바에 필요한 변수 설정 (범용성 확보) --%>
            <c:set var="listUrl" value="list"/>  
            <c:set var="searchUrl" value="list"/> 
            
            <c:set var="pi" value="${ pi }"/>
            
            <%-- 🌟 isInfoSearch를 pagingbar의 condition으로 전달 (검색 여부 판단) --%>
			<c:set var="condition" value="${ isInfoSearch }" scope="request"/>
			
            <%-- 🌟 infoSearchParams를 pagingbar의 queryParams로 전달 --%>
            <c:set var="queryParams" value="${ infoSearchParams }" scope="request"/>

            <jsp:include page="../common/pagingbar.jsp"/>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp"/>
    
    <script>
        // 검색 유효성 검사 함수 (기존 로직 유지)
        function validateSearch() {
            const keyword = document.querySelector('input[name="keyword"]').value.trim();
         	// 키워드가 비어있는 경우에도 폼 제출을 허용하도록 'return false'를 제거하고 'return true'로 변경합니다.
            // 키워드가 없는 경우 Controller에서 검색 조건을 무시하고,
            // infoCategory는 그대로 유지되어 카테고리 필터링이 적용됩니다.
            return true;
        }
     
    </script>
</body>
</html>