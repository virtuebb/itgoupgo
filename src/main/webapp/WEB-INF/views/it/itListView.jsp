<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>📰 IT 뉴스 게시판</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
          rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .hover-primary:hover {
            color: #0d6efd !important;
            text-decoration: underline !important;
        }
        .thumbnail-box {
            width: 100px;
            height: 70px;
            object-fit: cover;
        }
        .no-image-box {
            width: 100px;
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 0.25rem;
        }
        
        .table-purple {
		    background-color: #A094F2 !important;
		    color: white !important;
		}
		.table-purple th {
		    background-color: #A094F2 !important;
		    color: white !important;
		}
    </style>
</head>
<body>
    <!-- ✅ BODY 안으로 이동 -->
    <jsp:include page="../common/menubar.jsp" />
    
    <div class="container my-5">
        <!-- 헤더 -->
		<div class="preview-box">
		    <div class="header-card">
		        <div class="d-flex justify-content-between align-items-center">
		            <h2 class="fw-bold text-dark mb-0">
		                <i class="bi bi-newspaper" style="color: #A094F2;"></i> IT 뉴스
		            </h2>
		            <%-- 관리자만 크롤링 버튼 표시 --%>
		            <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.memberId eq 'admin'}">
		                <a href="${pageContext.request.contextPath}/it/crawl" class="btn btn-outline-primary">
		                    <i class="bi bi-arrow-clockwise"></i> 최신 뉴스 크롤링
		                </a>
		            </c:if>
		        </div>
		    </div>
		</div>
                
        <hr class="mb-4">

        <!-- 알림 메시지 -->
        <c:if test="${not empty alertMsg}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${alertMsg}                
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% session.removeAttribute("alertMsg"); %>
        </c:if>

        <!-- 게시글 테이블 -->
        <div class="table-responsive">
            <table class="table table-hover align-middle">
			    <thead class="table-purple">
			        <tr>
			            <th style="width: 80px;" class="text-center">번호</th>
			            <th style="width: 120px;">썸네일</th>
			            <th>제목</th>
			            <th style="width: 150px;">언론사</th>
			            <th style="width: 100px;">기자</th>
			            <th style="width: 120px;">등록일</th>
			            <th style="width: 80px;" class="text-center">조회수</th>
			        </tr>
			    </thead>
			    <tbody>
                    <c:choose>
                        <c:when test="${empty list}">
                            <tr>
                                <td colspan="7" class="text-center text-muted py-5">
                                    <i class="bi bi-inbox" style="font-size: 3rem;"></i>
                                    <p class="mt-3">등록된 IT 뉴스가 없습니다.</p>                                   
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="it" items="${list}">
                                <tr>
                                    <td class="text-center">${it.itNo}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty it.thumbnail}">
                                                <img src="${it.thumbnail}" 
                                                     alt="뉴스 썸네일" 
                                                     class="thumbnail-box rounded shadow-sm">
                                            </c:when>
                                            <c:otherwise>
                                                <div class="no-image-box rounded">
                                                    <small class="text-muted">No Image</small>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-start">
                                        <a href="${pageContext.request.contextPath}/it/detail?no=${it.itNo}" 
                                           class="text-decoration-none text-dark hover-primary fw-medium">
                                            ${it.itTitle}
                                        </a>
                                    </td>
                                    <td><span class="badge bg-secondary">${it.newspaper}</span></td>
                                    <td>${it.reporter}</td>
                                    <td>${it.itCreateDate}</td>
                                    <td class="text-center">${it.itView}</td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <%-- 🌟 공통 페이징바에 필요한 변수 설정 --%>
        <c:if test="${not empty list}">
            <%-- pagingbar.jsp에서 사용할 변수들을 request scope에 설정 --%>
            <c:set var="listUrl" value="${pageContext.request.contextPath}/it/list" scope="request"/>  
            <c:set var="searchUrl" value="${pageContext.request.contextPath}/it/list" scope="request"/> 
            <c:set var="pi" value="${pageInfo}" scope="request"/>
            <c:set var="condition" value="" scope="request"/>
            <c:set var="queryParams" value="" scope="request"/>
            
            <%-- 공통 페이징바 include --%>
            <jsp:include page="../common/pagingbar.jsp"/>
        </c:if>
    </div>
    
    <jsp:include page="../common/footer.jsp" />
</body>
</html>