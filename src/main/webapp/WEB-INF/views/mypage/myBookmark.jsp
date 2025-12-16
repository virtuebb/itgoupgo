<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>나의 반응형 북마크 컬렉션</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
    /* 기본 레이아웃 및 폰트 설정 */
    @import url('https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700&display=swap');
    body {
        font-family: 'Noto Sans KR', sans-serif;
        color: #333;
        margin: 0;
        background-color: white;
    }

    /* main 영역 */
    #main-area {
        min-height : 1000px;
        background-color : white;
        padding-top: 60px;
        padding-bottom: 60px;
        overflow-x: hidden;
        margin-left : 200px;
    }
    
    #content-area {
        width : 90%;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 10px;
    }

    /* === 북마크 카드 리스트 스타일: 반응형 그리드 === */
    .bookmark-grid {
        display: grid;
        grid-template-columns: 1fr;
        gap: 20px;
    }

    @media (min-width: 768px) {
        .bookmark-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }

    @media (min-width: 1024px) {
        .bookmark-grid {
            grid-template-columns: repeat(3, 1fr);
        }
    }
    
    /* --- 카드 스타일 --- */
    .bookmark-card {
        background-color: white;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
        padding: 25px;
        position: relative;
        transition: all 0.3s ease;
        height: 180px; 
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        border: 1px solid #eee;
    }
    
    .bookmark-card:hover {
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        transform: translateY(-3px);
        border-color: #ddd;
    }
    
    .card-content-link {
        display: block;
        text-decoration: none;
        color: inherit;
        flex-grow: 1;
        margin-right: 30px;
        cursor: pointer;
    }

    /* 삭제 버튼 */
    .delete-btn {
        position: absolute;
        top: 15px;
        right: 15px;
        background: none;
        border: none;
        cursor: pointer;
        padding: 5px;
        transition: color 0.2s, transform 0.2s;
        z-index: 10;
    }
    
    .delete-btn svg {
        width: 20px;
        height: 20px;
        color: #aaa;
    }
    
    .delete-btn:hover svg {
        color: #e74c3c;
        transform: rotate(90deg);
    }

    /* 게시판 태그 */
    .board-tag {
        display: inline-block;
        font-size: 12px;
        font-weight: 500;
        padding: 4px 10px;
        border-radius: 15px;
        background-color: #f0f2ff;
        color: #6c63ff;
        margin-bottom: 10px;
    }

    /* 제목 */
    .post-title {
        font-size: 18px;
        font-weight: 700;
        margin-bottom: 15px;
        line-height: 1.4;
        max-height: 2.8em; 
        overflow: hidden;
        text-overflow: ellipsis;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
    }

    /* 메타 정보 (하단) */
    .meta-info {
        border-top: 1px solid #f0f0f0;
        padding-top: 10px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        font-size: 13px;
        color: #888;
    }
    
    .author {
        color: #555;
        font-weight: 500;
    }

</style>
</head>
<body>
    <c:set var="currentPage" value="myBookmark" scope="request"/>
    <jsp:include page="myPageCommon.jsp" />
    
    <div id="main-area">
        <div id="content-area">
            <h2 style="margin : 0 0 30px 0; font-size: 28px; font-weight: 700; color: #333;">나의 북마크 컬렉션</h2>
        
            <!-- 북마크 카드 그리드 -->
            <c:choose>
                <c:when test="${empty bookmarkList}">
                    <div style="text-align: center; padding: 50px; background: white; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                        <p style="color: #888; font-size: 16px;">북마크된 게시글이 없습니다. 마음에 드는 글을 북마크해보세요.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="bookmark-grid">
                        <c:forEach var="mybookmark" items="${bookmarkList}">
                            <div class="bookmark-card">
                                
                                <!-- 북마크 삭제 버튼 -->
                                <button 
                                    type="button" 
                                    class="delete-btn" 
                                    onclick="event.stopPropagation(); deleteBookmark(${mybookmark.postNo}, '${mybookmark.boardType}')"
                                    title="북마크 취소">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <line x1="18" y1="6" x2="6" y2="18"></line>
                                        <line x1="6" y1="6" x2="18" y2="18"></line>
                                    </svg>
                                </button>
    
                                <!-- 카드 내용 (링크) -->
                                <c:set var="detailUrl" value=""/>
                                <c:choose>
                                    <%-- 정보나눔 게시판: /info/detail?infoNo=1&cpage=1 --%>
                                    <c:when test="${mybookmark.boardType eq '정보나눔'}">
                                        <c:set var="detailUrl" value="${pageContext.request.contextPath}/info/detail?infoNo=${mybookmark.postNo}&cpage=1"/>
                                    </c:when>
                                    
                                    <%-- IT 뉴스 게시판: /it/detail?no=1&cpage=1 (추정) --%>
                                    <c:when test="${mybookmark.boardType eq 'IT 뉴스'}">
                                        <c:set var="detailUrl" value="${pageContext.request.contextPath}/it/detail?no=${mybookmark.postNo}&cpage=1"/>
                                    </c:when>
                                    
                                    <%-- 기본값 (혹시 모를 경우 대비) --%>
                                    <c:otherwise>
                                        <c:set var="detailUrl" value="${pageContext.request.contextPath}/detail?no=${mybookmark.postNo}"/>
                                    </c:otherwise>
                                </c:choose>
                                <a href="${detailUrl}" class="card-content-link">
                                    <!-- 게시판 태그 -->
                                    <span class="board-tag">
                                        ${mybookmark.boardType}
                                    </span>
                                    
                                    <!-- 제목 -->
                                    <h3 class="post-title">
                                        ${mybookmark.postTitle}
                                    </h3>
                                </a>

                                <!-- 메타 정보 -->
                                <div class="meta-info">
                                    <span class="author">
                                        ${mybookmark.writer}
                                    </span>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- 페이징바 -->
            <c:if test="${not empty pi and pi.listCount > 0}">
                <%-- 공통 페이징바 사용을 위한 변수 설정 --%>
                <c:set var="listUrl" value="${pageContext.request.contextPath}/myPage/myBookmark" scope="request"/>
                <c:set var="searchUrl" value="${pageContext.request.contextPath}/myPage/myBookmark" scope="request"/>
                <c:set var="condition" value="" scope="request"/>
                <c:set var="queryParams" value="${{}}" scope="request"/>
                
                <jsp:include page="../common/pagingbar.jsp"/>
            </c:if>
        </div>
    </div>

<script>
    /**
     * 북마크를 취소하는 AJAX 함수
     * @param {number} postNo - 게시글 번호
     * @param {string} boardType - 게시판 타입
     */
    function deleteBookmark(postNo, boardType) {
        if (confirm("정말로 삭제하시겠습니까?")) {
            fetch('${pageContext.request.contextPath}/myPage/myBookmark/deleteBookmark', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({
                    postNo: postNo,
                    boardType: boardType
                })
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('북마크가 삭제되었습니다.');
                    location.reload();
                } else {
                    alert('삭제에 실패했습니다. 다시 시도해 주세요.');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('서버에 문제가 발생했습니다.');
            });
        }
    }
</script>
</body>
</html>