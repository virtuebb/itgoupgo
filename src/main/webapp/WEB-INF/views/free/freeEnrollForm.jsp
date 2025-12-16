<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IT GO UP GO - 자유 게시판 등록</title>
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

        /* 등록 버튼 스타일 */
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
    </style>
</head>
<body>
    <c:import url="../common/menubar.jsp"/>
    
    <div class="container-fluid board-container">
        <div class="insert-card">
            
            <h2 class="text-center mb-4" style="color: var(--color-primary); font-weight: bold;">
                자유 게시판 글쓰기
            </h2>
            
            <form action="insert" method="post" autocomplete="off">
                
                <%-- 제목 --%>
                <div class="mb-3">
                    <label for="freeTitle" class="form-label fw-bold">제목 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="freeTitle" name="freeTitle" 
                           placeholder="제목을 입력해주세요" required maxlength="80">
                </div>

                <%-- 내용 --%>
                <div class="mb-3">
                    <label for="freeContent" class="form-label fw-bold">내용 <span class="text-danger">*</span></label>
                    <textarea class="form-control" id="freeContent" name="freeContent" rows="15" 
                              placeholder="내용을 입력해주세요" required maxlength="2000"></textarea>
                </div>
                
                <%-- 액션 버튼 --%>
                <div class="d-flex justify-content-center mt-4">
                    <button type="submit" class="btn btn-primary-custom me-2">등록하기</button>
                    <button type="button" class="btn btn-secondary" onclick="history.back();">취소</button>
                </div>
            </form>
        </div>
    </div>
    
    <c:import url="../common/footer.jsp"/>
</body>
</html>