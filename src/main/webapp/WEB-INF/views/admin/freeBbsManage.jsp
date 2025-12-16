<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>자유 게시판 관리</title>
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
        <%-- ✅ 사이드바: 자유 게시판 활성화 --%>
        <aside class="sidebar">
            <ul>
                <li><a href="<c:url value="/admin" />" >📊 통계</a></li>
                <li><a href="<c:url value="/admin/member" />">👥 회원 관리</a></li>

                <%-- '자유 게시판'이 현재 페이지이므로 'menu-open' 및 'active' 설정 --%>
                <li id="postManageMenu" class="menu-open">
                    <a href="javascript:void(0);" class="active" onclick="toggleSubmenu('postManageMenu')">📝 게시글 관리</a>
                    
                    <ul class="submenu">
                        <li><a href="<c:url value="/admin/freeBbsManage" />" class="sub-active">자유 게시판</a></li>
                        <li><a href="<c:url value="/admin/infoBbsManage" />">정보 공유 게시판</a></li>
                        <li><a href="<c:url value="/admin/itBbsManage" />">IT 뉴스 게시판</a></li>
                        <li><a href="<c:url value="/admin/noticeBbsManage" />">공지사항 게시판</a></li>
		                <li><a href="<c:url value="/admin/studyBbsManage" />">스터디 게시판</a></li>
		                <li><a href="<c:url value="/admin/knowledgeBbsManage" />">지식인 게시판</a></li>
                    </ul>
                </li>
                
                <li id="replyManageMenu">
				    <a href="javascript:void(0);" onclick="toggleSubmenu('replyManageMenu')">💬 댓글 관리</a>
				    <ul class="submenu">
				        <li><a href="<c:url value="/admin/reply/all"/>" class="${boardType eq 'all' ? 'active' : ''}">통합 댓글</a></li>
          				<li><a href="<c:url value="/admin/reply/free"/>" class="${boardType eq 'free' ? 'active' : ''}">자유 게시판 댓글</a></li>
          				<li><a href="<c:url value="/admin/reply/info"/>" class="${boardType eq 'info' ? 'active' : ''}">정보 공유 댓글</a></li>
          				<li><a href="<c:url value="/admin/reply/study"/>" class="${boardType eq 'study' ? 'active' : ''}">스터디 댓글</a></li>
          				<li><a href="<c:url value="/admin/reply/knowledge"/>" class="${boardType eq 'knowledge' ? 'active' : ''}">지식인 댓글</a></li>
				    </ul>
				</li>
            </ul>
        </aside>
        
        <main>
            <h1>📝 자유 게시판 관리</h1>
            <p>자유 게시판에 등록된 게시글 목록을 확인하고 관리할 수 있습니다.</p>
          
            <form id="bulkDeleteForm" action="<c:url value="/admin/deleteFreeBbsCheck" />" method="post" style="display:none;"></form>

            <div style="display:flex; justify-content:flex-end; margin-bottom:10px;">
                <button class="btn btn-danger" onclick="confirmBulkDelete()">선택 게시글 일괄 삭제</button>
            </div>

            <table>
                <thead>
                    <tr>
                        <th style="width:5%;"><input type="checkbox" id="selectAllCheckboxPost"></th> 
                        <th style="width:8%;">글번호</th>
                        <th style="width:30%;">제목</th>
                        <th style="width:15%;">작성자</th>
                        <th style="width:12%;">작성일</th>
                        <th style="width:8%;">조회수</th>
                        <th style="width:12%;">관리</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty freeBbsList}">
                            <tr><td colspan="7">...</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="post" items="${freeBbsList}">
                                <tr class="${post.freeDeleteStatus eq 'Y' ? 'deleted-post' : ''}">
                                    <td><input type="checkbox" class="itemCheckboxPost" name="bbsNoList" value="${post.freeNo}"
                                    	<c:if test="${post.freeDeleteStatus eq 'Y'}">disabled</c:if>></td>
                                    <td>${post.freeNo}</td>
                                                                      
                                    <td class="text-start">
                                        <c:choose>
                                            <c:when test="${post.freeDeleteStatus eq 'Y'}">
                                                <span class="text-danger">❌ [삭제됨]</span> ${post.freeTitle}
                                            </c:when>
                                            <c:otherwise>
                                                <a href="<c:url value="/free/detail/${post.freeNo}" />" target="_blank">${post.freeTitle}</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </td> 
                                    
                                    <td>${post.memberNick}</td> 
                                    
                                    <td>
                                        <fmt:formatDate value="${post.freeCreateDate}" pattern="yy.MM.dd HH:mm" />
                                    </td>
                                    
                                    <td>${post.freeView}</td>
                                    
                                    <td class="action-cell">
                                        <c:choose>
                                            <c:when test="${post.freeDeleteStatus eq 'N'}">
                                                <button class="btn btn-danger"
                                                    onclick="if(confirm('${post.freeNo}번 게시글을 정말 삭제하시겠습니까?')) { location.href='<c:url value="/admin/deleteFreeBbs?bbsNo=${post.freeNo}" />'; }">
                                                    삭제
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-secondary">삭제 완료</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>

            <div class="pagination-container">
                <c:choose>
                    <c:when test="${not empty searchKeyword}">
                        <c:set var="pageLinkUrl" value="/admin/${searchCondition}" /><c:set var="searchQueryParam" value="&keyword=${searchKeyword}" />
                    </c:when>
                    <c:otherwise>
                        <c:set var="pageLinkUrl" value="/admin/freeBbsManage" /><c:set var="searchQueryParam" value="" />
                    </c:otherwise>
                </c:choose>
                <c:set var="pi" value="${pageInfo}" />
                <c:choose><c:when test="${pi.currentPage le 1}"><span class="disabled">&lt;&lt;</span></c:when><c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=1${searchQueryParam}">&lt;&lt;</a></c:otherwise></c:choose>
                <c:choose><c:when test="${pi.currentPage le 1}"><span class="disabled">&lt;</span></c:when><c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.currentPage - 1}${searchQueryParam}">&lt;</a></c:otherwise></c:choose>
                <c:forEach begin="${pi.startPage}" end="${pi.endPage}" var="p">
                    <c:choose><c:when test="${pi.currentPage eq p}"><span class="active">${p}</span></c:when><c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${p}${searchQueryParam}">${p}</a></c:otherwise></c:choose>
                </c:forEach>
                <c:choose><c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}"><span class="disabled">&gt;</span></c:when><c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.currentPage + 1}${searchQueryParam}">&gt;</a></c:otherwise></c:choose>
                <c:choose><c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}"><span class="disabled">&gt;&gt;</span></c:when><c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.maxPage}${searchQueryParam}">&gt;&gt;</a></c:otherwise></c:choose>
            </div>
        </main>
    </div>

    <jsp:include page="adminFooter.jsp" />

