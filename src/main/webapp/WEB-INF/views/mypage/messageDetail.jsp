<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>📧 쪽지 상세보기</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            font-family: 'Noto Sans KR', sans-serif;
            background-color: #f8f9fa;
        }
        .message-container {
            max-width: 900px;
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
        }
        .message-info {
            background-color: #f8f9fa;
            padding: 1.5rem;
            border-bottom: 2px solid #e9ecef;
        }
        .message-info-row {
            display: flex;
            margin-bottom: 1rem;
            align-items: center;
        }
        .message-info-row:last-child {
            margin-bottom: 0;
        }
        .message-info-label {
            font-weight: 600;
            color: #6c757d;
            min-width: 100px;
        }
        .message-info-value {
            color: #495057;
        }
        .message-content {
            padding: 2rem;
            min-height: 300px;
            white-space: pre-wrap;
            word-break: break-word;
        }
        .message-actions {
            padding: 1.5rem 2rem;
            background-color: #f8f9fa;
            border-top: 2px solid #e9ecef;
            display: flex;
            gap: 0.5rem;
            justify-content: space-between;
        }
        .btn-reply {
            background: linear-gradient(135deg, #A094F2 0%, #8B7FE8 100%);
            color: white;
            border: none;
        }
        .btn-reply:hover {
            background: linear-gradient(135deg, #8B7FE8 0%, #7A6ED7 100%);
            color: white;
        }
    </style>
</head>
<body>
    <div class="message-container">
        <!-- 헤더 -->
        <div class="message-header">
            <h3 class="mb-0"><i class="bi bi-envelope-open-fill"></i> 쪽지 상세보기</h3>
        </div>

        <!-- 쪽지 정보 -->
        <div class="message-info">
            <div class="message-info-row">
                <div class="message-info-label">
                    <i class="bi bi-person-fill"></i> 발신자
                </div>
                <div class="message-info-value">
                    ${msg.senderNick}
                </div>
            </div>
            <div class="message-info-row">
                <div class="message-info-label">
                    <i class="bi bi-person"></i> 수신자
                </div>
                <div class="message-info-value">
                    ${msg.receiverNick}
                </div>
            </div>
            <div class="message-info-row">
                <div class="message-info-label">
                    <i class="bi bi-calendar"></i> 발신일
                </div>
                <div class="message-info-value">
                    <fmt:formatDate value="${msg.msgDate}" pattern="yyyy-MM-dd HH:mm:ss"/>
                </div>
            </div>
            <c:if test="${not empty msg.msgReadDate}">
                <div class="message-info-row">
                    <div class="message-info-label">
                        <i class="bi bi-eye"></i> 읽은 시간
                    </div>
                    <div class="message-info-value text-success">
                        <fmt:formatDate value="${msg.msgReadDate}" pattern="yyyy-MM-dd HH:mm:ss"/>
                    </div>
                </div>
            </c:if>
            <div class="message-info-row">
                <div class="message-info-label">
                    <i class="bi bi-file-text"></i> 제목
                </div>
                <div class="message-info-value">
                    <strong>${msg.msgTitle}</strong>
                </div>
            </div>
        </div>

        <!-- 쪽지 내용 -->
        <div class="message-content">
            ${msg.msgContent}
        </div>

        <!-- 액션 버튼 -->
        <div class="message-actions">
            <div>
                <button type="button" class="btn btn-secondary" onclick="history.back()">
                    <i class="bi bi-arrow-left"></i> 목록으로
                </button>
            </div>
            <div class="d-flex gap-2">
                <!-- 받은 쪽지인 경우 답장 버튼 표시 -->
                <c:if test="${msg.receiver == sessionScope.loginUser.memberNo}">
                    <button type="button" class="btn btn-reply" onclick="location.href='${pageContext.request.contextPath}/message/write?receiverNick=${msg.senderNick}'">
                        <i class="bi bi-reply-fill"></i> 답장
                    </button>
                </c:if>
                
                <!-- 삭제 버튼 -->
                <form method="post" action="${pageContext.request.contextPath}/message/delete" style="display: inline;">
                    <input type="hidden" name="msgNo" value="${msg.msgNo}">
                    <input type="hidden" name="from" value="${msg.receiver == sessionScope.loginUser.memberNo ? 'inbox' : 'sent'}">
                    <button type="submit" class="btn btn-danger" onclick="return confirm('이 쪽지를 삭제하시겠습니까?')">
                        <i class="bi bi-trash"></i> 삭제
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>