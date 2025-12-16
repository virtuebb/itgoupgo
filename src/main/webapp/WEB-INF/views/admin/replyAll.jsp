<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%--
    replyList: 댓글 목록 (각 Reply 객체에 boardType, boardTitle 등의 추가 정보가 있다고 가정)
    pageInfo: 페이징 정보 (Pagination 객체)
--%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>통합 댓글 관리</title>
	<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link rel="stylesheet" href="<c:url value="/resources/css/adminStyle.css" />">
    <%-- freeBbsManage.jsp에 있던 삭제된 게시글/댓글 스타일 --%>
    <style>
        .deleted-post {
            background-color: #f8f8f8; /* 밝은 회색 배경 */
            color: #999; /* 텍스트 색상을 흐리게 */
        }
        .deleted-post a, .deleted-post .text-danger, .deleted-post .text-secondary {
            color: #999 !important;
        }
    </style>
</head>
<body>

    <header>
        <div class="logo">
	        <a href="<c:url value='/' />">
	            <img src="<c:url value='/resources/images/logo1.PNG' />" width="80">
	        </a>
            관리자 페이지
        </div>
    </header>

    <div class="layout">
        <%-- ✅ 사이드바: 댓글 관리 - 전체 댓글 활성화 (freeBbsManage.jsp 구조 따름) --%>
        <aside class="sidebar">
            <ul>
		        <li><a href="<c:url value="/admin" />">📊 통계</a></li>
		        <li><a href="<c:url value="/admin/member" />">👥 회원 관리</a></li>
		
		        <%-- 게시글 관리 메뉴 활성화 및 열림 상태 유지 --%>
		        <li id="postManageMenu">
		            <a href="javascript:void(0);" onclick="toggleSubmenu('postManageMenu')">📝 게시글 관리</a>
		            <ul class="submenu">
		                <li><a href="<c:url value="/admin/freeBbsManage" />">자유 게시판</a></li>
		                <li><a href="<c:url value="/admin/infoBbsManage" />">정보 공유 게시판</a></li>
		                <li><a href="<c:url value="/admin/itBbsManage" />">IT 뉴스 게시판</a></li>
		                <li><a href="<c:url value="/admin/noticeBbsManage" />">공지사항 게시판</a></li>
		                <li><a href="<c:url value="/admin/studyBbsManage" />">스터디 게시판</a></li>
		                <li><a href="<c:url value="/admin/knowledgeBbsManage" />">지식인 게시판</a></li>
		            </ul>
		        </li>
		
		        <li id="replyManageMenu" class="menu-open">
				    <a href="javascript:void(0);" onclick="toggleSubmenu('replyManageMenu')" class="active">💬 댓글 관리</a>
				    <ul class="submenu">
				        <li><a href="<c:url value="/admin/reply/all"/>" class="${boardType eq 'all' ? 'active' : '' }" >통합 댓글</a></li>
			            <li><a href="<c:url value="/admin/reply/free"/>" class="${boardType eq 'free' ? 'active' : ''}">자유 게시판 댓글</a></li>
			            <li><a href="<c:url value="/admin/reply/info"/>" class="${boardType eq 'info' ? 'active' : ''}">정보 공유 댓글</a></li>
			            <li><a href="<c:url value="/admin/reply/study"/>" class="${boardType eq 'study' ? 'active' : ''}">스터디 댓글</a></li>
			            <li><a href="<c:url value="/admin/reply/knowledge"/>" class="${boardType eq 'knowledge' ? 'active' : ''}">지식인 댓글</a></li>
				    </ul>
				</li>
		    </ul>
        </aside>

        <%-- ✅ main 영역에 replyAll.jsp의 내용을 통합 --%>
        <main>
            <h1>💬 통합 댓글 관리</h1>
            <p>모든 게시판의 댓글을 통합하여 관리할 수 있습니다.</p>

            <%-- 메시지 출력 영역 --%>
            <c:if test="${!empty message}">
                <div class="alert alert-success">
                    ${message}
                </div>
            </c:if>

            <form id="bulkDeleteForm" method="POST" action="<c:url value="/admin/reply/deleteCheck" />" style="display: none;">
                <%-- 현재 페이지 정보는 hidden 필드로 미리 넣어두어 JavaScript에서 추가하지 않도록 함 --%>
                <input type="hidden" name="cp" value="${pageInfo.currentPage}">
                <input type="hidden" name="redirectBoardType" value="all">
            </form>

            <div style="display:flex; justify-content:flex-end; margin-bottom:10px;">
                <button class="btn btn-danger" onclick="confirmBulkDelete()">선택 댓글 일괄 삭제</button>
            </div>

            <table>
                <thead>
                    <tr>
                        <th style="width:5%;"><input type="checkbox" id="selectAllCheckboxComment"></th>
                        <th style="width:8%;">번호</th>
                        <th style="width:8%;">게시판</th>
                        <th style="width:20%;">원본 게시글 (제목/No)</th>
                        <th style="width:30%;">댓글 내용</th>
                        <th style="width:10%;">작성자</th>
                        <th style="width:10%;">작성일</th>
                        <th style="width:9%;">관리</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${!empty replyList}">
                            <c:forEach var="reply" items="${replyList}">
                                <c:set var="isDeleted" value="${reply.replyDeleteStatus == 'Y'}" />
                                <tr class="${isDeleted ? 'deleted-post' : ''}">
                                    <td>
                                        <%-- 🚨 수정: Controller에 전달할 형식을 'boardType:replyNo'로 변경 --%>
                                        <input type="checkbox" class="itemCheckboxComment" name="replyDataList"
                                            value="${reply.boardType}:${reply.replyNo}" ${isDeleted ? 'disabled' : ''}>
                                    </td>
                                    <td>${reply.replyNo}</td>
                                    <td>
                                        <%-- 게시판 타입에 따라 표시되는 이름 --%>
                                        <c:choose>
                                            <c:when test="${reply.boardType == 'free'}">자유</c:when>
                                            <c:when test="${reply.boardType == 'info'}">정보</c:when>
                                            <c:when test="${reply.boardType == 'it'}">IT공유</c:when>
                                            <c:when test="${reply.boardType == 'knowledge'}">지식in</c:when>
                                            <c:when test="${reply.boardType == 'study'}">스터디</c:when>
                                            <c:otherwise>${reply.boardType}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-start">
							    <%-- 원본 게시글로 이동하는 링크 - 게시판별 URL 패턴 통일 --%>
							    <c:choose>
							        <%-- 자유 게시판: /free/detail/{freeNo} --%>
							        <c:when test="${reply.boardType == 'free'}">
							            <a href="<c:url value="/free/detail/${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- 정보공유 게시판: /info/detail?infoNo={infoNo} --%>
							        <c:when test="${reply.boardType == 'info'}">
							            <a href="<c:url value="/info/detail?infoNo=${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- IT뉴스 게시판: /it/detail?no={itNo} --%>
							        <c:when test="${reply.boardType == 'it'}">
							            <a href="<c:url value="/it/detail?no=${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- 지식인 게시판: /knowledge/detail?kno={knowledgeNo} --%>
							        <c:when test="${reply.boardType == 'knowledge'}">
							            <a href="<c:url value="/knowledge/detail?kno=${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- 스터디 게시판: /study/detail?studyNo={studyNo} --%>
							        <c:when test="${reply.boardType == 'study'}">
							            <a href="<c:url value="/study/detail?studyNo=${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- 공지사항 게시판: /notice/detail?noticeNo={noticeNo} --%>
							        <c:when test="${reply.boardType == 'notice'}">
							            <a href="<c:url value="/notice/detail?noticeNo=${reply.boardNo}" />" target="_blank" title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </a>
							        </c:when>
							        
							        <%-- 기타 게시판 (기본값) --%>
							        <c:otherwise>
							            <span title="${reply.boardTitle}">
							                ${fn:length(reply.boardTitle) > 20 ? fn:substring(reply.boardTitle, 0, 20).concat("...") : reply.boardTitle} (${reply.boardNo})
							            </span>
							        </c:otherwise>
							    </c:choose>
							</td>
                                    <td class="text-start">
                                        <c:choose>
                                            <c:when test="${isDeleted}">
                                                <span class="text-danger">❌ [삭제된 댓글입니다]</span>
                                            </c:when>
                                            <c:otherwise>
                                                <%-- 내용이 길 경우 30자만 표시 --%>
                                                ${fn:length(reply.replyContent) > 30 ? fn:substring(reply.replyContent, 0, 30).concat("...") : reply.replyContent}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>                                   
                                    <td>${reply.memberNick}</td>
                                    <td>
                                        <fmt:formatDate value="${reply.replyDate}" pattern="yy.MM.dd HH:mm"/>
                                    </td>
                                    <td class="action-cell">
									    <c:choose>
									        <%-- 삭제 상태(Y)일 때 버튼 대신 "삭제됨" 표시 --%>
									        <c:when test="${isDeleted}">
									            <span class="text-secondary">삭제됨</span>
									        </c:when>
									        
									        <%-- 삭제 상태(N)이고 replyNo가 유효할 때만 "삭제" 버튼 표시 --%>
									        <c:when test="${not empty reply.replyNo and reply.replyNo != 0}">
									            <button type="button"
									                onclick="confirmSingleDelete('${reply.boardType}', '${reply.replyNo}', ${pageInfo.currentPage})"
									                class="btn btn-danger">삭제</button>
									        </c:when>
									        
									        <%-- replyNo 자체에 문제가 있을 경우 --%>
									        <c:otherwise>
									            <span class="text-danger">ID 오류</span>
									        </c:otherwise>
									    </c:choose>
									</td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="8" style="text-align: center; padding: 20px;">등록된 댓글이 없습니다.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>

            <%-- 3. 페이징 영역 (freeBbsManage.jsp의 구조를 따름) --%>
            <div class="pagination-container">
                <%-- 통합 댓글 관리에는 별도의 검색 조건이 없다고 가정하고 기본 페이징 URL 사용 --%>
                <c:set var="pageLinkUrl" value="/admin/reply/all" />
                <c:set var="searchQueryParam" value="" />
                <c:set var="pi" value="${pageInfo}" />

                <c:choose>
                    <c:when test="${pi.currentPage le 1}">
                        <span class="disabled">&lt;&lt;</span>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value="${pageLinkUrl}" />?cp=1${searchQueryParam}">&lt;&lt;</a>
                    </c:otherwise>
                </c:choose>

                <c:choose>
                    <c:when test="${pi.currentPage le 1}">
                        <span class="disabled">&lt;</span>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value="${pageLinkUrl}" />?cp=${pi.currentPage - 1}${searchQueryParam}">&lt;</a>
                    </c:otherwise>
                </c:choose>

                <c:forEach begin="${pi.startPage}" end="${pi.endPage}" var="p">
                    <c:choose>
                        <c:when test="${pi.currentPage eq p}">
                            <span class="active">${p}</span>
                        </c:when>
                        <c:otherwise>
                            <a href="<c:url value="${pageLinkUrl}" />?cp=${p}${searchQueryParam}">${p}</a>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>

                <c:choose>
                    <c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}">
                        <span class="disabled">&gt;</span>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value="${pageLinkUrl}" />?cp=${pi.currentPage + 1}${searchQueryParam}">&gt;</a>
                    </c:otherwise>
                </c:choose>

                <c:choose>
                    <c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}">
                        <span class="disabled">&gt;&gt;</span>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value="${pageLinkUrl}" />?cp=${pi.maxPage}${searchQueryParam}">&gt;&gt;</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </main>
    </div>

    <jsp:include page="adminFooter.jsp" />

	<script>
	    function toggleSubmenu(menuId) { 
	        document.getElementById(menuId).classList.toggle('menu-open'); 
	    }
	
	    // 일괄 삭제 로직
	    function confirmBulkDelete() {
	        const selectedCheckboxes = Array.from(document.querySelectorAll('.itemCheckboxComment:checked:not(:disabled)'));
	
	        if (selectedCheckboxes.length === 0) {
	            alert('일괄 삭제할 댓글을 1개 이상 선택해 주세요. (이미 삭제된 댓글은 제외됩니다.)');
	            return;
	        }
	
	        if (confirm('총 ' + selectedCheckboxes.length + '건의 댓글을 일괄 삭제 처리하시겠습니까?')) {
	            const form = document.getElementById('bulkDeleteForm');
	            
	            // 기존에 추가된 replyDataList 필드 제거
	            form.querySelectorAll('input[name="replyDataList"]').forEach(input => input.remove());
	            
	            // 선택된 체크박스 값을 Hidden 필드로 추가
	            selectedCheckboxes.forEach(checkbox => {
	                const hiddenInput = document.createElement('input');
	                hiddenInput.type = 'hidden';
	                hiddenInput.name = 'replyDataList';
	                hiddenInput.value = checkbox.value;
	                form.appendChild(hiddenInput);
	            });
	            
	            form.submit();
	        }
	    }
	
	    // ✅ 단건 삭제 함수 수정 - redirectTo 파라미터 추가
	    function confirmSingleDelete(boardType, replyNo, currentPage) {
	        // replyNo 검증
	        if (!replyNo || replyNo === '' || replyNo === '0') {
	            alert('유효하지 않은 댓글 번호입니다.');
	            return;
	        }
	        
	        if (confirm(replyNo + "번 댓글을 정말 삭제하시겠습니까?")) { 
	            // ✅ redirectTo 파라미터를 추가하여 통합 댓글 관리 페이지로 돌아가도록 설정
	            location.href = '<c:url value="/admin/reply/deleteOne" />?boardType=' + boardType + '&replyNo=' + replyNo + '&cp=' + currentPage + '&redirectTo=all';
	        }
	    }
	
	    // 전체 선택/해제 로직
	    document.addEventListener('DOMContentLoaded', (event) => {
	        const selectAllCheckbox = document.getElementById('selectAllCheckboxComment');
	        const itemCheckboxes = document.querySelectorAll('.itemCheckboxComment:not(:disabled)');
	
	        selectAllCheckbox.addEventListener('change', function() {
	            itemCheckboxes.forEach(checkbox => { checkbox.checked = this.checked; });
	        });
	
	        itemCheckboxes.forEach(checkbox => {
	            checkbox.addEventListener('change', () => {
	                const checkedItems = document.querySelectorAll('.itemCheckboxComment:checked:not(:disabled)').length;
	                if (!checkbox.checked) {
	                    selectAllCheckbox.checked = false;
	                } else if (checkedItems === itemCheckboxes.length) {
	                    selectAllCheckbox.checked = true;
	                }
	            });
	        });
	    });
	    
	 	// ✅ alertMsg가 있으면 alert 표시 후 세션에서 제거
	    <c:if test="${!empty alertMsg}">
	        alert('${alertMsg}');
	        <c:remove var="alertMsg" scope="session" />
	    </c:if>
	
	    function toggleSubmenu(menuId) { 
	        document.getElementById(menuId).classList.toggle('menu-open'); 
	    }
	</script>
</body>
</html>