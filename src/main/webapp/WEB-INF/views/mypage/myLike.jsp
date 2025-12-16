<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>나의 좋아요 컬렉션</title>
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
        overflow-x: hidden; /* 가로 스크롤 방지 */
       
    }
    
    #content-area {
        width : 90%; /* 화면에 따라 유연하게 늘어나도록 조정 */
        max-width: 1200px; /* 최대 너비 지정 */
        margin: 0 auto; /* 중앙 정렬 */
        padding: 0 10px;
    }

    /* === 검색/정렬 필터 영역 스타일 (현재는 사용하지 않음) === */
    .filter-area {
        display: flex;
        flex-direction: column; /* 모바일에서 세로 정렬 */
        justify-content: space-between;
        align-items: flex-start; /* 좌측 정렬 */
        margin-bottom: 30px;
        padding: 10px 0;
        gap: 15px;
    }
    
    /* 태블릿 이상에서 가로 정렬 */
    @media (min-width: 768px) {
        .filter-area {
            flex-direction: row;
            align-items: center;
            gap: 10px;
        }
    }

    .filter-area select, .filter-area input[type="text"] {
        outline: none;
        border: 1px solid #ddd;
        border-radius: 8px;
        padding: 8px 12px;
        font-size: 14px;
        box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        transition: border-color 0.2s;
        width: 100%; /* 모바일에서 가득 채우기 */
    }
    
    @media (min-width: 768px) {
        .filter-area input[type="text"] {
            width: 300px; /* 데스크톱/태블릿에서 너비 제한 */
        }
        .filter-area select {
            width: auto;
        }
    }

    .filter-area select:focus, .filter-area input[type="text"]:focus {
        border-color: #6c63ff;
    }
    
    .search-form {
        display: flex;
        width: 100%; /* 모바일에서 가득 채우기 */
        gap: 10px;
    }

    @media (min-width: 768px) {
        .search-form {
            width: auto;
        }
    }

    .search-btn {
        height: 38px;
        padding: 0 18px;
        border: none;
        border-radius: 8px;
        font-weight: 500;
        cursor: pointer;
        background: linear-gradient(to right, #6c63ff, #8a77ff); /* 인디고 계열 */
        color: white;
        transition: opacity 0.2s, transform 0.2s;
        box-shadow: 0 4px 6px rgba(108, 99, 255, 0.3);
        flex-shrink: 0; /* 버튼 크기 유지 */
    }
    
    .search-btn:hover {
        opacity: 0.9;
        transform: translateY(-1px);
    }

    /* === 좋아요 카드 리스트 스타일: 반응형 그리드 핵심 === */
    .bookmark-grid { /* 이름은 북마크를 따르지만 좋아요 목록을 표시 */
        display: grid;
        grid-template-columns: 1fr; /* 1. 모바일 (기본): 1열 */
        gap: 20px;
    }

    /* 2. 태블릿 (768px 이상): 2열 */
    @media (min-width: 768px) {
        .bookmark-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }

    /* 3. 데스크톱 (1024px 이상): 3열 */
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
        z-index: 10; /* 클릭 영역 확보 */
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
    
	/* 게시판 카테고리 색상 */
    .cat-자유 { background-color:  #E8F5E9; color: #388E3C;} 
	.cat-지식인 { background-color: #E3F2FD;  color: #1565C0;} 
	.cat-정보나눔 { background-color: #FFF3E0; color: #E65100;} 
	.cat-스터디 { background-color : #FCE4EC; color: #C2185B;} 
	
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
    
    .reply-count {
        font-size: 14px;
        color: #6c63ff;
        font-weight: 400;
        margin-left: 5px;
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

    /* 페이징바 */
    .paging-area {
        display: flex;
        justify-content: center;
        margin-top: 40px;
    }
    
    .paging-area a {
        text-decoration: none;
        color: #6c63ff;
        padding: 8px 14px;
        margin: 0 4px;
        border-radius: 6px;
        border: 1px solid #ddd;
        transition: background-color 0.2s, color 0.2s;
        font-size: 14px;
    }
    
    .paging-area a:hover:not(.active) {
        background-color: #f0f2ff;
    }
    
    .paging-area a.active {
        background-color: #6c63ff;
        color: white;
        border-color: #6c63ff;
        font-weight: 700;
    }
</style>
</head>
<body>
	<c:set var="currentPage" value="myLike" scope="request"/>
    <jsp:include page="myPageCommon.jsp" />
    
    <div id="main-area">
        <div id="content-area">
            <h2 style="margin : 0 0 30px 0; font-size: 28px; font-weight: 700; color: #333;">나의 좋아요 컬렉션</h2>
        
            <!-- 좋아요 카드 그리드 -->
            <c:choose>
                <c:when test="${empty likeList}">
                    <div style="text-align: center; padding: 50px; background: white; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                        <p style="color: #888; font-size: 16px;">좋아요한 게시글이 없습니다. 마음에 드는 글에 좋아요를 눌러보세요.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="bookmark-grid">
                        <c:forEach var="mylike" items="${likeList}">
                            <div class="bookmark-card">
                                
                                <!-- 좋아요 취소 버튼 -->
                                <button 
                                    type="button" 
                                    class="delete-btn" 
                                    onclick="event.stopPropagation(); deleteLike(${mylike.postNo}, '${mylike.boardType}')"
                                    title="좋아요 취소">
                                    <!-- X 아이콘 (SVG) -->
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <line x1="18" y1="6" x2="6" y2="18"></line>
                                        <line x1="6" y1="6" x2="18" y2="18"></line>
                                    </svg>
                                </button>
    
                                <!-- 카드 내용 (링크) -->
                                <c:set var="englishBoardType" value=""/>
	                            <c:choose>
	                                <c:when test="${mylike.boardType eq '자유'}"><c:set var="englishBoardType" value="free"/></c:when>
	                                <c:when test="${mylike.boardType eq '지식인'}"><c:set var="englishBoardType" value="knowledge"/></c:when>
	                                <c:when test="${mylike.boardType eq '정보나눔'}"><c:set var="englishBoardType" value="info"/></c:when>
	                                <c:when test="${mylike.boardType eq 'IT 뉴스'}"><c:set var="englishBoardType" value="it"/></c:when>
	                                <c:otherwise><c:set var="englishBoardType" value="default"/></c:otherwise>
	                            </c:choose>
                                <a href="${pageContext.request.contextPath}/${englishBoardType}/detail/${mylike.postNo}" class="card-content-link">
                                    <!-- 게시판 태그 -->
                                    <span class="board-tag cat${mylike.boardType}">
                                        ${mylike.boardType}
                                    </span>
                                    
                                    <!-- 제목 -->
                                    <h3 class="post-title">
                                        ${mylike.postTitle}
                                        
                                    </h3>
                                </a>

                                <!-- 메타 정보 -->
                                <div class="meta-info">
                                    <span class="author">
                                        ${mylike.writer}
                                    </span>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- 페이징바 -->
           <jsp:include page="../common/pagingbar.jsp"/>
        </div>
    </div>

<script>
    /**
     * 좋아요를 취소하는 AJAX 함수
     * @param {number} postNo - 게시글 번호
     * @param {string} boardType - 게시판 타입
     */
     function deleteLike(postNo, boardType) {

    	    // 삭제할 좋아요 정보 확인
    	    if (confirm("좋아요를 정말로 취소하시겠습니까?")) {
    	        // AJAX 요청을 통해 서버에 삭제 요청
    	        fetch('${pageContext.request.contextPath}/myPage/myLike/deleteLike', {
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
    	                alert('좋아요가 취소되었습니다.');
    	                location.reload();  // 페이지 새로 고침
    	            } else {
    	                alert('좋아요 취소에 실패했습니다. 다시 시도해 주세요.');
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