<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>관리자 홈 - 통계</title>
  <link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
  <link rel="stylesheet" href="<c:url value="/resources/css/adminStyle.css" />">
  <style>
    /* 1. KPI 카드 스타일 */
    .kpi-summary {
        display: flex;
        gap: 20px;
        margin-bottom: 30px;
    }
    .kpi-card {
        background: #fff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        border-left: 5px solid #5a5ce8; /* 메인 색상으로 강조 */
        flex: 1; /* 공간 균등 분배 */
    }
    .kpi-card h4 {
        margin-top: 0;
        color: #666;
        font-size: 16px;
        border-bottom: 1px solid #eee;
        padding-bottom: 10px;
        margin-bottom: 10px;
    }
    .kpi-value {
        font-size: 36px;
        font-weight: bold;
        color: #5a5ce8;
    }
    .kpi-desc {
        color: #999;
        margin-top: 5px;
        font-size: 13px;
    }
    /* 2. 순위 테이블 스타일 */
    .ranking-section {
        display: flex;
        gap: 20px;
    }
    .ranking-container {
        flex: 1;
        background: #fff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
    }
    .ranking-container h3 {
        margin-top: 0;
        margin-bottom: 15px;
        color: #333;
        font-size: 18px;
    }
    .data-table {
        width: 100%;
        border-collapse: collapse;
    }
    .data-table th, .data-table td {
        padding: 12px 10px;
        text-align: center;
        border-bottom: 1px solid #eee;
        font-size: 14px;
    }
    .data-table th {
        background-color: #f7f7f7;
    }
    .data-table td a {
        color: #5a5ce8;
        text-decoration: none;
        display: block; /* 제목이 길 경우 잘리도록 */
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .data-table td a:hover {
        text-decoration: underline;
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
    <%-- ✅ 사이드바: 통계 메뉴 활성화 --%>
    <aside class="sidebar">
      <ul>
        <li><a href="<c:url value="/admin" />" class="active">📊 통계</a></li>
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
    <%-- /사이드바 --%>
    <main>
      <h1>📊 관리자 통계 요약</h1>
      <p>사이트의 핵심 지표 및 인기 게시글 현황입니다.</p>
      
      <br>
      <div class="kpi-summary">
          <div class="kpi-card">
              <h4>총 회원 수</h4>
              <%-- Controller에서 'totalMemberCount' 모델 데이터를 받아와야 합니다. --%>
              <div class="kpi-value">${totalMemberCount}명</div> 
              <p class="kpi-desc">사이트에 가입된 총 회원 수</p>
          </div>
          <div class="kpi-card">
              <h4>총 게시글 수</h4>
              <%-- Controller에서 'totalPostCount' 모델 데이터를 받아와야 합니다. (모든 게시판 합산) --%>
              <div class="kpi-value">${totalPostCount}건</div>
              <p class="kpi-desc">사이트 전체 게시판의 총 게시글 수</p>
          </div>
      </div>
      
      <div class="ranking-section">
          <%-- 2.1. 좋아요 많은 게시글 순위 --%>
          <div class="ranking-container">
              <h3>👍 좋아요 많은 게시글 TOP 5</h3>
              <table class="data-table">
                  <thead>
                      <tr>
                          <th style="width: 10%;">순위</th>
                          <th style="width: 50%;">제목</th>
                          <th style="width: 20%;">게시판</th>
                          <th style="width: 20%;">좋아요 수</th>
                      </tr>
                  </thead>
                  <tbody>
                      <%-- Controller에서 'topLikePosts' 모델 데이터를 받아와 반복 처리합니다. --%>
                      <c:choose>
                          <c:when test="${not empty topLikePosts}">
                              <c:forEach var="post" items="${topLikePosts}" varStatus="status">
                                  <tr>
                                      <td>${status.index + 1}</td>
                                      <td style="text-align:left;">
                                          <%-- 게시판별 URL 조건 처리 --%>
                                          <c:choose>
                                              <c:when test="${post.BOARD_TYPE == 'free'}">
                                                  <a href="<c:url value='/free/detail/${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'info'}">
                                                  <a href="<c:url value='/info/detail?infoNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'it'}">
                                                  <a href="<c:url value='/it/detail?no=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'knowledge'}">
                                                  <a href="<c:url value='/knowledge/detail?kno=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'study'}">
                                                  <a href="<c:url value='/study/detail?studyNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'notice'}">
                                                  <a href="<c:url value='/notice/detail?noticeNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:otherwise>
                                                  <a href="${post.URL}">${post.TITLE}</a>
                                              </c:otherwise>
                                          </c:choose>
                                      </td>
                                      <td>${post.BBS_NAME}</td>
                                      <td>${post.LIKE_COUNT}</td>
                                  </tr>
                              </c:forEach>
                          </c:when>
                          <c:otherwise>
                              <tr><td colspan="4" style="padding:10px; text-align:center; color:#999;">좋아요 순위 정보가 없습니다.</td></tr>
                          </c:otherwise>
                      </c:choose>
                  </tbody>
              </table>
          </div>
          <%-- 2.2. 댓글 많은 게시글 순위 --%>
          <div class="ranking-container">
              <h3>💬 댓글 많은 게시글 TOP 5</h3>
              <table class="data-table">
                  <thead>
                      <tr>
                          <th style="width: 10%;">순위</th>
                          <th style="width: 50%;">제목</th>
                          <th style="width: 20%;">게시판</th>
                          <th style="width: 20%;">댓글 수</th>
                      </tr>
                  </thead>
                  <tbody>
                      <%-- Controller에서 'topReplyPosts' 모델 데이터를 받아와 반복 처리합니다. --%>
                      <c:choose>
                          <c:when test="${not empty topReplyPosts}">
                              <c:forEach var="post" items="${topReplyPosts}" varStatus="status">
                                  <tr>
                                      <td>${status.index + 1}</td>
                                      <td style="text-align:left;">
                                          <%-- 게시판별 URL 조건 처리 --%>
                                          <c:choose>
                                              <c:when test="${post.BOARD_TYPE == 'free'}">
                                                  <a href="<c:url value='/free/detail/${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'info'}">
                                                  <a href="<c:url value='/info/detail?infoNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'it'}">
                                                  <a href="<c:url value='/it/detail?no=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'knowledge'}">
                                                  <a href="<c:url value='/knowledge/detail?kno=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'study'}">
                                                  <a href="<c:url value='/study/detail?studyNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:when test="${post.BOARD_TYPE == 'notice'}">
                                                  <a href="<c:url value='/notice/detail?noticeNo=${post.POST_NO}' />">${post.TITLE}</a>
                                              </c:when>
                                              <c:otherwise>
                                                  <a href="${post.URL}">${post.TITLE}</a>
                                              </c:otherwise>
                                          </c:choose>
                                      </td>
                                      <td>${post.BBS_NAME}</td>
                                      <td>${post.REPLY_COUNT}</td>
                                  </tr>
                              </c:forEach>
                          </c:when>
                          <c:otherwise>
                              <tr><td colspan="4" style="padding:10px; text-align:center; color:#999;">댓글 순위 정보가 없습니다.</td></tr>
                          </c:otherwise>
                      </c:choose>
                  </tbody>
              </table>
          </div>
      </div>
    </main>
  </div>
<script>
    function toggleSubmenu(menuId) { 
        document.getElementById(menuId).classList.toggle('menu-open'); 
    }
    
    // 페이지 로드 시 '게시글 관리' 메뉴는 닫힌 상태로 시작합니다.
    document.addEventListener('DOMContentLoaded', function() {
        const postManageMenu = document.getElementById('postManageMenu');
        if (postManageMenu && postManageMenu.classList.contains('menu-open')) {
             postManageMenu.classList.remove('menu-open');
        }
    });
</script>
<jsp:include page="adminFooter.jsp" />
</body>
</html>