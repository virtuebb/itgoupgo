<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>📌 내 북마크 - IT 뉴스</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .hover-primary:hover { color: #0d6efd !important; text-decoration: underline !important; }
        .thumbnail-box { width: 100px; height: 70px; object-fit: cover; }
        .no-image-box { width: 100px; height: 70px; display: flex; align-items: center; justify-content: center; 
                        background-color: #f8f9fa; border: 1px solid #dee2e6; border-radius: 0.25rem; }
        .table-warning { background-color: #fff3cd !important; }
        .table-warning th { background-color: #ffc107 !important; color: #000; }
    </style>
</head>
<body>
	<jsp:include page="../common/menubar.jsp" />
    <div class="container my-5">
        <!-- 헤더 -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-warning">
                <i class="bi bi-bookmark-fill"></i> 내 북마크
            </h2>
            <a href="${pageContext.request.contextPath}/it/list" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left"></i> IT 뉴스로
            </a>
        </div>
        <hr class="mb-4">

        <!-- 알림 메시지 -->
        <c:if test="${not empty alertMsg}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${alertMsg}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- 북마크 테이블 -->
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-warning">
                    <tr>
                        <th style="width: 80px;" class="text-center">번호</th>
                        <th style="width: 120px;">썸네일</th>
                        <th>제목</th>
                        <th style="width: 150px;">언론사</th>
                        <th style="width: 100px;">기자</th>
                        <th style="width: 120px;">등록일</th>
                        <th style="width: 80px;" class="text-center">조회수</th>
                        <th style="width: 100px;" class="text-center">관리</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty bookmarkList}">
                            <tr>
                                <td colspan="8" class="text-center text-muted py-5">
                                    <i class="bi bi-bookmark" style="font-size: 3rem;"></i>
                                    <p class="mt-3">북마크한 IT 뉴스가 없습니다.</p>
                                    <a href="${pageContext.request.contextPath}/it/list" class="btn btn-primary">
                                        <i class="bi bi-newspaper"></i> IT 뉴스 보러가기
                                    </a>
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="it" items="${bookmarkList}">
                                <tr>
                                    <td class="text-center">${it.itNo}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty it.thumbnail}">
                                                <img src="${it.thumbnail}" alt="뉴스 썸네일" 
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
                                    <td class="text-center">
                                        <a href="${pageContext.request.contextPath}/it/bookmark?no=${it.itNo}" 
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('북마크를 해제하시겠습니까?');">
                                            <i class="bi bi-bookmark-x"></i> 해제
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>

    <jsp:include page="../common/footer.jsp" />
</body>
</html>