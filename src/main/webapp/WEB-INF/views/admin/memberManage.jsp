<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>회원 관리</title>
  <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
  <link rel="stylesheet" href="<c:url value="/resources/css/adminStyle.css" />">
  <style>
    .pagination-container { display: flex; justify-content: center; padding: 20px 0; gap: 5px; }
    .pagination-container a, .pagination-container span { padding: 8px 12px; text-decoration: none; color: #333; border: 1px solid #ddd; border-radius: 4px; transition: background-color 0.3s; }
    .pagination-container a:hover { background-color: #f0f0f0; }
    .pagination-container .active { background-color: #5a5ce8; color: white; border: 1px solid #5a5ce8; }
    .pagination-container .disabled { color: #ccc; pointer-events: none; background-color: #f9f9f9; }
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

  <%-- 🔔 서버에서 전달된 alertMsg 처리 --%>
  <c:if test="${not empty sessionScope.alertMsg}">
      <script>
          alert('${sessionScope.alertMsg}');
      </script>
      <c:remove var="alertMsg" scope="session" />
  </c:if>

  <div class="layout">
    <%-- ✅ 사이드바: 통계 메뉴 활성화 --%>
    <aside class="sidebar">
      <ul>
        <li><a href="<c:url value="/admin" />" >📊 통계</a></li>
        <li><a href="<c:url value="/admin/member" />" class="active">👥 회원 관리</a></li>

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
      <h1>👥 회원 관리</h1>
      <p>등록된 회원 목록을 확인하고 관리할 수 있습니다.</p>

      <%-- 검색 폼 --%>
      <form class="search-form" id="searchForm" 
            action="<c:url value="/admin/searchMemberName" />" method="get" 
            style="margin-bottom: 20px; display:flex; gap:10px; align-items:center; background:#fff; padding:15px; border-radius:10px; box-shadow:0 2px 5px rgba(0,0,0,0.05);">
        
        <select name="searchCondition" id="searchCondition" style="padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
          <option value="searchMemberName" ${searchCondition eq 'searchMemberName' ? 'selected' : ''}>이름</option>
          <option value="searchMemberId" ${searchCondition eq 'searchMemberId' ? 'selected' : ''}>아이디</option>
        </select>
        
        <input type="text" name="keyword" value="${searchKeyword}" placeholder="검색어를 입력하세요" style="flex-grow: 1; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
        <button type="submit" style="background:#5a5ce8; color:white; border:none; padding:8px 15px; border-radius:4px; cursor:pointer;">검색</button>
      </form>
      
      <%-- 일괄 삭제 폼 --%>
      <form id="bulkDeleteForm" action="<c:url value="/admin/deleteCheckMember" />" method="post" style="display:none;"></form>

      <div style="display:flex; justify-content:flex-end; align-items:center; margin-bottom:10px;">
          <button class="btn btn-danger" onclick="confirmBulkDelete()">
            선택 항목 일괄 탈퇴
          </button>
      </div>

      <table>
        <thead>
          <tr>
            <th><input type="checkbox" id="selectAllCheckboxMember"></th> 
            <th>회원번호</th>
            <th>아이디</th>
            <th>이름</th>
            <th>성별</th>
            <th>전화번호</th>
            <th>이메일</th>
            <th>가입일</th>
            <th>관리</th>
          </tr>
        </thead>
        <tbody>
          <c:choose>
            <c:when test="${empty memberList}">
              <tr>
                <td colspan="9">
                    <c:if test="${not empty searchKeyword}">"${searchKeyword}"에 대한 검색 결과가 없습니다.</c:if>
                    <c:if test="${empty searchKeyword}">등록된 회원 정보가 없습니다.</c:if>
                </td>
              </tr>
            </c:when>
            <c:otherwise>
              <c:forEach var="member" items="${memberList}">
                <tr>
                  <td><input type="checkbox" class="itemCheckboxMember" name="memberNoList" value="${member.memberNo}"></td>
                  <td>${member.memberNo}</td>
                  <td>
                    <a href="<c:url value="/admin/memberDetail?memberNo=${member.memberNo}" />" style="text-decoration: underline; color: #5a5ce8;">
                        ${member.memberId}
                    </a>
                  </td>
                  <td>${member.memberName}</td>
                  <td>${member.gender eq 'M' ? '남' : (member.gender eq 'F' ? '여' : '-')}</td>
                  <td>${member.phone}</td>
                  <td>${member.email}</td>
                  <td><fmt:formatDate value="${member.enrollDate}" pattern="yy.MM.dd HH:mm" /></td>
                  <td>
                    <c:choose>
                      <c:when test="${member.memberStatus eq 'Y'}">
                        <button class="btn btn-danger"
                            onclick="if(confirm('${member.memberName} 님을 정말 탈퇴시키겠습니까?')) { 
                                    location.href='<c:url value="/admin/delete?memberId=${member.memberId}" />';
                                }">
                          단일 탈퇴
                        </button>
                      </c:when>
                      <c:otherwise>
                        <span style="color: gray;">탈퇴됨</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>

      <%-- 페이징바 --%>
      <div class="pagination-container">
        <c:choose>
            <c:when test="${not empty searchKeyword}">
                <c:set var="pageLinkUrl" value="/admin/${searchCondition}" />
                <c:set var="searchQueryParam" value="&keyword=${searchKeyword}" />
            </c:when>
            <c:otherwise>
                <c:set var="pageLinkUrl" value="/admin/member" />
                <c:set var="searchQueryParam" value="" />
            </c:otherwise>
        </c:choose>
        <c:set var="pi" value="${pageInfo}" />

        <c:choose>
            <c:when test="${pi.currentPage le 1}"><span class="disabled">&lt;&lt;</span></c:when>
            <c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=1${searchQueryParam}">&lt;&lt;</a></c:otherwise>
        </c:choose>
        <c:choose>
            <c:when test="${pi.currentPage le 1}"><span class="disabled">&lt;</span></c:when>
            <c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.currentPage - 1}${searchQueryParam}">&lt;</a></c:otherwise>
        </c:choose>
        <c:forEach begin="${pi.startPage}" end="${pi.endPage}" var="p">
            <c:choose>
                <c:when test="${pi.currentPage eq p}"><span class="active">${p}</span></c:when>
                <c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${p}${searchQueryParam}">${p}</a></c:otherwise>
            </c:choose>
        </c:forEach>
        <c:choose>
            <c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}"><span class="disabled">&gt;</span></c:when>
            <c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.currentPage + 1}${searchQueryParam}">&gt;</a></c:otherwise>
        </c:choose>
        <c:choose>
            <c:when test="${pi.currentPage eq pi.maxPage || pi.maxPage eq 0}"><span class="disabled">&gt;&gt;</span></c:when>
            <c:otherwise><a href="<c:url value="${pageLinkUrl}" />?currentPage=${pi.maxPage}${searchQueryParam}">&gt;&gt;</a></c:otherwise>
        </c:choose>
      </div>
    </main>
  </div>

  <jsp:include page="adminFooter.jsp" />

