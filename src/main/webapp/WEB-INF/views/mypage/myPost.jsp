<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>내 글 조회</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<!-- 💡 Bootstrap CSS 제거, 순수 CSS만 사용 -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
    /* 기본 스타일 재설정 */
    body { background-color: white; } 
    #container {
        width: 1550px;
        width-min : 620px;
        margin: 50px auto;
        background-color: white;      
        padding: 40px;
    }
    .page-title { 
        font-size: 2rem; 
        font-weight: 700;
        color: #333;
        margin-bottom: 5px;
    }
    .page-subtitle { 
        color: #8A6FEA; 
        margin-bottom: 30px; 
        font-size: 1rem;
    }

    /* 💡 검색 및 정렬 영역 (flexbox를 기본 CSS로 정의) */
    .sort-area {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding: 10px 0;
        border-bottom: 1px solid #eee;
    }
    /* 💡 날짜 검색 영역 (기존 mt-0, pt-0 스타일 적용) */
    .date-search-area {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding: 0 0 10px 0; /* mt-0, pt-0 반영 */
        border-bottom: 1px solid #eee;
        margin-top: 0; 
    }
    
    .search-container {
        display: flex;
        gap: 10px;
    }
    .sort-options button {
        margin-right: 5px;
        color: #888;
        background-color: transparent;
        border: none;
        padding: 5px 10px;
        font-size: 0.9rem;
        cursor: pointer;
    }
    .sort-options button.active {
        color: #8A6FEA;
        font-weight: 600;
        border-bottom: 2px solid #8A6FEA;
        border-radius: 0;
    }

    /* 게시글 리스트 스타일 */
    .post-list-item {
    	width : 100%;
        display: flex;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #f0f0f0;
        transition: background-color 0.2s;
    }
    .post-list-item:hover {
        background-color: #fafafa;
    }
    .item-category {
        font-size: 0.75rem;
        font-weight: 600;
        padding: 2px 8px;
        border-radius: 10px;
        margin-right: 15px;
        min-width: 20px;
        text-align: center;
    }
    
    .item-title {
    	
        flex-grow: 1;
        font-size: 1rem;
        font-weight: 500;
        cursor: pointer;
        color: #333;
    }
    .item-meta {
        font-size: 0.85rem;
        color: #999;
        margin-left: 20px;
        display: flex;
        align-items:center;
        gap: 15px;
    }
    .item-meta span {
	    display: flex;
	    align-items: center;
	    white-space: nowrap; /* 텍스트가 줄바꿈되지 않도록 방지 */
	}
    .item-meta span:nth-child(1) {
	    margin-right: 20px; 
	}
	
    .item-meta span:nth-child(2) {
    /* 최소 너비를 설정하여 일정한 공간을 확보합니다.*/
     
   	 min-width: 55px;
    
	}
    
	
    .item-meta i {
        margin-right: 3px;
        flex-shrink: 0;
        
    }
    
    /* 카테고리 색상 */
    .cat-자유 { background-color:  #E8F5E9; color: #388E3C;} 
	.cat-지식인 { background-color: #E3F2FD;  color: #1565C0;} 
	.cat-정보나눔 { background-color: #FFF3E0; color: #E65100;} 
	.cat-스터디 { background-color : #FCE4EC; color: #C2185B;} 
	
    /* 💡 버튼 및 입력 필드 스타일 (Bootstrap 대체) */
    .form-control {
        padding: 6px 12px;
        font-size: 14px;
        line-height: 1.42857143;
        color: #555;
        background-color: #fff;
        background-image: none;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .btn-custom {
        display: inline-block;
        padding: 6px 12px;
        margin-bottom: 0;
        font-size: 14px;
        font-weight: 400;
        line-height: 1.42857143;
        text-align: center;
        white-space: nowrap;
        vertical-align: middle;
        cursor: pointer;
        border: 1px solid transparent;
        border-radius: 4px;
    }
    .btn-secondary {
        color: #333;
        background-color: #fff;
        border-color: #ccc;
    }
    .btn-secondary:hover {
        background-color: #e6e6e6;
    }
    .btn-danger {
        color: #fff;
        background-color: #d9534f;
        border-color: #d43f3a;
    }
    .btn-danger:hover {
        background-color: #c9302c;
    }
    
    /* 💡 드롭다운 스타일 (JS로 토글되는 클래스 필요) */
    .actions-dropdown {
        position: relative;
        /* ml-3 대체 */
        margin-left: 15px; 
    }
    .actions-dropdown .dropdown-toggle {
        background-color: transparent;
        border: none;
        color: #888;
        padding: 0 10px;
        cursor: pointer;
    }
    .actions-dropdown .dropdown-toggle:hover {
        color: #8A6FEA;
    }
    .dropdown-menu {
        position: absolute;
        top: 100%;
        right: 0;
        z-index: 1000;
        display: none;
        float: left;
        min-width: 120px;
        padding: 5px 0;
        margin: 2px 0 0;
        list-style: none;
        font-size: 14px;
        text-align: left;
        background-color: #fff;
        border: 1px solid rgba(0,0,0,.15);
        border-radius: 4px;
        box-shadow: 0 6px 12px rgba(0,0,0,.175);
    }
    .dropdown-menu.show { /* JS로 'show' 클래스 토글 가정 */
        display: block;
    }
    .dropdown-item {
        display: block;
        padding: 3px 20px;
        clear: both;
        font-weight: 400;
        line-height: 1.42857143;
        color: #333;
        white-space: nowrap;
        text-decoration: none;
        font-size: 0.9rem;
    }
    .dropdown-item:hover {
        color: #fff;
        text-decoration: none;
        background-color: #8A6FEA;
    }
    
    /* 페이징 바 */
    .pagination-area {
        margin-top: 30px;
        display: flex;
        justify-content: center;
    }
    .pagination {
        padding-left: 0;
        list-style: none;
        border-radius: 4px;
    }
    .pagination li {
        display: inline;
    }
    .pagination .page-link {
        color: #8A6FEA;
        border: 1px solid #ddd;
        margin: 0 2px;
        padding: 6px 12px;
        text-decoration: none;
        border-radius: 4px;
        transition: background-color 0.2s;
    }
    .pagination li.active .page-link {
        background-color: #8A6FEA;
        border-color: #8A6FEA;
        color: white;
    }
</style>
</head>
<body>
<c:set var="currentPage" value="myPost" scope="request"/>
<jsp:include page="myPageCommon.jsp" />
    <div id="container">
        
        <div style="text-align: center;">
            <h1 class="page-title">내 글 조회</h1>
            <p class="page-subtitle">${sessionScope.loginUser.memberNick} 님이 작성하신 글 목록입니다.</p>
        </div>
        
        <!-- 정렬 및 검색 영역 -->
        <div class="sort-area">
            <!-- 정렬 옵션 -->
            <div class="sort-options">
                <button class="<c:if test="${param.orderBy eq 'new' or empty param.orderBy}">active</c:if>" onclick="changeOrder('new')">최신순</button>
                <button class="<c:if test="${param.orderBy eq 'old'}">active</c:if>" onclick="changeOrder('old')">오래된순</button>
                <button class="<c:if test="${param.orderBy eq 'count'}">active</c:if>" onclick="changeOrder('count')">조회순</button>
            </div>
            
            <!-- 검색 폼 (GET 방식) -->
           
            <form id="searchForm" action="${pageContext.request.contextPath}/myPage/myPost" method="get" class="search-container">
                <input type="hidden" name="orderBy" value="${empty param.orderBy ? 'new' : param.orderBy}">
                
                <select name="searchType" class="form-control" style="width: 120px;">
                    <option value="title" <c:if test="${param.searchType eq 'title'}">selected</c:if>>제목</option>
                    <option value="content" <c:if test="${param.searchType eq 'content'}">selected</c:if>>내용</option>
                    <option value="both" <c:if test="${param.searchType eq 'both'}">selected</c:if>>제목+내용</option>
                </select>
                
                <input type="text" name="keyword" class="form-control" placeholder="검색어 입력" style="width: 200px;" value="${param.keyword}">
                
                <button class="btn-custom btn-secondary" type="submit">검색</button>
                <button class="btn-custom btn-danger" type="button" onclick="resetSearch()">초기화</button>
            </form>
        </div>

        
        <!-- 게시글 목록 -->
        <div class="post-list">
        	<div class="text-muted" style="font-size: 0.85rem;">
                총 내 게시글 수: ${pi.listCount}
                <br>
                <br>
            </div>
            <c:choose>
                <c:when test="${empty postList}">
                    <div style="text-align: center; padding: 20px; border: 1px solid #cce5ff; background-color: rgba(100, 108, 242, 0.3); color: white; border-radius: 4px; margin-top: 20px;">
                        조회된 게시글이 없습니다.
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="post" items="${postList}">
                        <div class="post-list-item">
                            <!-- 카테고리 -->
                            <span class="item-category cat-${post.boardType}">
                                ${post.boardType}
                            </span>
                            
                            <!-- 제목 (클릭 시 상세 보기) -->
                            <!--${post.boardType} 의 값을 영어로 매칭 -->
                            <c:set var="englishBoardType" value=""/>
                            <c:choose>
                                <c:when test="${post.boardType eq '자유'}"><c:set var="englishBoardType" value="free"/></c:when>
                                <c:when test="${post.boardType eq '지식인'}"><c:set var="englishBoardType" value="knowledge"/></c:when>
                                <c:when test="${post.boardType eq '정보나눔'}"><c:set var="englishBoardType" value="info"/></c:when>
                                <c:when test="${post.boardType eq '스터디'}"><c:set var="englishBoardType" value="study"/></c:when>
                                <c:otherwise><c:set var="englishBoardType" value="default"/></c:otherwise>
                            </c:choose>
                            
                            <c:choose>
							    <c:when test="${post.boardType eq '스터디'}">
							        <div class="item-title" onclick="location.href='${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}&cpage=1'">
							    </c:when>
							    <c:when test="${post.boardType eq '자유'}">
							        <div class="item-title" onclick="location.href='${pageContext.request.contextPath}/free/detail/${post.postNo}?cpage=1'">
							    </c:when>
							    <c:when test="${post.boardType eq '지식인'}">
							        <div class="item-title" onclick="location.href='${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}&cpage=1'">
							    </c:when>
							    <c:when test="${post.boardType eq '정보나눔'}">
							        <div class="item-title" onclick="location.href='${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}&cpage=1'">
							    </c:when>
							    <c:otherwise>
							        <div class="item-title" onclick="location.href='${pageContext.request.contextPath}/${englishBoardType}/detail?no=${post.postNo}'">
							    </c:otherwise>
							</c:choose>
							    ${post.postTitle}
							    <c:if test="${post.replyCount > 0}">
							        <small style="color: #007bff; margin-left: 5px;">(${post.replyCount})</small>
							    </c:if>
							</div>
                            
                            <!-- 메타 정보 (작성일, 작성자, 조회수) -->
                            <div class="item-meta">
                                <span><i class="far fa-calendar-alt"></i> 
                                    <fmt:formatDate value="${post.postCreateDate}" pattern="yyyy-MM-dd"/>
                                </span>
                                <span><i class="fas fa-eye"></i> ${post.postView}</span>
                            </div>

                            <!-- 액션 드롭다운 버튼 -->
							<div class="dropdown actions-dropdown">
							    <button class="dropdown-toggle" type="button" id="dropdownMenuButton${post.postNo}" data-toggle="dropdown" aria-expanded="false">
							        <i class="fas fa-ellipsis-v"></i>
							    </button>
							    <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuButton${post.postNo}">
							        <!-- 🌟 수정된 부분: 게시판별 URL 패턴 조건 처리 -->
							        <c:choose>
							            <%-- 스터디 게시판: /study/detail?studyNo=5&cpage=1 --%>
							            <c:when test="${post.boardType eq '스터디'}">
							                <a class="dropdown-item" onclick="location.href='${pageContext.request.contextPath}/study/detail?studyNo=${post.postNo}&cpage=1'">글 보기</a>
							            </c:when>
							            
							            <%-- 자유 게시판: /free/detail/1?cpage=1 --%>
							            <c:when test="${post.boardType eq '자유'}">
							                <a class="dropdown-item" onclick="location.href='${pageContext.request.contextPath}/free/detail/${post.postNo}?cpage=1'">글 보기</a>
							            </c:when>
							            
							            <%-- 지식인 게시판: /knowledge/detail?kno=24&cpage=1 --%>
							            <c:when test="${post.boardType eq '지식인'}">
							                <a class="dropdown-item" onclick="location.href='${pageContext.request.contextPath}/knowledge/detail?kno=${post.postNo}&cpage=1'">글 보기</a>
							            </c:when>
							            
							            <%-- 정보나눔 게시판: /info/detail?infoNo=1&cpage=1 --%>
							            <c:when test="${post.boardType eq '정보나눔'}">
							                <a class="dropdown-item" onclick="location.href='${pageContext.request.contextPath}/info/detail?infoNo=${post.postNo}&cpage=1'">글 보기</a>
							            </c:when>
							            
							            <%-- 기본값 (혹시 모를 경우 대비) --%>
							            <c:otherwise>
							                <a class="dropdown-item" onclick="location.href='${pageContext.request.contextPath}/${englishBoardType}/detail?no=${post.postNo}'">글 보기</a>
							            </c:otherwise>
							        </c:choose>
							        
							        <a class="dropdown-item" onclick="deletePost(${post.postNo}, '${post.boardType}')">삭제하기</a>
							    </div>
							</div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- 페이징 바 영역 -->
        
         <c:set var="listUrl" value="list"/>  
            <c:set var="searchUrl" value="list"/> 
            
            <c:set var="pi" value="${ pi }"/>
            
            <c:set var="condition" value="${ isKnowledgeSearch }" scope="request"/>
            
            <c:set var="queryParams" value="${ knowledgeSearchParams }" scope="request"/>
			
            <jsp:include page="../common/pagingbar.jsp"/>
             
    </div>

    <!-- 드롭다운 기능을 위해  -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
    <script>
	    // 드롭다운 수동 제어 스크립트
	    $(document).ready(function() {
	        // 드롭다운 토글 버튼 클릭 이벤트 바인딩
	        $('.actions-dropdown .dropdown-toggle').on('click', function(e) {
	            e.preventDefault();
	            e.stopPropagation(); // 버튼 클릭이 바깥 클릭으로 인식되는 것을 방지
	
	            // 해당 드롭다운 메뉴를 찾습니다.
	            const $menu = $(this).next('.dropdown-menu');
	            
	            // 현재 열려있는 다른 메뉴들을 모두 닫습니다.
	            $('.dropdown-menu').not($menu).removeClass('show');
	
	            // 현재 메뉴의 'show' 클래스를 토글하여 메뉴를 열거나 닫습니다.
	            $menu.toggleClass('show');
	        });
	
	        // 드롭다운 바깥 영역 클릭 시 메뉴 닫기
	        $(document).on('click', function(e) {
	            if (!$(e.target).closest('.actions-dropdown').length) {
	                $('.dropdown-menu').removeClass('show');
	            }
	        });
	    });
	    
        // 현재 URL의 쿼리 스트링을 추출하는 함수
        function getQueryString() {
            var params = new URLSearchParams(window.location.search);
            params.delete('cpage');
            return params.toString();
        }

        // 정렬 기준 변경
        function changeOrder(orderBy) {
            var params = new URLSearchParams(getQueryString());
            params.set('orderBy', orderBy);
        
            location.href = '${pageContext.request.contextPath}/myPage/myPost?' + params.toString();
        }

        // 검색 초기화 (일반 검색)
        function resetSearch() {
            var params = new URLSearchParams(window.location.search);
            params.delete('searchType');
            params.delete('keyword');
            params.delete('cpage');
            
            var orderBy = params.get('orderBy') || 'new';
            location.href = '${pageContext.request.contextPath}/myPage/myPost?orderBy=' + orderBy;
        }

        // 검색 초기화 (날짜 검색)
        function resetDateSearch() {
            var params = new URLSearchParams(window.location.search);
            params.delete('startDate');
            params.delete('endDate');
            params.delete('cpage');
            
           
            location.href = '${pageContext.request.contextPath}/myPage/myPost?' + params.toString();
        }

        function deletePost(postNo, boardType) {
    	    // 확인 창을 띄워서 사용자가 정말 삭제할지 물어봄
    	    if (confirm("정말로 삭제하시겠습니까?")) {
    	        // AJAX 요청을 통해 서버에 삭제 요청
    	        fetch('${pageContext.request.contextPath}/myPage/myPost/deletePost', {
    	            method: 'POST',
    	            headers: {
    	                'Content-Type': 'application/json',
    	            },
    	            body: JSON.stringify({ postNo: postNo, boardType: boardType })
    	        })
    	        .then(response => response.json())
    	        .then(data => {
    	            if (data.success) {
    	                // 삭제 성공 시, 해당 row를 테이블에서 삭제
    	                alert('게시물이 삭제되었습니다.');
    	                location.reload(); // 페이지 새로 고침
    	            } else {
    	                alert('삭제 실패. 다시 시도해 주세요.');
    	            }
    	        })
    	        .catch(error => {
    	            console.error('Error:', error);
    	            alert('서버에 문제가 발생했습니다. 나중에 다시 시도해 주세요.');
    	        });
    	    }
    	}
        
       
    </script>
</body>
</html>