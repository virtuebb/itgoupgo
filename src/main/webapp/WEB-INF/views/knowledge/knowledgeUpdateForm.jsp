<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 지식인 수정</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
/* 게시판 공통 스타일 */
:root {
    --color-primary: #A094F2;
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

.insert-card {
    background-color: var(--board-bg);
    border-radius: 10px;
    box-shadow: var(--board-shadow);
    padding: 30px;
}

/* 수정 버튼 스타일 */
.btn-primary-custom {
    background-color: var(--color-primary) !important; 
    color: #FFFFFF !important;
    border-color: var(--color-primary) !important; 
    border-width: 1px !important; 
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0 !important;
    border-color: #8F84E0 !important;
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
}

/* 폼 요소 디자인 통일 */
.form-control, .form-select {
    border-radius: 0.5rem;
    padding: 0.6rem 0.75rem;
    box-shadow: none;
}

.form-control:focus, .form-select:focus {
    border-color: var(--color-primary);
    box-shadow: 0 0 0 0.15rem rgba(160, 148, 242, 0.25);
}

.custom-file-input:focus ~ .custom-file-label {
    border-color: var(--color-primary);
    box-shadow: 0 0 0 0.15rem rgba(160, 148, 242, 0.25);
}

/* 현재 파일 정보 표시 */
.current-file-info {
    padding: 10px;
    background-color: #f8f9fa;
    border-radius: 5px;
    margin-bottom: 10px;
}

.current-file-name {
    color: #495057;
    font-size: 14px;
}
</style>
</head>
<body>
<jsp:include page="../common/menubar.jsp" />
    <div class="container board-container">
        <div class="insert-card">
            
            <h2 class="text-center mb-4" style="color: var(--color-primary); font-weight: bold;">
                지식인 게시글 수정
            </h2>
            
            <form action="${pageContext.request.contextPath}/knowledge/update" method="post" enctype="multipart/form-data" id="knowledgeUpdateForm">
                
                <%-- 수정할 게시글 번호 전달 --%>
                <input type="hidden" name="knowledgeNo" value="${ know.knowledgeNo }">
                
                <%-- 카테고리 --%>
                <div class="mb-3">
                    <label for="knowledgeCategory" class="form-label fw-bold">카테고리 <span class="text-danger">*</span></label>
                    <select class="form-select" id="knowledgeCategory" name="knowledgeCategory" required>
                        <option value="">카테고리를 선택하세요</option>
                        <option value="Javascript" ${ know.knowledgeCategory eq 'Javascript' ? 'selected' : '' }>Javascript</option>
                        <option value="Database" ${ know.knowledgeCategory eq 'Database' ? 'selected' : '' }>Database</option>
                        <option value="Network" ${ know.knowledgeCategory eq 'Network' ? 'selected' : '' }>Network</option>
                    </select>
                    <div id="categoryError" class="text-danger small mt-1"></div>
                </div>

                <%-- 제목 --%>
                <div class="mb-3">
                    <label for="knowledgeTitle" class="form-label fw-bold">제목 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="knowledgeTitle" name="knowledgeTitle" 
                           placeholder="제목을 입력해 주세요" required maxlength="100" value="${ know.knowledgeTitle }">
                </div>

                <%-- 내용 --%>
                <div class="mb-3">
                    <label for="knowledgeContent" class="form-label fw-bold">내용 <span class="text-danger">*</span></label>
                    <textarea class="form-control" id="knowledgeContent" name="knowledgeContent" rows="15" 
                              placeholder="공유하고 싶은 지식과 경험을 자세히 작성해 주세요." required>${ know.knowledgeContent }</textarea>
                </div>
                
                <%-- 파일 첨부 --%>
                <div class="mb-3">
                    <label class="form-label fw-bold">파일 첨부 <small class="text-muted">(선택 사항)</small></label>
                    
                    <%-- 기존 파일 정보 표시 --%>
                    <c:if test="${ not empty know.attachment }">
                        <div class="current-file-info">
                            <span class="current-file-name">📎 현재 파일: ${ know.attachment.originName }</span>
                            <input type="hidden" name="attachment.fileNo" value="${ know.attachment.fileNo }">
                        </div>
                    </c:if>
                    
                    <div class="custom-file">
                        <input type="file" class="custom-file-input" id="upfile" name="upfile">
                        <label class="custom-file-label" for="upfile">
                            <c:choose>
                                <c:when test="${ not empty know.attachment }">
                                    새 파일 선택 (기존 파일 대체)
                                </c:when>
                                <c:otherwise>
                                    파일 선택
                                </c:otherwise>
                            </c:choose>
                        </label>
                    </div>
                    
                    <small class="form-text text-muted">
                        최대 10MB까지 첨부 가능합니다. 새 파일을 첨부하지 않으면 기존 파일이 유지됩니다.
                    </small>
                </div>
                
                <%-- 액션 버튼 --%>
                <div class="d-flex justify-content-center mt-4">
                    <button type="submit" class="btn btn-primary-custom me-2">수정하기</button>
                    <button type="button" class="btn btn-secondary" onclick="history.back();">취소</button>
                </div>
            </form>
        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

    <script>
        $(function() {
            // 1. 폼 제출 유효성 검사
            $("#knowledgeUpdateForm").on("submit", function(e) {
                const category = $("#knowledgeCategory").val();
                
                // 카테고리 검사
                if (category === "" || category === null) {
                    $("#categoryError").text("카테고리를 선택해주세요.");
                    e.preventDefault();
                    return false;
                } else {
                    $("#categoryError").text("");
                }
            });
            
            // 2. 파일 선택 시 파일명 표시
            $('#upfile').on('change', function() {
                var fileName = '';
                if ($(this)[0].files.length > 0) {
                    fileName = $(this)[0].files[0].name;
                } else {
                    fileName = '${ not empty know.attachment ? "새 파일 선택 (기존 파일 대체)" : "파일 선택" }';
                }
                $(this).next('.custom-file-label').html(fileName);
            });
        });
    </script>
</body>
</html>