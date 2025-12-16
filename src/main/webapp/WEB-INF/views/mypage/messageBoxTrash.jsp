<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>🗑️ 휴지통</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            font-family: 'Noto Sans KR', sans-serif;
            background-color: #f8f9fa;
        }
        .message-container {
            max-width: 1200px;
            margin: 2rem auto;
            background: white;
            border-radius: 0.5rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .message-header {
            background: linear-gradient(135deg, #A094F2 0%, #8B7FE8 100%);
            color: white;
            padding: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .message-tabs {
            display: flex;
            border-bottom: 2px solid #e9ecef;
            background-color: #f8f9fa;
        }
        .message-tab {
            flex: 1;
            padding: 1rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            border: none;
            background: none;
            color: #6c757d;
            font-weight: 500;
        }
        .message-tab:hover {
            background-color: #e9ecef;
        }
        .message-tab.active {
            background-color: white;
            color: #A094F2;
            border-bottom: 3px solid #A094F2;
        }
        .message-content {
            padding: 2rem;
        }
        .message-row {
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .message-row:hover {
            background-color: #f8f9fa;
        }
        .btn-write {
            background: white;
            color: #A094F2;
            border: 2px solid white;
            font-weight: bold;
        }
        .btn-write:hover {
            background: #f8f9fa;
            color: #8B7FE8;
        }
    </style>
</head>
<body>
    <div class="message-container">
        <!-- 헤더 -->
        <div class="message-header">
            <h3 class="mb-0"><i class="bi bi-envelope-fill"></i> 쪽지함</h3>
            <a href="${pageContext.request.contextPath}/message/write" class="btn btn-write">
                <i class="bi bi-pencil-square"></i> 쪽지 쓰기
            </a>
        </div>

        <!-- 탭 메뉴 -->
        <div class="message-tabs">
            <button class="message-tab" onclick="location.href='${pageContext.request.contextPath}/message/messageBox'">
                <i class="bi bi-inbox-fill"></i> 받은 쪽지함
            </button>
            <button class="message-tab" onclick="location.href='${pageContext.request.contextPath}/message/messageBoxSent'">
                <i class="bi bi-send-fill"></i> 보낸 쪽지함
            </button>
            <button class="message-tab active" onclick="location.href='${pageContext.request.contextPath}/message/messageBoxTrash'">
                <i class="bi bi-trash-fill"></i> 휴지통
            </button>
        </div>

        <!-- 메인 컨텐츠 -->
        <div class="message-content">
            <!-- 알림 메시지 -->
            <c:if test="${not empty alertMsg}">
                <div class="alert alert-success alert-dismissible fade show">
                    ${alertMsg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- 검색 필터 -->
            <div class="card mb-3">
                <div class="card-body">
                    <form method="get">
                        <div class="row g-2">
                            <div class="col-md-3">
                                <input type="date" name="startDate" class="form-control form-control-sm" placeholder="시작일">
                            </div>
                            <div class="col-auto">
                                <span>~</span>
                            </div>
                            <div class="col-md-3">
                                <input type="date" name="endDate" class="form-control form-control-sm" placeholder="종료일">
                            </div>
                            <div class="col-md-4">
                                <input type="text" name="keyword" class="form-control form-control-sm" placeholder="제목 검색">
                            </div>
                            <div class="col-md-1">
                                <button type="submit" class="btn btn-primary btn-sm w-100">
                                    <i class="bi bi-search"></i>
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- 쪽지 목록 -->
            <form id="restoreForm" method="post" action="${pageContext.request.contextPath}/message/restore">
                <div class="mb-2 d-flex gap-2">
                    <button type="button" class="btn btn-sm btn-success" onclick="restoreSelected()">
                        <i class="bi bi-arrow-counterclockwise"></i> 선택 복구
                    </button>
                    <button type="button" class="btn btn-sm btn-danger" onclick="permanentDelete()">
                        <i class="bi bi-x-circle"></i> 영구 삭제
                    </button>
                </div>

                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th style="width: 50px;">
                                    <input type="checkbox" id="checkAll" class="form-check-input" onclick="toggleAll(this)">
                                </th>
                                <th style="width: 150px;">발신자</th>
                                <th style="width: 150px;">수신자</th>
                                <th>제목</th>
                                <th style="width: 150px;">삭제일</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty list}">
                                    <tr>
                                        <td colspan="5" class="text-center py-5 text-muted">
                                            <i class="bi bi-trash" style="font-size: 3rem; opacity: 0.3;"></i>
                                            <p class="mt-3">휴지통이 비어있습니다.</p>
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="msg" items="${list}">
                                        <tr class="message-row"
                                            onclick="location.href='${pageContext.request.contextPath}/message/detail?msgNo=${msg.msgNo}'">
                                            <td onclick="event.stopPropagation()">
                                                <input type="checkbox" name="msgNoList" value="${msg.msgNo}" class="form-check-input">
                                            </td>
                                            <td>${msg.senderNick}</td>
                                            <td>${msg.receiverNick}</td>
                                            <td>${msg.msgTitle}</td>
                                            <td class="text-muted">${msg.msgDate}</td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </form>

            <!-- 페이징 -->
            <c:if test="${not empty pageInfo}">
                <nav class="mt-4">
                    <ul class="pagination justify-content-center">
                        <li class="page-item ${pageInfo.currentPage == 1 ? 'disabled' : ''}">
                            <a class="page-link" href="?cpage=${pageInfo.currentPage - 1}">이전</a>
                        </li>
                        <c:forEach var="i" begin="${pageInfo.startPage}" end="${pageInfo.endPage}">
                            <li class="page-item ${i == pageInfo.currentPage ? 'active' : ''}">
                                <a class="page-link" href="?cpage=${i}">${i}</a>
                            </li>
                        </c:forEach>
                        <li class="page-item ${pageInfo.currentPage == pageInfo.maxPage ? 'disabled' : ''}">
                            <a class="page-link" href="?cpage=${pageInfo.currentPage + 1}">다음</a>
                        </li>
                    </ul>
                </nav>
            </c:if>
        </div>
    </div>

    <script>
        function toggleAll(source) {
            const checkboxes = document.querySelectorAll('input[name="msgNoList"]');
            checkboxes.forEach(cb => cb.checked = source.checked);
        }

        function restoreSelected() {
            const checked = document.querySelectorAll('input[name="msgNoList"]:checked');
            if (checked.length === 0) {
                alert('복구할 쪽지를 선택해주세요.');
                return;
            }
            if (confirm(`선택한 ${checked.length}개의 쪽지를 복구하시겠습니까?`)) {
                document.getElementById('restoreForm').action = '${pageContext.request.contextPath}/message/restore';
                document.getElementById('restoreForm').submit();
            }
        }

        function permanentDelete() {
            const checked = document.querySelectorAll('input[name="msgNoList"]:checked');
            if (checked.length === 0) {
                alert('영구 삭제할 쪽지를 선택해주세요.');
                return;
            }
            if (confirm(`⚠️ 선택한 ${checked.length}개의 쪽지를 영구 삭제하시겠습니까?\n이 작업은 되돌릴 수 없습니다.`)) {
                document.getElementById('restoreForm').action = '${pageContext.request.contextPath}/message/permanentDelete';
                document.getElementById('restoreForm').submit();
            }
        }
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>