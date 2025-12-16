<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 스터디 모집</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">

<style>
/* 게시판 공통 스타일: infoListView의 변수 컨셉을 따름 */
:root {
    --color-primary: #A094F2; /* 연보라 - 메인 액션 */
    --color-secondary: #BFA07A; /* 브라운 골드 - 보조 액션/경계 */
    --board-bg: #FFFFFF; 
    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    /* 기존: --table-head-bg: #f2effc; (삭제) */
    --table-head-bg-new: #f8f8ff; /* infoListView에서 가져옴 */
    --link-color: #333;
    --link-hover-color: var(--color-primary);
}

/* 유틸리티 클래스 (infoListView에서 가져옴) */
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

/* 1. 게시판 카드 컨테이너 스타일 */
.board-box {
    background-color: var(--board-bg);
    border-radius: 0.75rem; 
    box-shadow: var(--board-shadow);
    padding: 2rem;
}

/* 2. 게시판 테이블 스타일 */
.board-table {
    /* 부트스트랩 기본 스타일 reset */
    --bs-table-bg: none;
    --bs-table-color: none;
    text-align: center; /* infoListView에서 가져옴 */
}

.board-table thead th {
    /* 기존: background-color: var(--table-head-bg); (삭제) */
    background-color: var(--table-head-bg-new); /* infoListView에서 가져옴 */
    color: var(--color-text);
    /* 기존: border-bottom: 2px solid var(--color-primary); (강조 테두리 제거) */
    font-weight: 600; /* font-semibold */
    font-size: 1rem;
    padding: 0.75rem 1rem;
    text-align : center; /* infoListView에서 가져옴 */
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
    text-align: center; /* infoListView에서 가져옴 */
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

/* 🌟 제목 셀은 왼쪽 정렬 유지 (infoListView에서 가져옴) */
.board-table tbody td:nth-child(3) { 
    text-align: left;
}


/* 4. '글쓰기' 버튼 스타일 (메인 액션) - infoListView에서 가져옴 */
.btn-primary-custom {
    /* 배경색과 텍스트 색상을 !important로 강제 */
    background-color: var(--color-primary) !important;
    color: #FFFFFF !important;
    
    /* Bootstrap의 기본 border를 재정의하고 !important로 강제 */
    border-color: var(--color-primary) !important; 
    border-width: 1px !important;
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0 !important; /* 호버 색상도 강제 */
    border-color: #8F84E0 !important;
    /* 호버 시 테두리 색상도 강제 */
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
}

/* 🌟 게시판 헤더 스타일 (infoListView에서 가져옴) */
.board-header {
    margin-bottom: 25px; 
    padding-top: 15px; 
    text-align: left; 
}

/* 1. 제목 스타일: 왼쪽에 세로선 */
.header-title {
    font-size: 2rem; 
    font-weight: 700; 
    color: #1a1a1a;
    margin-bottom: 5px;
    border-left: 5px solid var(--color-primary); 
    padding-left: 15px; 
}

/* 2. 부제 스타일 */
.header-subtitle {
    font-size: 0.9rem; 
    color: #777;
    margin-bottom: 25px;
    padding-left: 20px; 
}

/* 3. 긴 구분 가로선 */
.header-line {
    border-top: 1px solid #eee; 
    margin-bottom: 25px; 
}

/* ------------------------------------------------ */
/* 🌟 검색창 스타일 (infoListView에서 가져옴) */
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
    outline: none; /* studyListView.jsp의 기존 스타일에서 outline 제거 추가 */
}

/* 검색 버튼 스타일 (메인 색상 사용) */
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

/* 기존 studyListView.jsp의 search-area input 스타일 제거 */
/* 기존 studyListView.jsp의 .search-area .btn-search-custom 스타일 제거 */

/* ------------------------------------------------ */
/* 미디어 쿼리: 모바일 최적화 (infoListView에서 가져옴) */
/* ------------------------------------------------ */