<script>
    function toggleSubmenu(menuId) { document.getElementById(menuId).classList.toggle('menu-open'); }
    
    // 💡 searchForm action 변경 로직은 searchCondition 값에 따라 유효한 URL로 바뀌므로 유지
    document.getElementById('searchForm').addEventListener('submit', function(e) {
        const condition = document.getElementById('searchCondition').value;
        const form = e.target;
        form.action = `<c:url value="/admin/" />` + condition;
    });

    function confirmBulkDelete() {
        const selectedCheckboxes = Array.from(document.querySelectorAll('.itemCheckboxPost:checked'))
            .filter(checkbox => !checkbox.closest('tr').classList.contains('deleted-post'));
            
        if (selectedCheckboxes.length === 0) {
            alert('일괄 삭제할 게시글을 1개 이상 선택해 주세요. (이미 삭제된 게시글은 제외됩니다.)');
            return;
        }

        // ✅ 문자열 보간 대신 + 연산 사용 (JSP 내에서 안전)
        if (confirm('총 ' + selectedCheckboxes.length + '건의 게시글을 일괄 삭제 처리하시겠습니까?')) {
            const form = document.getElementById('bulkDeleteForm');
            form.innerHTML = '';
            selectedCheckboxes.forEach(checkbox => {
                const hiddenInput = document.createElement('input');
                hiddenInput.type = 'hidden';
                hiddenInput.name = 'bbsNoList';
                hiddenInput.value = checkbox.value;
                form.appendChild(hiddenInput);
            });
            form.submit();
        }
    }

    document.addEventListener('DOMContentLoaded', (event) => {
        const selectAllCheckbox = document.getElementById('selectAllCheckboxPost');
        const itemCheckboxes = document.querySelectorAll('.itemCheckboxPost');
        selectAllCheckbox.addEventListener('change', function() { itemCheckboxes.forEach(checkbox => { checkbox.checked = this.checked; }); });
        itemCheckboxes.forEach(checkbox => {
            checkbox.addEventListener('change', () => {
                const checkedItems = document.querySelectorAll('.itemCheckboxPost:checked').length;
                if (!checkbox.checked) { selectAllCheckbox.checked = false; } else if (checkedItems === itemCheckboxes.length) { selectAllCheckbox.checked = true; }
            });
        });
    });
 </script>
</body>
</html>