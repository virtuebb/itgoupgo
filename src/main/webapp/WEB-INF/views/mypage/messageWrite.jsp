<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>✉️ 쪽지 쓰기</title>
    <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            font-family: 'Noto Sans KR', sans-serif;
            background-color: #f8f9fa;
        }
        .message-container {
            max-width: 800px;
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
        .message-content {
            padding: 2rem;
        }
        .form-label {
            font-weight: 600;
            color: #495057;
        }
        .btn-send {
            background: linear-gradient(135deg, #A094F2 0%, #8B7FE8 100%);
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            font-weight: bold;
        }
        .btn-send:hover {
            background: linear-gradient(135deg, #8B7FE8 0%, #7A6ED7 100%);
            color: white;
        }
    </style>
</head>
<body>
    <div class="message-container">
        <!-- 헤더 -->
        <div class="message-header">
            <h3 class="mb-0"><i class="bi bi-pencil-square"></i> 쪽지 쓰기</h3>
        </div>

        <!-- 메인 컨텐츠 -->
        <div class="message-content">
            <form method="post" action="${pageContext.request.contextPath}/message/send" onsubmit="return validateForm()">
                
                <!-- 수신자 -->
                <div class="mb-3">
                    <label for="receiverNick" class="form-label">
                        <i class="bi bi-person-fill"></i> 수신자 닉네임
                    </label>
                    <input type="text" 
                           class="form-control" 
                           id="receiverNick" 
                           name="receiverNick" 
                           value="${receiverNick}"
                           placeholder="수신자의 닉네임을 입력하세요"
                           required>
                    <small class="text-muted">수신자의 닉네임을 정확히 입력해주세요.</small>
                </div>

                <!-- 제목 -->
                <div class="mb-3">
                    <label for="msgTitle" class="form-label">
                        <i class="bi bi-file-text"></i> 제목
                    </label>
                    <input type="text" 
                           class="form-control" 
                           id="msgTitle" 
                           name="msgTitle" 
                           placeholder="제목을 입력하세요"
                           maxlength="100"
                           required>
                </div>

                <!-- 내용 -->
                <div class="mb-4">
                    <label for="msgContent" class="form-label">
                        <i class="bi bi-card-text"></i> 내용
                    </label>
                    <textarea class="form-control" 
                              id="msgContent" 
                              name="msgContent" 
                              rows="10" 
                              placeholder="내용을 입력하세요"
                              required></textarea>
                    <div class="form-text">
                        <span id="charCount">0</span> / 2000자
                    </div>
                </div>

                <!-- 버튼 -->
                <div class="d-flex gap-2 justify-content-end">
                    <button type="button" class="btn btn-secondary" onclick="history.back()">
                        <i class="bi bi-x-circle"></i> 취소
                    </button>
                    <button type="submit" class="btn btn-send">
                        <i class="bi bi-send-fill"></i> 전송
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // 글자 수 카운트
        const msgContent = document.getElementById('msgContent');
        const charCount = document.getElementById('charCount');
        
        msgContent.addEventListener('input', function() {
            const length = this.value.length;
            charCount.textContent = length;
            
            if (length > 2000) {
                this.value = this.value.substring(0, 2000);
                charCount.textContent = 2000;
                alert('내용은 최대 2000자까지 입력 가능합니다.');
            }
        });

        // 폼 유효성 검사
        function validateForm() {
            const receiverNick = document.getElementById('receiverNick').value.trim();
            const msgTitle = document.getElementById('msgTitle').value.trim();
            const msgContent = document.getElementById('msgContent').value.trim();

            if (!receiverNick) {
                alert('수신자 닉네임을 입력해주세요.');
                return false;
            }

            if (!msgTitle) {
                alert('제목을 입력해주세요.');
                return false;
            }

            if (!msgContent) {
                alert('내용을 입력해주세요.');
                return false;
            }

            return confirm('쪽지를 전송하시겠습니까?');
        }
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>