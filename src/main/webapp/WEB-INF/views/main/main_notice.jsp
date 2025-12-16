<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!-- main_notice.jsp: 메인 페이지 공지사항 섹션 -->

<style>
/* 공지사항 섹션 전체 */
.notice-section {
    margin: 0;
    width: 100%; /* 부모 컨테이너 너비를 모두 사용 */
    min-width: 0; /* 부모 그리드 아이템의 min-width: 0 상속 */
    overflow: hidden; /* 콘텐츠가 섹션 경계를 벗어나지 않도록 */
    display: flex;
    flex-direction: column;
    height: 100%; /* 부모 높이를 모두 사용 */
}

/* 섹션 타이틀 (인기글과 동일하게 진한 연보라색 계열로 통일) */
.notice-section .section-title {
    font-size: 1.5rem;
    font-weight: bold;
    color: #483d8b; /* 진한 연보라색 계열로 변경 */
    margin-bottom: 1.5rem;
}

/* 공지사항 리스트 */
.notice-section .list-group-item {
    background-color: var(--navbar-bg); /* 흰색 배경 유지 */
    color: var(--text-color);
    border: 1px solid var(--border-gray);
    margin-bottom: 0.5rem;
    border-radius: 0.6rem; /* 모서리를 좀 더 둥글게 */
    transition: all 0.3s ease;
    padding: 15px; /* 패딩 증가 */
    cursor: pointer;
    min-width: 0; /* 리스트 항목이 부모 너비를 초과하지 않도록 */
    overflow: hidden; /* 콘텐츠가 항목 경계를 벗어나지 않도록 */
}

/* 항목 hover 효과 */
.notice-section .list-group-item:hover {
    background-color: #fcfcff; /* 매우 연한 보라색 배경 */
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.1); /* 연보라색 계열의 은은한 그림자 */
}

/* 제목 스타일 */
.notice-section .post-title {
    color: var(--text-dark);
    text-decoration: none;
    font-weight: 500;
    font-size: 1.05rem;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    /* inline-block 대신 flex 기반으로 동작하게 하여 제외(ellipsis)가 항상 동작하도록 보장 */
    display: block;
    flex: 1 1 0;
    min-width: 0;
    max-width: 100%; /* 부모 컨테이너 내에서 차지할 수 있는 최대 영역 */
}

/* 날짜 스타일 */
.notice-section .notice-date {
    font-size: 0.85rem;
    color: var(--text-light);
    white-space: nowrap;
    flex-shrink: 0; /* 날짜가 줄어들지 않도록 */
}

/* 제목 + 날짜를 감싸는 컨테이너 */
.notice-section .list-group-item > div:first-child {
    /* ✅ 수정: 전체 컨테이너 max-width를 75%로 설정하여 날짜와 공지 버튼 영역 확보 */
    max-width: calc(100% - 120px); /* 날짜와 공지 버튼을 위한 공간 확보 */
    /* 내부 제목이 부모 폭을 밀어내지 않도록 허용 */
    min-width: 0;
    overflow: hidden; /* 컨테이너 경계를 벗어나지 않도록 */
}

.notice-section .post-title:hover {
    color: var(--main-color);
}

/* 보장: 공지사항 제목의 말줄임 강제 적용 */
.notice-section a.post-title {
    display: block !important;
    flex: 1 1 0 !important;
    min-width: 0 !important;
    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
}

/* 공지 태그 스타일 (연보라색으로 강조) */
.notice-section .btn-notice {
    background-color: var(--main-color); /* ⭐ 연보라색으로 변경 */
    color: white;
    font-weight: bold;
    padding: 3px 10px;
    border-radius: 5px;
    font-size: 0.8rem;
    margin-left: 10px;
    flex-shrink: 0;
}

/* 날짜 스타일 */
.notice-date {
    font-size: 0.85rem;
    color: var(--text-light);
    margin-left: 15px;
    flex-shrink: 0;
}

/* 데이터 없을 때 */
.no-data {
    text-align: center;
    padding: 2rem;
    color: var(--text-light);
}
</style>

<script>
// jQuery가 로드되었는지 확인하는 안전한 방법
$(document).ready(function() {
    
    // 1. 리스트 항목(.list-group-item) 전체에 클릭 이벤트를 추가합니다.
    $('.notice-section .list-group-item').on('click', function(e) {
        var href = $(this).data('href'); // li에 저장된 URL을 가져옵니다.
        
        // 2. 클릭된 요소가 a 태그(제목 링크)나 .btn-notice(공지 버튼)인지 확인합니다.
        //    클릭된 요소(e.target)부터 상위 요소(this)까지 탐색해서 
        //    'a' 또는 '.btn-notice'가 발견되면 length가 1 이상이 됩니다.
        var isLinkOrButton = $(e.target).closest('a, .btn-notice').length > 0;
        
        // 3. 클릭된 요소가 a 태그나 .btn-notice가 아니고, href 값이 존재할 때만 이동합니다.
        //    이 조건으로 인해 a 태그를 눌렀을 때 li 클릭 이벤트가 중복으로 실행되는 것을 방지합니다.
        if (href && !isLinkOrButton) {
             // 페이지 이동
             window.location.href = href;
        }
    });

    // 참고: 위 로직(isLinkOrButton)이 이미 버블링을 방지하지만, 
    // 더욱 확실하게 하기 위해 기존 링크 클릭 시 버블링을 명시적으로 막아도 좋습니다.
    /* $('.notice-section .list-group-item a, .notice-section .list-group-item .btn-notice').on('click', function(e) {
        e.stopPropagation();
    }); 
    */
});
</script>

<!-- 공지사항 섹션 -->
<section class="notice-section">
    <h2 class="section-title"><i class="fa-solid fa-bullhorn me-2"></i>공지사항</h2>

    <ul class="list-group">
        <c:choose>
            <c:when test="${not empty mainNoticeList}">
                <c:forEach var="notice" items="${mainNoticeList}">
			        <li class="list-group-item d-flex justify-content-between align-items-center"
			        data-href="${pageContext.request.contextPath}/notice/detail?noticeNo=${notice.noticeNo}"> 
			      
			            <div class="d-flex align-items-center flex-grow-1">
			                <span class="btn-notice">공지</span>
			                <a href="${pageContext.request.contextPath}/notice/detail?noticeNo=${notice.noticeNo}" 
			                   class="text-reset post-title ms-2">
			                    ${notice.noticeTitle}
			                </a>
			            </div>
			   
			            <span class="notice-date">${notice.noticeCreateDate}</span>
			        </li>
			    </c:forEach>
            </c:when>
            <c:otherwise>
                <li class="list-group-item">
                    <div class="no-data">
                        등록된 공지사항이 없습니다.
                    </div>
                </li>
            </c:otherwise>
        </c:choose>
    </ul>

    <div class="text-end mt-3">
        <a href="${pageContext.request.contextPath}/notice/list" class="text-decoration-none" style="color: var(--main-color); font-weight: 500;">
            전체 공지사항 보기 <i class="fa-solid fa-chevron-right ms-1"></i>
        </a>
    </div>
</section>