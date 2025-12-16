<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 공지사항 상세</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
    /* 게시판 공통 스타일: studyDetailView와 동일한 변수 컨셉 */
    :root {
        --color-primary: #A094F2;
        --color-secondary: #BFA07A;
        --board-bg: #FFFFFF;
        --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }
    
    body { 
        background-color: #F2F2F2;
    }
    
    .board-container {
        padding-top: 50px;
        padding-bottom: 50px;
        max-width: 900px;
        margin: auto;
    }
    
    .detail-card {
        background-color: var(--board-bg);
        border-radius: 10px;
        box-shadow: var(--board-shadow);
        padding: 30px;
    }
    
    /* 제목 영역 */
    .detail-title {
        border-bottom: 2px solid #eee;
        padding-bottom: 15px;
        margin-bottom: 20px;
    }
    
    .detail-title h2 {
        margin: 0;
        padding: 0;
        font-size: 1.5rem;
        font-weight: 700;
        color: #333;
    }
    
    /* 공지 배지 */
    .notice-badge {
        display: inline-block;
        padding: 0.35em 0.8em;
        font-size: 1.05rem;
        font-weight: 600;
        line-height: 1;
        white-space: nowrap;
        border-radius: 50rem;
        background-color: var(--color-primary);
        color: #FFFFFF;
        margin-right: 10px;
    }
    
    /* 정보 영역 */
    .detail-info {
        font-size: 0.9em;
        color: #6c757d;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #f0f0f0;
        padding-bottom: 15px;
        margin-bottom: 20px;
    }
    
    /* 내용 영역 */
    .detail-content {
        min-height: 300px;
        padding: 30px 20px;
        line-height: 1.8;
        color: #333;
        white-space: pre-wrap;
        margin-bottom: 0 !important;
    }
    
    .detail-content > * {
        margin-bottom: 0 !important; 
        padding-bottom: 0; 
    }
    
    /* 액션 버튼 영역 스타일 */
    .btn-actions {
        margin-top: 30px;
        display: flex;
        justify-content: flex-end;
        gap: 10px;
    }
    
    /* 커스텀 버튼 스타일 */
    .btn-secondary-custom {
        background-color: #6c757d;
        color: white;
        border: none;
        padding: 0.5rem 1.25rem;
        border-radius: 0.5rem;
        font-weight: 600;
        transition: background-color 0.2s ease;
    }
    .btn-secondary-custom:hover { background-color: #5a6268; }
    
    .btn-warning-custom {
        background-color: #ffc107;	
        color: #212529;	
        border: none;
        padding: 0.5rem 1.25rem;
        border-radius: 0.5rem;
        font-weight: 600;
        transition: background-color 0.2s ease;
        text-decoration: none;
    }
    .btn-warning-custom:hover { background-color: #e0a800; }

    .btn-danger-custom {
        background-color: #dc3545;	
        color: white;
        border: none;
        padding: 0.5rem 1.25rem;
        border-radius: 0.5rem;
        font-weight: 600;
        transition: background-color 0.2s ease;
    }
    .btn-danger-custom:hover { background-color: #c82333; }
</style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp" />
    
    <div class="container-fluid board-container">
        <div class="detail-card">
        
            <%-- 1. 상세조회 제목 부분 --%>
            <div class="detail-title">
                <h2 class="text-break">
                    <span class="notice-badge">📢 공지</span>
                    ${ notice.noticeTitle }
                </h2>
            </div>
            
            <%-- 상세 정보 (작성일, 조회수) --%>
            <div class="detail-info">
                <div>
                    <span>작성일: ${ notice.noticeCreateDate }</span>
                </div>
                <div>
                    <span><i class="fa-regular fa-eye"></i> ${ notice.noticeView }</span>
                </div>
            </div>
            
            <%-- 게시글 내용 --%>
            <div class="detail-content">${ notice.noticeContent }</div>
            
            <%-- 액션 버튼 --%>
            <div class="btn-actions">
                <%-- 관리자만 수정/삭제 버튼 노출 --%>
                <c:if test="${ isAdmin }">
                    <a href="edit?noticeNo=${ notice.noticeNo }" class="btn-warning-custom btn-update">수정</a>
                    <button type="button" class="btn-danger-custom btn-delete" onclick="deleteNotice();">삭제</button>
                </c:if>
                <button type="button" class="btn-secondary-custom" onclick="location.href='list';">목록으로</button>
            </div>
        </div>
    </div>
    
    <jsp:include page="../common/footer.jsp" />
    
    <script>
        // 공지사항 삭제 함수
        function deleteNotice() {
            if (confirm('정말로 이 공지사항을 삭제하시겠습니까?')) {
                // 삭제 요청
                fetch('${pageContext.request.contextPath}/notice/delete', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        noticeNo: ${notice.noticeNo}
                    })
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('공지사항이 삭제되었습니다.');
                        location.href = '${pageContext.request.contextPath}/notice/list';
                    } else {
                        alert('삭제에 실패했습니다.');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('서버 오류가 발생했습니다.');
                });
            }
        }
    </script>
</body>
</html>