@media (max-width: 768px) {
    .board-area {
        padding: 20px 10px;
    }
    
    .board-table th, .board-table td {
        padding: 8px 5px;
        font-size: 0.85rem;
    }
    
    /* 모바일에서 flex-wrap으로 인해 검색창과 버튼이 세로로 나열될 때의 기본 설정 */
    .search-area .form-select, .search-area input {
        max-width: none !important;
    }
    
    .search-area {
        flex-direction: column;
        gap: 0.5rem;
        justify-content: center; /* infoListView에서 가져옴 */
    }

    .search-area form {
        width: 100%;
        max-width: none;
    }
    
    /* 검색 관련 요소를 담는 두 개의 상위 div (검색 폼과 글쓰기 버튼)가 가로 전체를 차지하도록 */
    .board-container .d-flex.align-items-center > div {
        flex-basis: 100% !important;
        max-width: none !important;
        text-align: center !important;
    }
    
    /* 글쓰기 버튼이 'margin-left: auto'에 의해 왼쪽으로 가는 것을 방지 */
    .board-container .d-flex.align-items-center > div.flex-shrink-0 {
        margin-left: 0 !important;
    }

    /* 검색 폼 내부의 justify-content: flex-start를 덮어씁니다. */
    .search-area {
        justify-content: center;
    }
    
    /* search-area form 내부의 select 박스와 검색 컨테이너가 가로 전체를 차지하도록 설정 */
    .search-area form > select,
    .search-area form > .search-container {
        width: 100% !important;
        max-width: none !important;
    }

    /* 모바일에서 테이블의 중앙 정렬을 명확히 함 */
    .board-table tbody td:nth-child(3) { 
        text-align: left;
    }
}
</style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        <div class="board-box">
<div class="board-header">
                <div class="header-title">
                    스터디 모집 게시판
                </div>
                <div class="header-subtitle">
                    함께 공부하며 실력을 향상시킬 스터디를 모집하세요.
                </div>
                <div class="header-line"></div>
            </div>
