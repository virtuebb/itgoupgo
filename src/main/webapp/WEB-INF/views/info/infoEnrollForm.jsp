<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT GO UP GO - 정보나눔 <c:out value="${ not empty iBbs ? '수정' : '등록' }" /></title>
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

/* 파일 입력창 숨기기 및 커스텀 버튼 스타일 */
.custom-file-upload {
    display: inline-block;
    cursor: pointer;
    background-color: #f8f9fa;
    color: #495057;
    border: 1px solid #ced4da;
    border-radius: .25rem;
    padding: .375rem .75rem;
    transition: all .2s;
}

.custom-file-upload:hover {
    background-color: #e2e6ea;
}

#file-input {
    display: none;
}

#file-list-area {
    margin-top: 10px;
    font-size: 0.9em;
}

.file-list-item {
    padding: 5px 0;
    border-bottom: 1px dashed #eee;
}

/* 수정 폼에서 기존 파일 목록 스타일 */
.del-file-list-area {
    margin-bottom: 15px;
    padding: 10px;
    border: 1px solid #e9ecef;
    background-color: #f8f9fa;
    border-radius: 5px;
}
.del-file-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 3px 0;
}
.del-file-item input[type="checkbox"] {
    /* 기존 margin-left를 10px에서 20px로 늘려 파일명과의 간격 확보 */
    margin-left: 20px; 
    /* 체크박스와 '삭제' 레이블(오른쪽) 간격 추가 */
    margin-right: 8px;
}
</style>
</head>
<body>

    <jsp:include page="../common/menubar.jsp"/>

    <div class="container board-container">
        
        <div class="insert-card">
            
           	<%-- 🌟 수정: h3 태그를 h2로 변경하고 중앙 정렬 스타일 추가 (studyEnrollForm.jsp와 동일) --%>
            <h2 class="text-center mb-4" style="color: var(--color-primary); font-weight: bold;">
                정보나눔 게시글 <c:out value="${ not empty iBbs ? '수정' : '등록' }" />
            </h2>
            
   
            <c:url var="formAction" value="${ not empty iBbs ? 'update' : 'insert' }"/>
			<form id="infoInsertForm" action="${ formAction }" method="post" enctype="multipart/form-data">
                
                <%-- 수정 모드 시 infoNo hidden , memberNo hidden(얘 때문에 수정이 안됐었음) 필드 추가 --%>
                <c:if test="${ not empty iBbs }">
			        <input type="hidden" name="infoNo" value="${ iBbs.infoNo }">
			        <input type="hidden" name="memberNo" value="${ iBbs.memberNo }">
			    </c:if>
			    
                <div class="mb-3">
                    <label for="infoCategory" class="form-label fw-bold">카테고리 <span class="text-danger">*</span></label>
				    <select class="form-select" id="infoCategory" name="infoCategory" required>
				        <option value="">카테고리를 선택하세요</option>
				        <%-- 카테고리 선택 값 채우기 --%>
				        <option value="BOOTCAMP" <c:if test="${ iBbs.infoCategory eq 'BOOTCAMP' }">selected</c:if>>🎓 개발자 교육/부트캠프</option>
				        <option value="TECH_TREND" <c:if test="${ iBbs.infoCategory eq 'TECH_TREND' }">selected</c:if>>🚀 핵심 기술 트렌드</option>
				        <option value="KNOWHOW" <c:if test="${ iBbs.infoCategory eq 'KNOWHOW' }">selected</c:if>>🛠️ 실무 개발 노하우</option>
				        <option value="RESOURCES" <c:if test="${ iBbs.infoCategory eq 'RESOURCES' }">selected</c:if>>📚 추천 자료 & 학습</option>
				        <option value="EVENT" <c:if test="${ iBbs.infoCategory eq 'EVENT' }">selected</c:if>>📢 개발자 행사 & 모임</option>
				        <option value="CAREER" <c:if test="${ iBbs.infoCategory eq 'CAREER' }">selected</c:if>>💼 채용/커리어 인사이트</option>
				    </select>
            
                </div>

                <div class="mb-3">
                    <label for="infoTitle" class="form-label">제목 <span class="text-danger">*</span></label>
                    <%-- 제목 값 채우기 --%>
                    <input type="text" class="form-control" id="infoTitle" name="infoTitle" 
                        value="${ not empty iBbs ? iBbs.infoTitle : '' }" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label for="infoContent" class="form-label">내용 <span class="text-danger">*</span></label>
                    <%-- 내용 값 채우기 --%>
                    <textarea class="form-control" id="infoContent" name="infoContent" rows="15" required>${ not empty iBbs ? iBbs.infoContent : '' }</textarea>
                </div>
                
                <%-- 수정 모드 시 기존 파일 목록 및 삭제 체크박스 표시 --%>
                <c:if test="${ not empty iBbs and not empty iBbs.fileList }">
                    <div class="mb-3 del-file-list-area">
                        <label class="form-label">기존 첨부 파일 (삭제 선택)</label>
                        <c:forEach var="file" items="${ iBbs.fileList }">
                            <div class="del-file-item">
                                <span><i class="fa-regular fa-file me-2"></i> ${ file.originName }</span>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="checkbox" name="delFileNo" 
                                           id="delFile${ file.fileNo }" value="${ file.fileNo }">
                                    <label class="form-check-label" for="delFile${ file.fileNo }">삭제</label>
                                </div>
                            </div>
                        </c:forEach>
                        <p class="text-muted mt-2" style="font-size:0.8em;">※ 새로 파일을 추가하거나 삭제 체크를 할 수 있습니다.</p>
                    </div>
                </c:if>

                <div class="mb-3">
                    <label for="file-input" class="form-label">첨부 파일 <c:if test="${ not empty iBbs }">(새 파일 추가)</c:if></label>
                    <div class="d-flex align-items-center">
                        <%-- name을 upFile로 변경 (Controller에서 upFileList로 받기 위함) --%>
                        <input type="file" id="file-input" name="upFileList" multiple accept="image/*, .pdf, .zip">
                        
                        <label for="file-input" class="custom-file-upload">
                            <i class="fa-solid fa-upload me-2"></i> 파일 선택
                        </label>
                        <span class="ms-3 text-muted" style="font-size:0.85em;">최대 5개의 파일 첨부 가능 (한번에 선택하셔야 합니다. 잘못 등록하셨으면 재첨부 바랍니다) ex. ctrl+클릭, 드래그 등</span>
                    </div>
                    
                    <c:if test="${ fileLimitError eq true }">
                        <%-- alert-danger는 부트스트랩 또는 CSS에 정의된 빨간색 경고 박스 스타일입니다. --%>
                        <div class="alert alert-danger" role="alert" style="margin-top: 10px; padding: 10px;">
                            <i class="fa-solid fa-triangle-exclamation"></i>
                            <strong>파일 첨부 오류:</strong> 기존 파일을 포함하여 **최대 5개**의 파일까지만 첨부 가능합니다. 파일 개수를 확인해주세요.
                        </div>
                    </c:if>
                    
                    <div id="file-limit-message" class="text-danger mt-1" style="font-size: 0.9em;"></div>
                    
                    <%-- 새로 첨부한 파일 목록을 표시하는 영역 --%>
                    <div id="file-list-area">
                    </div>
                </div>

                <div class="d-flex justify-content-center mt-4">
                    <%-- 🌟 버튼 클래스 변경 --%>
                    <button type="submit" class="btn-primary-custom btn-lg me-3">
                        <c:out value="${ not empty iBbs ? '수정 완료' : '등록' }" />
                    </button>
                    <button type="button" class="btn-secondary-custom btn-lg" onclick="history.back();">취소</button>
                </div>
            </form>
            
        </div>
        
    </div>

    <jsp:include page="../common/footer.jsp"/>
    
    <%-- 기존 스크립트 로직 --%>
    <script>
	    $(function() {
	        const $fileInput = $("#file-input");
	        const $fileListArea = $("#file-list-area");
	     	// 🌟 [수정] 인라인 메시지 영역 ID를 정확히 가져오는지 확인
	        const $fileLimitMessage = $("#file-limit-message");
	        const MAX_FILES = 5; // 최대 파일 개수 설정
	
	        // 1. 파일 선택 시 목록 동적 표시 (Alert 제거 완료)
	        $fileInput.on("change", function(e) {
	            // 기존 목록 초기화 (이것 때문에 다중 첨부가 안되는 것 처럼 보였음)
	            // 기존에도 한번에 선택하면 여러개 등록할 수 있었던 것.
	            // $fileListArea.empty();
	            
	            const files = e.target.files;
	            
	         	// 🌟 [수정] 파일 변경 시 메시지 영역을 먼저 비웁니다.
	            $fileLimitMessage.text('');
	            $fileListArea.empty(); // 목록 UI도 비웁니다.
	            
	            // 🌟 [수정] 파일 개수 초과 시 Alert 대신 파일 선택 초기화
	            /*
	            if (files.length > MAX_FILES) {
	            		// 1. 인라인 경고 메시지 출력
	                $fileLimitMessage.text('파일은 최대 ' + MAX_FILES + '개까지만 첨부할 수 있습니다.'); 
	                
	                // 2. 파일 선택 초기화
	                $fileInput.val(''); 
	                
	                return;
	            }
	            */
	            if (files.length > 0) {
		            	for (let i = 0; i < files.length; i++) {
		                    const file = files[i];
		                    const fileSizeMB = (file.size / 1024 / 1024).toFixed(2);
		                    
		                    const listItem = $(
		                        '<div class="file-list-item d-flex justify-content-between align-items-center">' +
		                            '<span><i class="fa-regular fa-file me-2"></i>' + file.name + '</span>' +
		                            '<span>' + fileSizeMB + ' MB</span>' +
		                        '</div>'
		                    );
		                    $fileListArea.append(listItem);
		            	}
		    		}
	        });
	
	        // 2. 폼 제출 유효성 검사 (Alert 제거 완료)
	        $("#infoInsertForm").on("submit", function(e) {
	            const category = $("#infoCategory").val();
	            if (category === "") {
	                // alert("카테고리를 선택해주세요."); // 🌟 [수정] Alert 제거
	                e.preventDefault();
	                return false;
	            }
	        });
	        
	        const alertMsg = "${ alertMsg }";
            const fileLimitError = "${ fileLimitError }";
            
            // 팝업 조건: 
            // 1. alertMsg 내용이 있고
            // 2. 파일 오류 플래그가 없으며 (빨간 박스가 뜨지 않을 때만)
            // 3. 메시지에 '로그인', '성공', '회원가입' 같은 문자열이 포함되어 있지 않을 때 (로그인 성공 메시지 필터링)
            if (alertMsg.trim().length > 0 && fileLimitError !== 'true' && !alertMsg.includes('로그인') && !alertMsg.includes('성공') && !alertMsg.includes('회원가입')) {
                alert(alertMsg);
            }
	        // 3. 기존 파일 삭제 체크박스 처리 로직 (HTML의 체크박스로 이미 처리됨)
	        // 별도의 JS 처리는 필요 없으며, 체크된 delFileNo가 Controller로 배열로 넘어갑니다.
	        
	        // 4. Controller에서 넘어온 Alert 메시지 출력 로직 제거 (만약 있다면 제거)
	        /*
	        <c:if test="${ not empty alertMsg }">
	            alert("${ alertMsg }");
	        </c:if>
	        */
	    });
    </script>
</body>
</html>