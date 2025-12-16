<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 자유게시판 수정</title>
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
    max-width: 900px;
    margin: auto;
}

.insert-card {
    background-color: var(--board-bg);
    border-radius: 10px;
    box-shadow: var(--board-shadow);
    padding: 30px;
}

.form-label {
    font-weight: bold;
    color: #555;
}

/* ================================================= */
/* 🌟 추가: studyEnrollForm.jsp의 폼 요소 디자인 통일 스타일 🌟 */
.form-control, .form-select {
    border-radius: 0.5rem;
    padding: 0.6rem 0.75rem;
    box-shadow: none;
}

.form-control:focus, .form-select:focus {
    border-color: var(--color-primary);
    box-shadow: 0 0 0 0.15rem rgba(160, 148, 242, 0.25);
}

/* ================================================= */
/* BUTTONS: infoListView.jsp의 컨셉을 따름 */
/* ================================================= */

/* 1. 메인 액션 버튼 (등록/수정 완료) - btn-primary-custom */
.btn-primary-custom {
    background-color: var(--color-primary);
    color: #FFFFFF;
    border: none;
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease, transform 0.2s ease;
}

.btn-primary-custom:hover {
    background-color: #8F84E0; 
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.4);
}

/* 2. 보조/취소 버튼 (취소) - btn-secondary-custom */
.btn-secondary-custom {
    background-color: #6c757d;
    color: white;
    border: none;
    padding: 0.5rem 1.25rem;
    border-radius: 0.5rem;
    font-weight: 600;
    transition: background-color 0.2s ease;
}
.btn-secondary-custom:hover {
    background-color: #5a6268;
}
</style>
</head>
<body>

    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        
        <div class="insert-card">
            
           	<%-- 🌟 수정: h3 태그를 h2로 변경하고 중앙 정렬 스타일 추가 (studyEnrollForm.jsp와 동일) --%>
            <h2 class="text-center mb-4" style="color: var(--color-primary); font-weight: bold;">
                자유게시판 게시글 수정
            </h2>
            
   
            <c:url var="formAction" value="update"/>
			<form id="freeUpdateForm" action="${ formAction }" method="post">
                
                <%-- 수정 모드 시 freeNo hidden , memberNo hidden 필드 추가 --%>
                <input type="hidden" name="freeNo" value="${ fb.freeNo }">
                <input type="hidden" name="memberNo" value="${ fb.memberNo }">
			    
                <div class="mb-3">
                    <label for="freeTitle" class="form-label fw-bold">제목 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="freeTitle" name="freeTitle" 
                        value="${ fb.freeTitle }" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label for="freeContent" class="form-label fw-bold">내용 <span class="text-danger">*</span></label>
                    <textarea class="form-control" id="freeContent" name="freeContent" rows="15" required>${ fb.freeContent }</textarea>
                </div>

                <div class="d-flex justify-content-center mt-4">
                    <%-- 🌟 버튼 클래스 변경 --%>
                    <button type="submit" class="btn-primary-custom btn-lg me-3">
                        수정 완료
                    </button>
                    <button type="button" class="btn-secondary-custom btn-lg" onclick="history.back();">취소</button>
                </div>
            </form>
            
        </div>
        
    </div>

    <jsp:include page="../common/footer.jsp"/>
    
</body>
</html>