<%-- infoListView와 동일한 검색/카테고리/글쓰기 UI 구조 --%>
            <div class="d-flex justify-content-center mb-4">
        
                <div class="d-flex align-items-center flex-wrap" style="width: 100%; max-width: 1000px; gap: 1rem;">
                    
                    <div style="flex-grow: 1;"> 
                      
                      <form action="list" method="get" id="searchForm" class="search-area d-flex" onsubmit="return validateSearch();"
                          style="gap: 0.5rem; justify-content: center;"> 
                            
                            <%-- 🌟 1. 카테고리 종류 (Select Box) --%>
                            <select 
                                name="studyCategory" class="form-select flex-grow-1" style="max-width: 180px;">
                                <option value="">카테고리</option>
                                <option value="Frontend" <c:if test="${ condition.studyCategory eq 'Frontend' }">selected</c:if>>💻 프론트엔드</option>
                      
                                <option value="Backend" <c:if test="${ condition.studyCategory eq 'Backend' }">selected</c:if>>🖥️ 백엔드</option>
                                <option value="Mobile" <c:if test="${ condition.studyCategory eq 'Mobile' }">selected</c:if>>📱 모바일</option>
                                <option value="Data Science" <c:if test="${ condition.studyCategory eq 'Data Science' }">selected</c:if>>📊 
                                데이터 사이언스</option>
                                <option value="Database/Infra" <c:if test="${ condition.studyCategory eq 'Database/Infra' }">selected</c:if>>⚙️ DB/인프라</option>
                                <option value="Algorithm/CS" <c:if test="${ condition.studyCategory eq 'Algorithm/CS' }">selected</c:if>>📚 알고리즘/CS</option>
                   
                                <option value="AI" <c:if test="${ condition.studyCategory eq 'AI' }">selected</c:if>>🤖 AI (인공지능)</option>
                            </select>
                            
                      
                            <%-- 🌟 2. 제목/내용 검색내용 검색 --%>
                            <select name="searchType" class="form-select flex-shrink-0" style="width: 100px;">
                                <option value="title" <c:if test="${ condition.searchType eq 'title' }">selected</c:if>>제목</option>
                
                                <option value="content" <c:if test="${ condition.searchType eq 'content' }">selected</c:if>>내용</option>
                                <option value="writer" <c:if test="${ condition.searchType eq 'writer' }">selected</c:if>>작성자</option>
                            </select>
          
                            <div class="search-container flex-grow-1" style="max-width: 350px;">
                                <input type="text" name="keyword" placeholder="검색어를 입력하세요."
                                    value="${ studySearchParams.keyword }">
                                       
                                <button type="submit">
                                  🔍
                                </button>
                            </div>
                            <input type="hidden" name="cpage" value="1">
        
                          </form>
                    </div>
    
                    <%-- 🌟 3. 글쓰기 버튼 (색상 및 스타일 infoListView와 통일) --%>
                    <div class="flex-shrink-0"> 
      
                        <c:if test="${ not empty sessionScope.loginUser }">
                            <a href="enrollForm" class="btn btn-primary-custom" style="white-space: nowrap;">
                                글쓰기 ➕
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>
       
      
            <%-- 검색 결과 표시 영역 (infoListView에서 가져와 study 변수에 맞게 수정) --%>
            <c:if test="${ not empty studySearchParams.searchType ||
                not empty studySearchParams.studyCategory}">
                <div class="text-center mt-1 mb-4 text-muted">
                    <c:if test="${ not empty studySearchParams.studyCategory }">
                        <span class="font-semibold">
                        	<c:choose>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Frontend' }">💻 프론트엔드</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Backend' }">🖥️ 백엔드</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Mobile' }">📱 모바일</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Data Science' }">📊 데이터 사이언스</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Database/Infra' }">⚙️ DB/인프라</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'Algorithm/CS' }">📚 알고리즘/CS</c:when>
			                    <c:when test="${ studySearchParams.studyCategory eq 'AI' }">🤖 AI (인공지능)</c:when>
			                    <c:otherwise>${ studySearchParams.studyCategory }</c:otherwise>
			                </c:choose>
                        </span> 카테고리
                    </c:if>
     
                    <c:if test="${ not empty studySearchParams.searchType }">
                         <c:if test="${ not empty studySearchParams.studyCategory }">내</c:if>
                         '${ studySearchParams.searchType eq 'title' ? '제목' : (studySearchParams.searchType eq 'content' ? '내용' : '작성자') }'에서
           
                        <span class="font-semibold">'${ studySearchParams.keyword }'</span>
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
                                <c:forEach var="bbs" items="${ requestScope.list }">
              
                                    <%-- studyNo에 맞게 detail 페이지 이동 수정 --%>
                                    <tr onclick="location.href='detail?studyNo=${ bbs.studyNo }&cpage=${ requestScope.pi.currentPage }'">
                              
                                        <td>${ bbs.studyNo }</td>
                                        <td>
									       <c:choose>
									           <c:when test="${ bbs.studyCategory eq 'Frontend' }">💻 프론트엔드</c:when>
									           <c:when test="${ bbs.studyCategory eq 'Backend' }">🖥️ 백엔드</c:when>
									       
                                               <c:when test="${ bbs.studyCategory eq 'Mobile' }">📱 모바일</c:when>
									           <c:when test="${ bbs.studyCategory eq 'Data Science' }">📊 데이터 사이언스</c:when>
									           <c:when test="${ bbs.studyCategory eq 'Database/Infra' }">⚙️ DB/인프라</c:when>
									           <c:when test="${ bbs.studyCategory eq 'Algorithm/CS' }">📚 알고리즘/CS</c:when>
									           <c:when test="${ bbs.studyCategory eq 'AI' }">🤖 AI (인공지능)</c:when>
									           <c:otherwise>${ bbs.studyCategory }</c:otherwise>
									       </c:choose>
									   </td>
                                        <td class="text-start">
                                            ${ bbs.studyTitle }
 
                                            <c:if test="${ bbs.replyCount > 0 }">
                                                <span class="comment-count small ms-1">(${ bbs.replyCount })</span>
                                            </c:if>
                                        </td>
               
                                         <td>${ bbs.writerNickName }</td>
                                        <td>
                                 
                                            <fmt:parseDate value="${ bbs.studyCreateDate }" pattern="yyyy-MM-dd" var="parsedDate" />
                                            <fmt:formatDate value="${ parsedDate }" pattern="yyyy-MM-dd" />
                                  
                                       </td>
                                        <td>${ bbs.studyView }</td>
                                    </tr>
                
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
            
                </table>
            </div>

            <%-- 페이징바 설정 변수 (infoListView와 통일) --%>
            <c:set var="listUrl" value="list"/>  
            <c:set var="searchUrl" value="list"/> 
            
            <c:set var="pi" value="${ pi }"/>
       
            <c:set var="condition" value="${ isStudySearch }" scope="request"/>
            
            <c:set var="queryParams" value="${ studySearchParams }" scope="request"/>

            <jsp:include page="../common/pagingbar.jsp"/>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp"/>
    
    <script>
       
        // 검색 유효성 검사 함수 (infoListView와 동일하게 키워드 없이 제출 허용) 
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