<script>
    function toggleSubmenu(menuId) {
        document.getElementById(menuId).classList.toggle('menu-open');
    }

    document.getElementById('searchForm').addEventListener('submit', function(e) {
        const condition = document.getElementById('searchCondition').value;
        const form = e.target;
        form.action = `<c:url value="/admin/" />` + condition;
    });

    function confirmBulkDelete() {
        const selectedCheckboxes = document.querySelectorAll('.itemCheckboxMember:checked');
        if (selectedCheckboxes.length === 0) {
            alert('일괄 탈퇴할 회원을 1명 이상 선택해 주세요.');
            return;
        }

        // 관리자 체크 포함 여부 확인
        for (const checkbox of selectedCheckboxes) {
            if (checkbox.value === '1') {
                alert('관리자 계정은 삭제할 수 없습니다.');
                return; // submit 막기
            }
        }

        if (confirm('총 ' + selectedCheckboxes.length + '명의 회원을 일괄 탈퇴 처리하시겠습니까?')) {
            const form = document.getElementById('bulkDeleteForm');
            form.innerHTML = '';
            selectedCheckboxes.forEach(checkbox => {
                const hiddenInput = document.createElement('input');
                hiddenInput.type = 'hidden';
                hiddenInput.name = 'memberNoList'; 
                hiddenInput.value = checkbox.value;
                form.appendChild(hiddenInput);
            });
            form.submit(); 
        }
    }

    document.addEventListener('DOMContentLoaded', () => {
        const selectAllCheckbox = document.getElementById('selectAllCheckboxMember');
        const itemCheckboxes = document.querySelectorAll('.itemCheckboxMember');

        selectAllCheckbox.addEventListener('change', function() {
            itemCheckboxes.forEach(cb => cb.checked = this.checked);
        });
        itemCheckboxes.forEach(cb => {
            cb.addEventListener('change', () => {
                const checkedItems = document.querySelectorAll('.itemCheckboxMember:checked').length;
                selectAllCheckbox.checked = (checkedItems === itemCheckboxes.length);
            });
        });
    });
</script>
</body>
</html>
