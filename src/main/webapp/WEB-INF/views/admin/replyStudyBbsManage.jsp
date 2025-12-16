<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%-- Controller에서 boardType (예: "study")과 boardName (예: "스터디")을 전달받았다고 가정합니다. --%>
<c:set var="boardType" value="study" />
<c:set var="boardName" value="스터디" />

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>${boardName} 게시판 댓글 관리</title>
	<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
    <link rel="stylesheet" href="<c:url value="/resources/css/adminStyle.css" />">
    <style>
        .deleted-post {
            background-color: #f8f8f8; /* 밝은 회색 배경 */
            color: #999; /* 텍스트 색상을 흐리게 */
        }
        .deleted-post a, .deleted-post .text-danger, .deleted-post .text-secondary {
            color: #999 !important;
        }
        .data-table th, .data-table td { text-align: center; }
        .data-table td:nth-child(3), .data-table td:nth-child(4) { text-align: left; }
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
        <%-- ✅ 사이드바: 댓글 관리 - 스터디 댓글 활성화 --%>
        <aside class="sidebar">
            <ul>
                <li><a href="<c:url value="/admin" />" >📊 통계</a></li>
                <li><a href="<c:url value="/admin/member" />">👥 회원 관리</a></li>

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

        <main>
            <div class="content-header">
                <h1>${boardName} 게시판 댓글 관리</h1>
                <p> ${boardName} 게시판에 등록된 댓글만 관리할 수 있습니다.</p>
            </div>

            <%-- 메시지 출력 영역 --%>
            <c:if test="${!empty message}">
                <div class="alert alert-success">
                    ${message}
                </div>
            </c:if>

            <form id="bulkDeleteForm" method="POST" action="<c:url value="/admin/reply/deleteCheck" />" style="display: none;"></form>

            <div class="table-actions" style="display:flex; justify-content:flex-end; margin-bottom:10px;">
                <button class="btn btn-danger" onclick="confirmBulkDelete()">선택 댓글 일괄 삭제</button>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th style="width:5%;"><input type="checkbox" id="selectAllCheckboxComment"></th>
                        <th style="width:8%;">번호</th>
                        <th style="width:20%;">원본 게시글</th>
                        <th style="width:30%;">댓글 내용</th>
                        <th style="width:15%;">작성자</th>
                        <th style="width:12%;">작성일</th>
                        <th style="width:10%;">삭제</th>
                    </tr>
                </thead>
                <tbody>
                   
                   <c:choose>
                        <c:when test="${!empty replyList}">
                            <c:forEach var="reply" items="${replyList}">
							    <c:set var="isDeleted" value="${reply.replyDeleteStatus == 'Y'}" />
							    <tr class="${isDeleted ? 'deleted-post' : ''}">
							        <td>
							            <input type="checkbox" class="itemCheckboxComment" name="replyDataList"
							                value="${boardType}:${reply.replyNo}" ${isDeleted ? 'disabled' : ''}>
							        </td>
							        <td>${reply.replyNo}</td>
							        
							        <%-- 1. 원본 게시글 영역 (수정: 삭제 여부와 상관없이 게시글 제목 출력) --%>
							        <td class="text-start">
							            <c:choose>
							                <c:when test="${isDeleted}">
							                    <%-- [요청 반영] 삭제 여부와 상관없이 게시글 제목은 보이도록 유지 --%>
							                    <span class="text-secondary">
							                        <c:out value="${reply.boardTitle}"/>
							                    </span>
							                </c:when>
							                <c:otherwise>
							                    <a href="<c:url value="/study/detail?studyNo=${reply.boardNo}" />" target="_blank" title="게시글 보기">
							                        <c:out value="${reply.boardTitle}"/>
							                    </a>
							                </c:otherwise>
							            </c:choose>
							            (No.${reply.boardNo})
							        </td>
							        
							        <%-- 2. 댓글 내용 영역 (수정: 삭제 상태는 여기에 표시) --%>
							        <td class="text-start">
							            <c:choose>
							                <c:when test="${isDeleted}">
							                    <span class="text-danger">❌ [삭제된 댓글입니다]</span> </c:when>
							                <c:otherwise>
							                    ${fn:length(reply.replyContent) > 30 ? fn:substring(reply.replyContent, 0, 30).concat("...") : reply.replyContent}
							                </c:otherwise>
							            </c:choose>
							        </td>
							                                
							        <td>${reply.memberNick}</td>
							        <td><fmt:formatDate value="${reply.replyDate}" pattern="yy.MM.dd HH:mm"/></td>
							        <td class="action-cell">
							            <c:choose>
							                <c:when test="${isDeleted}">
							                    <span class="text-secondary">삭제 완료</span>
							                </c:when>
							                <c:otherwise>
							                    <button type="button"
							                        onclick="confirmSingleDelete('${boardType}', ${reply.replyNo}, ${pageInfo.currentPage})"
							                        class="btn btn-sm btn-danger">삭제</button>
							                </c:otherwise>
							            </c:choose>
							        </td>
							    </tr>
							</c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="7">등록된 댓글이 없습니다.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>

            <%-- 2. 페이징 영역 --%>
            <c:set var="pi" value="${pageInfo}" />
            <div class="pagination-container">
                <c:set var="pageLinkUrl" value="/admin/reply/${boardType}" />
                <c:set var="searchQueryParam" value="" />

                <c:if test="${pi.currentPage > 1}">
                    <a href="<c:url value="${pageLinkUrl}"><c:param name="cp" value="1"/></c:url>">&lt;&lt;</a>
                </c:if>

                <c:if test="${pi.currentPage > 1}">
                    <a href="<c:url value="${pageLinkUrl}"><c:param name="cp" value="${pi.currentPage - 1}"/></c:url>">&lt;</a>
                </c:if>

                <c:forEach var="p" begin="${pi.startPage}" end="${pi.endPage}">
                    <c:choose>
                        <c:when test="${p == pi.currentPage}">
                            <span class="active">${p}</span>
                        </c:when>
                        <c:otherwise>
                            <a href="<c:url value="${pageLinkUrl}"><c:param name="cp" value="${p}"/></c:url>">${p}</a>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>

                <c:if test="${pi.currentPage < pi.maxPage}">
                    <a href="<c:url value="${pageLinkUrl}"><c:param name="cp" value="${pi.currentPage + 1}"/></c:url>">&gt;</a>
                </c:if>

                <c:if test="${pi.currentPage < pi.maxPage}">
                    <a href="<c:url value="${pageLinkUrl}"><c:param name="cp" value="${pi.maxPage}"/></c:url>">&gt;&gt;</a>
                </c:if>
            </div>
        </main>
    </div>

    <jsp:include page="adminFooter.jsp" />

