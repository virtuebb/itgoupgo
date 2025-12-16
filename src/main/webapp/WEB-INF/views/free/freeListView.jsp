<%@ page language="java" contentType="text/html; charset=UTF-8"
  pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 자유게시판</title>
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
.board-table tbody td:nth-child(2) { 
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
    .board-table tbody td:nth-child(2) { 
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
                    자유게시판
                </div>
                <div class="header-subtitle">
                    자유롭게 소통하고 정보를 공유하세요.
                </div>
                <div class="header-line"></div>
            </div>

            <div class="d-flex justify-content-center mb-4">
                
                <div class="d-flex align-items-center flex-wrap" style="width: 100%; max-width: 1000px; gap: 1rem;">
                    
                    <div style="flex-grow: 1;"> 
                        <form action="search" method="get" id="searchForm" class="search-area d-flex" 
                              style="gap: 0.5rem; justify-content: center;"> 
                            
                            <select name="condition" class="form-select flex-shrink-0" style="width: 100px;">
                                <option value="title" <c:if test="${condition eq 'title'}">selected</c:if>>제목</option>
                                <option value="content" <c:if test="${condition eq 'content'}">selected</c:if>>내용</option>
                                <option value="writer" <c:if test="${condition eq 'writer'}">selected</c:if>>작성자</option>
                            </select>
                            
                            <div class="search-container flex-grow-1" style="max-width: 350px;">
                                <input type="text" name="keyword" placeholder="검색어를 입력하세요." 
                                       value="${keyword}">
                                       
                                <button type="submit">
                                    🔍
                                </button>
                            </div>
                            
                            <input type="hidden" name="cpage" value="1">
                        </form>
                    </div>
    
                    <div class="flex-shrink-0"> 
                        <c:if test="${ not empty loginUser }">
                            <a href="enrollForm" class="btn btn-primary-custom" style="white-space: nowrap;">
                                글쓰기 ➕
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>
            
            <c:if test="${ not empty condition || not empty keyword}">
                <div class="text-center mt-1 mb-4 text-muted">
                    <c:if test="${ not empty condition }">
                        '${ condition eq 'title' ? '제목' : (condition eq 'content' ? '내용' : '작성자') }'에서
                        <span class="font-semibold">'${ keyword }'</span>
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
                            <th style="width: auto;">제목</th> 
                            <th style="width: 15%;">작성자</th>
                            <th style="width: 15%;">작성일</th>
                            <th style="width: 10%;">조회수</th>
                            <th style="width: 10%;">좋아요</th>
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
                                    <tr onclick="location.href='detail/${b.freeNo}?cpage=${ requestScope.pi.currentPage }'">
                                        <td>${ b.freeNo }</td>
                                        <td class="text-start">
                                            ${ b.freeTitle }
                                            <c:if test="${ b.replyCount > 0 }">
                                                <span class="comment-count small ms-1">(${ b.replyCount })</span>
                                            </c:if>
                                        </td>
                                        <td>${ b.writerId }</td>
                                        <td>
                                            <fmt:formatDate value="${ b.freeCreateDate }" pattern="yyyy-MM-dd" />
                                        </td>
                                        <td>${ b.freeView }</td>
                                        <td><span class="like-count" data-freeno="${b.freeNo}">${ b.likeCount }</span></td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <%-- 🌟 [수정] 페이징바에 필요한 변수 설정 (범용성 확보) --%>
            <c:set var="listUrl" value="list"/>  
            <c:set var="searchUrl" value="search"/> 
            
            <c:set var="pi" value="${ pi }"/>
            
            <%-- 🌟 isFreeSearch를 pagingbar의 condition으로 전달 (검색 여부 판단) --%>
			<c:set var="condition" value="${ isFreeSearch }" scope="request"/>
			
            <%-- 🌟 freeSearchParams를 pagingbar의 queryParams로 전달 --%>
            <c:set var="queryParams" value="${ freeSearchParams }" scope="request"/>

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
            // condition은 그대로 유지되어 검색 필터링이 적용됩니다.
            return true;
        }
     
    </script>
</body>
</html>