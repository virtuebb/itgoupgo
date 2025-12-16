<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>내 댓글 조회</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
    /* 기본 스타일 재설정 */
    body { background-color: white; } 
    #container {
        width : 1550px;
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

    /* 정렬 영역 */
    .sort-area {
        display: flex;
        justify-content: flex-start;
        align-items: center;
        margin-bottom: 20px;
        padding: 10px 0;
        border-bottom: 1px solid #eee;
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

    /* 댓글 리스트 스타일 */
    .comment-list-item {
    	width : 100%;
        display: flex;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #f0f0f0;
        transition: background-color 0.2s;
    }
    .comment-list-item:hover {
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
    
    .item-content-wrapper {
        flex-grow: 1;
        display: flex;
        flex-direction: column;
        gap: 5px;
        min-width: 0;
    }

    .item-comment-content {
        font-size: 1rem;
        font-weight: 500;
        color: #333;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    
    .item-post-title {
        font-size: 0.8rem;
        color: #888;
        cursor: pointer;
        white-space: normal; 
        overflow: hidden;
        max-height: 2.4em;
    }

    .item-meta {
        font-size: 0.85rem;
        color: #999;
        margin-left: 20px;
        display: flex;
        align-items:center;
        gap: 15px;
        min-width: 150px;
    }
    
    .item-meta span {
	    display: flex;
	    align-items: center;
	    white-space: nowrap; 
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
	
    
    /* 삭제 버튼 (휴지통 아이콘) */
    .delete-btn {
        margin-left: 15px;
        color: #d9534f;
        background-color: transparent;
        border: none;
        cursor: pointer;
        padding: 5px;
        font-size: 1.1rem;
        transition: color 0.2s;
        flex-shrink: 0;
    }
    .delete-btn:hover {
        color: #c9302c;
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
<c:set var="currentPage" value="myReply" scope="request"/>
<jsp:include page="myPageCommon.jsp" />
    <div id="container">
        
        <div style="text-align: center;">
            <h1 class="page-title">내 댓글 조회</h1>
            <p class="page-subtitle">${sessionScope.loginUser.memberNick} 님이 작성하신 댓글 목록입니다.</p>
        </div>
        
        <!-- 정렬 영역 -->
        <div class="sort-area">
            <div class="sort-options">
                <button class="<c:if test="${param.orderBy eq 'new' or empty param.orderBy}">active</c:if>" onclick="changeOrder('new')">최신순</button>
                <button class="<c:if test="${param.orderBy eq 'old'}">active</c:if>" onclick="changeOrder('old')">오래된순</button>
            </div>
        </div>

        
        <!-- 댓글 목록 -->
        <div class="comment-list">
        	<div class="text-muted" style="font-size: 0.85rem;">
                이 내 댓글 수: ${pi.listCount}
                <br>
                <br>
            </div>
            <c:choose>
                <c:when test="${empty replyList}">
                    <div style="text-align: center; padding: 20px; border: 1px solid #cce5ff; background-color: rgba(100, 108, 242, 0.3); color: white; border-radius: 4px; margin-top: 20px;">
                        조회된 댓글이 없습니다.
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="reply" items="${replyList}">
                        <div class="comment-list-item">
                            <!-- 카테고리 -->
                            <span class="item-category cat-${reply.boardType}">
                                ${reply.boardType}
                            </span>
                            
                            <%-- 게시판별 URL 및 파라미터명 설정 --%>
                            <c:set var="detailUrl" value=""/>
                            <c:choose>
                                <c:when test="${reply.boardType eq '자유'}">
                                    <c:set var="detailUrl" value="${pageContext.request.contextPath}/free/detail/${reply.postNo}"/>
                                </c:when>
                                <c:when test="${reply.boardType eq '지식인'}">
                                    <c:set var="detailUrl" value="${pageContext.request.contextPath}/knowledge/detail?kno=${reply.postNo}"/>
                                </c:when>
                                <c:when test="${reply.boardType eq '정보나눔'}">
                                    <c:set var="detailUrl" value="${pageContext.request.contextPath}/info/detail?infoNo=${reply.postNo}"/>
                                </c:when>
                                <c:when test="${reply.boardType eq '스터디'}">
                                    <c:set var="detailUrl" value="${pageContext.request.contextPath}/study/detail?studyNo=${reply.postNo}"/>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="detailUrl" value="#"/>
                                </c:otherwise>
                            </c:choose>
                            
                            <div class="item-content-wrapper">
                                <!-- 댓글 내용 -->
                                <div class="item-comment-content">
                                    ${reply.replyContent}
                                </div>
                                
                                <!-- 원본 글 제목 (클릭 시 원본 글로 이동) -->
                                <div class="item-post-title" onclick="location.href='${detailUrl}'">
                                    <i class="fas fa-file-alt"></i> ${reply.postTitle}
                                </div>
                            </div>
                            
                            <!-- 메타 정보 (댓글 단 날짜) -->
                            <div class="item-meta">
                                <span><i class="far fa-calendar-alt"></i> 
                                    <fmt:formatDate value="${reply.replyDate}" pattern="yyyy-MM-dd"/>
                                </span>
                            </div>

                            <!-- 삭제 버튼 -->
                            <button class="delete-btn" type="button" title="댓글 삭제" onclick="deleteComment(${reply.replyNo}, '${reply.boardType}')">
                                <i class="fas fa-trash-alt"></i>
                            </button>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- 페이징 바 영역 -->
         <c:set var="listUrl" value="list"/>  
            <c:set var="pi" value="${ pi }"/>
            
            <c:set var="pagingUrl" value="${pageContext.request.contextPath}/myPage/myReply"/>
            <c:set var="queryParams" value="${ empty param.orderBy ? 'orderBy=new' : 'orderBy='}${param.orderBy}"/>
            
            <div class="pagination-area">
                <ul class="pagination">
                    <c:if test="${pi.currentPage != 1}">
                        <li><a class="page-link" href="${pagingUrl}?cpage=1&${queryParams}">처음으로</a></li>
                        <li><a class="page-link" href="${pagingUrl}?cpage=${pi.currentPage - 1}&${queryParams}">이전</a></li>
                    </c:if>
                    
                    <c:forEach var="p" begin="${pi.startPage}" end="${pi.endPage}">
                        <li <c:if test="${p == pi.currentPage}">class="active"</c:if>>
                            <a class="page-link" href="${pagingUrl}?cpage=${p}&${queryParams}">${p}</a>
                        </li>
                    </c:forEach>
                    
                    <c:if test="${pi.currentPage != pi.maxPage}">
                        <li><a class="page-link" href="${pagingUrl}?cpage=${pi.currentPage + 1}&${queryParams}">다음</a></li>
                        <li><a class="page-link" href="${pagingUrl}?cpage=${pi.maxPage}&${queryParams}">마지막으로</a></li>
                    </c:if>
                </ul>
            </div>
             
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    
    <script>
    
	    function getQueryString() {
	        var params = new URLSearchParams(window.location.search);
	        params.delete('cpage');
	        return params.toString();
	    }
	    
        function changeOrder(orderBy) {
        	var params = new URLSearchParams(getQueryString());
            params.set('orderBy', orderBy);
            
            location.href = '${pageContext.request.contextPath}/myPage/myReply?' + params.toString();
        }

        function deleteComment(replyNo, boardType) {
    	    if (confirm("댓글을 정말로 삭제하시겠습니까?")) {
    	        fetch('${pageContext.request.contextPath}/myPage/myReply/deleteReply', {
    	            method: 'POST',
    	            headers: {
    	                'Content-Type': 'application/json',
    	            },
    	            body: JSON.stringify({ replyNo: replyNo, boardType: boardType} )
    	        })
    	        .then(response => response.json())
    	        .then(data => {
    	            if (data.success) {
    	                alert('댓글이 삭제되었습니다.');
    	                location.reload();
    	            } else {
    	                alert(data.message || '댓글 삭제 실패. 다시 시도해 주세요.');
    	            }
    	        })
    	        .catch(error => {
    	            console.error('Error:', error);
    	            alert('서버 통신 중 문제가 발생했습니다.');
    	        });
    	    }
    	}
       
    </script>
</body>
</html>