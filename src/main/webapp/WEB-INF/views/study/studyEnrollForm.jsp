<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 스터디 모집 <c:out value="${ not empty sBbs ? '수정' : '등록' }" /></title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
/* 게시판 공통 스타일: infoListView의 변수 컨셉을 따름 */
:root {
    --color-primary: #A094F2;
    --board-bg: #FFFFFF;
    --board-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

body { background-color: #F2F2F2;
}

.board-container {
    padding-top: 50px;
    padding-bottom: 50px;
    max-width: 900px; /* infoEnrollForm.jsp와 동일하게 800px 유지 */
    margin: auto;
}

.insert-card {
    background-color: var(--board-bg);
    border-radius: 10px;
    box-shadow: var(--board-shadow);
    padding: 30px;
}

/* 🌟 등록/수정 버튼 스타일 (infoListView의 커스텀 primary 스타일 적용) 🌟 */
.btn-primary-custom {
    /* 배경색과 텍스트 색상을 !important로 강제 */
    background-color: var(--color-primary) !important; 
    color: #FFFFFF !important;
    
    /* Bootstrap의 기본 border를 재정의하고 !important로 강제 */
    border-color: var(--color-primary) !important; 
    border-width: 1px !important; 
    
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0 !important; /* 호버 색상도 강제 */
    border-color: #8F84E0 !important; /* 호버 시 테두리 색상도 강제 */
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
    box-shadow: 0 0 0 0.15rem rgba(160, 148, 242, 0.25); /* Focus Ring */
}
</style>
</head>
<body>
    <jsp:include page="../common/menubar.jsp"/>
	<!-- container-fluid 추가함으로써 좁던 화면 다 쓰게 했음. -->
    <div class="container board-container">
        <div class="insert-card">
            
            <h2 class="text-center mb-4" style="color: var(--color-primary); font-weight: bold;">
                스터디 모집 <c:out value="${ not empty sBbs ? '수정' : '등록' }" />
            </h2>
            
            <%-- 액션: 수정 시에는 update, 등록 시에는 insert --%>
            <form action="<c:out value="${ not empty sBbs ? 'update' : 'insert' }" />" 
                  method="post" id="studyInsertForm">
                
                <%-- 수정 시 필요한 게시글 번호 hidden 필드 --%>
                <c:if test="${ not empty sBbs }">
                    <input type="hidden" name="studyNo" value="${ sBbs.studyNo }">
                </c:if>

                <%-- 카테고리 --%>
                <div class="mb-3">
                    <label for="studyCategory" class="form-label fw-bold">카테고리 <span class="text-danger">*</span></label>
                    <select class="form-select" id="studyCategory" name="studyCategory" required>
                        <option value="">카테고리를 선택하세요</option>
                        
                        <%-- 🌟 최종 합의된 한글/이모지 카테고리 목록 적용 --%>
                        <option value="Frontend" <c:if test="${ sBbs.studyCategory eq 'Frontend' }">selected</c:if>>💻 프론트엔드</option>
                        <option value="Backend" <c:if test="${ sBbs.studyCategory eq 'Backend' }">selected</c:if>>🖥️ 백엔드</option>
                        <option value="Mobile" <c:if test="${ sBbs.studyCategory eq 'Mobile' }">selected</c:if>>📱 모바일</option>
                        <option value="Data Science" <c:if test="${ sBbs.studyCategory eq 'Data Science' }">selected</c:if>>📊 데이터 사이언스</option>
                        <option value="Database/Infra" <c:if test="${ sBbs.studyCategory eq 'Database/Infra' }">selected</c:if>>⚙️ DB/인프라</option>
                        <option value="Algorithm/CS" <c:if test="${ sBbs.studyCategory eq 'Algorithm/CS' }">selected</c:if>>📚 알고리즘/CS</option>
                        <option value="AI" <c:if test="${ sBbs.studyCategory eq 'AI' }">selected</c:if>>🤖 AI (인공지능)</option>
                    </select>
                    <div id="categoryError" class="text-danger small mt-1"></div>
                </div>

                <%-- 제목 --%>
                <div class="mb-3">
                    <label for="studyTitle" class="form-label fw-bold">제목 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="studyTitle" name="studyTitle" 
                           placeholder="[모집 마감일] [기술 스택] 스터디 목표 (간결하게 작성)" required maxlength="100" value="${ sBbs.studyTitle }">
                </div>

                <%-- 내용 --%>
                <div class="mb-3">
                    <label for="studyContent" class="form-label fw-bold">내용 <span class="text-danger">*</span></label>
                    <textarea class="form-control" id="studyContent" name="studyContent" rows="15" 
                              placeholder="💡 스터디 모집글 필수 포함 정보 (아래 양식을 참고하여 작성해 주세요.)

---

1. 스터디 목표 및 주제: (예: 백엔드 개발자 취업을 위한 코딩 테스트 완벽 대비)
2. 진행 기간 및 요일/시간: (예: 2025년 3월부터 6개월간, 매주 토요일 오후 2시)
3. 진행 방식: (온/오프라인, 장소, 사용 툴 - Zoom, Discord, Notion 등)
4. 모집 대상 및 요구사항: (예: 6개월 이상 Java 개발 경험자, 주 15시간 이상 투자 가능자)
5. 벌금/규칙: (예: 지각 5천원, 불참 1만원)
" required>${ sBbs.studyContent }</textarea>
                </div>
                
                <%-- 🌟 infoEnrollForm.jsp와 달리 첨부파일 영역은 제거됨 --%>
                
                <%-- 액션 버튼 --%>
                <div class="d-flex justify-content-center mt-4">
                    <%-- 🌟 버튼 클래스 통일 (연보라색) 🌟 --%>
                    <button type="submit" class="btn btn-primary-custom me-2">
                        <c:out value="${ not empty sBbs ? '수정하기' : '등록하기' }" />
                    </button>
                    <button type="button" class="btn btn-secondary" onclick="history.back();">취소</button>
                </div>
            </form>
        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

    <script>
        $(function() {
	        
	        // 1. 폼 제출 유효성 검사
	        $("#studyInsertForm").on("submit", function(e) {
	            const category = $("#studyCategory").val();
	            let isValid = true;
	            
	            // 카테고리 검사 (infoEnrollForm.jsp와 동일하게 처리)
	            if (category === "" || category === null) {
	                $("#categoryError").text("카테고리를 선택해주세요.");
	                e.preventDefault();
	                return false;
	            } else {
	                $("#categoryError").text("");
	            }
	            
	            if (!isValid) {
	                e.preventDefault();
	                return false;
	            }
	        });
        });
    </script>
</body>
</html>