<script>
    function toggleSubmenu(menuId) { document.getElementById(menuId).classList.toggle('menu-open'); }

    // 일괄 삭제 로직
    function confirmBulkDelete() {
        const selectedCheckboxes = Array.from(document.querySelectorAll('.itemCheckboxComment:checked:not(:disabled)'));

        if (selectedCheckboxes.length === 0) {
            alert('일괄 삭제할 댓글을 1개 이상 선택해 주세요. (이미 삭제된 댓글은 제외됩니다.)');
            return;
        }

        if (confirm('총 ' + selectedCheckboxes.length + '건의 댓글을 일괄 삭제 처리하시겠습니까?')) {
            const form = document.getElementById('bulkDeleteForm');
            form.innerHTML = '';
            
            // 1. 선택된 댓글 목록 (replyDataList) 추가
            selectedCheckboxes.forEach(checkbox => {
                const hiddenInput = document.createElement('input');
                hiddenInput.type = 'hidden';
                hiddenInput.name = 'replyDataList';
                hiddenInput.value = checkbox.value;
                form.appendChild(hiddenInput);
            });
            
            // 2. ✅ 리다이렉션 경로(redirectBoardType) input 동적 추가 (수정됨)
            const redirectInput = document.createElement('input');
            redirectInput.type = 'hidden';
            redirectInput.name = 'redirectBoardType';
            redirectInput.value = '${boardType}'; 
            form.appendChild(redirectInput); 

            // 3. ✅ 현재 페이지(cp) input 동적 추가 (수정됨)
            const cpInput = document.createElement('input');
            cpInput.type = 'hidden';
            cpInput.name = 'cp';
            cpInput.value = '${pageInfo.currentPage}'; 
            form.appendChild(cpInput);
            
            form.submit();
        }
    }

	 // 단건 삭제 함수
    function confirmSingleDelete(boardType, replyNo, currentPage) {
        // replyNo 검증
        if (!replyNo || replyNo === '' || replyNo === 0 || replyNo === '0') {
            alert('유효하지 않은 댓글 번호입니다.');
            return;
        }
        
        if (confirm(replyNo + '번 댓글을 정말 삭제하시겠습니까?')) {
            location.href = '<c:url value="/admin/reply/deleteOne" />?boardType=' + boardType + '&replyNo=' + replyNo + '&cp=' + currentPage;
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
</script>
</body>
</html>