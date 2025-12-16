<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<style>
/* ---------------------------------------------------- */
/* 1. 섹션 레이아웃 및 타이틀 (공지사항과 통일) */
/* ---------------------------------------------------- */
.hot-posts-section {
    /* 수정: 중앙 정렬 마진(auto)을 제거하여 부모 div의 왼쪽으로 정렬되게 함 */
    margin: 0; 
    width: 100%; /* 부모 컨테이너 너비를 모두 사용 */
    min-width: 0; /* 부모 그리드 아이템의 min-width: 0 상속 */
    overflow: hidden; /* 콘텐츠가 섹션 경계를 벗어나지 않도록 */
    display: flex;
    flex-direction: column;
    height: 100%; /* 부모 높이를 모두 사용 */
}

/* 섹션 타이틀 (공지사항과 동일하게 진한 연보라색 계열로 통일) */
.hot-posts-section .section-title {
    font-size: 1.5rem; 
    font-weight: bold; 
    color: #483d8b; /* 진한 연보라색 계열로 통일 */
    margin-bottom: 1.5rem; /* 탭과의 간격 조정 */
}

@media (max-width: 767.98px) {
    .hot-posts-section .d-flex.flex-column {
        align-items: flex-start !important;
    }
}


/* ---------------------------------------------------- */
/* 2. 탭 버튼 스타일 (기존 스타일 유지, 디자인 통일과 무관) */
/* ---------------------------------------------------- */
.hot-posts-section .nav-tabs {
    border-bottom: none; 
    margin-bottom: 25px;
}
.hot-posts-section .nav-tabs .nav-link {
    color: #555 !important;
    border: 1px solid #dee2e6;
    border-radius: 8px;
    margin-right: 12px;
    padding: 8px 16px;
    background-color: #fff;
    font-weight: 500;
    transition: all 0.2s ease;
}
.hot-posts-section .nav-tabs .nav-link.active {
    background-color: #fff;
    color: #000 !important;
    border-color: #343a40;
    font-weight: 700;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
}
.hot-posts-section .nav-tabs .nav-link:not(.active):hover {
    border-color: #b0b0b0;
}

/* ---------------------------------------------------- */
/* 3. 게시글 목록 스타일 (공지사항과 통일) */
/* ---------------------------------------------------- */
.hot-posts-list {
    padding-left: 0;
    list-style: none;
}

/* 리스트 항목 (li): 공지사항 스타일 적용 */
.hot-posts-list .list-group-item {
    background-color: #fff; /* 흰색 배경 유지 */
    color: var(--text-color);
    border: 1px solid var(--border-gray);
    margin-bottom: 0.5rem;
    border-radius: 0.6rem; /* 공지사항과 동일 */
    transition: all 0.3s ease;
    padding: 15px 20px; /* 패딩 조정 */
    cursor: pointer;
    min-width: 0; /* 리스트 항목이 부모 너비를 초과하지 않도록 */
    overflow: hidden; /* 콘텐츠가 항목 경계를 벗어나지 않도록 */
}

/* 항목 hover 효과: 공지사항과 동일 */
.hot-posts-list .list-group-item:hover {
    background-color: #fcfcff; /* 매우 연한 보라색 배경 */
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(160, 148, 242, 0.1); /* 연보라색 계열의 은은한 그림자 */
}

/* 제목 링크: 왼쪽 정렬을 위해 display: block과 flex-grow: 1 추가 */
.post-title {
    color: var(--text-dark); /* 기본 텍스트 색상 */
    text-decoration: none;
    font-weight: 500;
    font-size: 1.05rem; /* 공지사항과 유사하게 조정 */
    display: block; 
    /* 제목이 남은 공간을 채우면서 긴 텍스트로 인해 부모 폭을 강제 확장하지 않도록 설정 */
    flex: 1 1 0;
    min-width: 0;
    max-width: 100%; /* 부모 컨테이너를 초과하지 않도록 */
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

/* 제목 호버 시 색상 */
.post-title:hover {
    color: var(--main-color); /* 연보라색 호버 */
}

/* 보장: 인기글 제목의 말줄임 강제 적용 */
.hot-posts-list a.post-title {
    display: block !important;
    flex: 1 1 0 !important;
    min-width: 0 !important;
    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
}

/* NEW 뱃지: 공지사항의 btn-notice 스타일을 기반으로 빨간색으로 재정의 */
.new-badge-hot {
    background-color: #EE4444; /* 강조되는 빨간색 */
    color: #fff; 
    font-size: 0.75rem; 
    font-weight: bold;
    padding: 3px 8px; /* 공지 버튼과 유사한 패딩 */
    border-radius: 5px; /* 공지 버튼과 유사한 둥글기 */
    margin-right: 8px;
    flex-shrink: 0;
}

/* 게시판 태그 스타일 (메인 컬러로 통일) */
.hot-posts-list .board-tag {
    background-color: #A094F2; /* 메인 컬러로 통일 */
    color: white;
    font-weight: bold;
    padding: 3px 10px;
    border-radius: 5px;
    font-size: 0.75rem;
    margin-right: 10px;
    flex-shrink: 0;
    min-width: 45px;
    text-align: center;
}

/* ---------------------------------------------------- */
/* 4. 아이콘 및 카운트 스타일 */
/* ---------------------------------------------------- */

/* 제목 컨테이너 (왼쪽 영역) */
.hot-posts-list .list-group-item > div:first-child {
    flex-basis: 0; 
    flex-grow: 1; /* 제목 컨테이너가 가변적으로 확장되도록 */
    /* 그리드/플렉스 아이템이 내부 긴 콘텐츠로 인해 부모를 밀어내지 않도록 허용 */
    min-width: 0;
    max-width: calc(100% - 180px); /* 오른쪽 정보 영역(댓글 수, 조회수 등) 공간 확보 */
    margin-right: 15px; /* 오른쪽 정보 영역과의 간격 */
    display: flex; /* 내부 요소(뱃지, 제목)를 정렬 */
    align-items: center;
    overflow: hidden; /* 컨테이너 경계를 벗어나지 않도록 */
}

/* 댓글 수/조회수 전체 컨테이너: 날짜 스타일 재활용 */
.hot-posts-list .notice-stats {
    font-size: 0.9em;
    color: #777;
    display: flex;
    align-items: center;
    gap: 15px; /* 댓글 수와 조회수 사이 간격 */
    flex-shrink: 0;
    white-space: nowrap; /* 줄바꿈 방지 */
}

/* 댓글 수 표시 (푸른 계열) */
.hot-posts-list .fa-comments {
    color: #007bff;
    margin-right: 4px;
}

.hot-posts-list .comment-count {
    color: #007bff;
    font-weight: 600;
    font-size: 0.9em;
}

/* 조회수 아이콘 */
.hot-posts-list .fa-eye {
    color: #A0A0A0; /* 회색 아이콘 */
    margin-right: 4px;
}

/* 좋아요 아이콘 (빨간 계열) */
.fa-heart {
    color: #E74C3C; /* 빨간색 */
    margin-left: 15px;
    margin-right: 4px;
}
</style>

<section class="hot-posts-section">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-4">
        <h2 class="section-title mb-3 mb-md-0"><i class="fa-solid fa-fire me-2"></i>오늘의 인기글 TOP 5</h2>
        
        <ul class="nav nav-tabs border-0" id="hotPostsTab" role="tablist">
            </ul>
    </div>

    <div class="tab-content" id="hotPostsTabContent">
        <div class="tab-pane fade show active" id="today" role="tabpanel" aria-labelledby="today-tab">
            <ul class="list-group hot-posts-list">
                </ul>
        </div>
    </div>
</section>

<script>
$(document).ready(function() {
    loadHotPosts();

    // ✅ 공지사항과 동일하게 LI 전체에 클릭 이벤트를 위임 방식으로 등록
    $(document).on('click', '.hot-posts-section .list-group-item', function(e) {
        var href = $(this).data('href'); 
        
        // 클릭된 요소가 a 태그(제목 링크)인지 확인
        var isLink = $(e.target).closest('a').length > 0;
        
        // href가 있고, 클릭된 요소가 a 태그가 아닐 때만 페이지 이동
        if (href && !isLink) {
            window.location.href = href;
        }
    });
});

function loadHotPosts() {
    // __app_id, __firebase_config, __initial_auth_token 변수가 JSP 파일에서 직접 사용될 수 없으므로,
    // 이 코드는 클라이언트 환경(브라우저)에서 실행된다는 가정 하에 작성됩니다.
    // 서버측 contextPath 변수는 JSP 문법에 따라 정상 작동합니다.
    $.ajax({
        url: '${pageContext.request.contextPath}/main/hotPosts',
        type: 'GET',
        dataType: 'json',
        success: function(response) {
            const $list = $('.hot-posts-list');
            $list.empty(); // 기존 목록 비우기
            
            const posts = Array.isArray(response) ? response : response.posts;

            if (!posts || posts.length === 0) {
                $list.append('<li class="list-group-item text-center">오늘의 인기글이 아직 없습니다.</li>');
                return;
            }

            posts.forEach(post => {
                // 게시판 타입에 따라 URL 생성
                let postUrl = '';
                if (post.boardType === 'FREE') {
                    postUrl = '${pageContext.request.contextPath}/free/detail/' + post.postNo;
                } else if (post.boardType === 'STUDY') {
                    postUrl = '${pageContext.request.contextPath}/study/detail?studyNo=' + post.postNo;
                } else if (post.boardType === 'KNOWLEDGE') {
                    postUrl = '${pageContext.request.contextPath}/knowledge/detail?kno=' + post.postNo;
                } else if (post.boardType === 'INFO') {
                    postUrl = '${pageContext.request.contextPath}/info/detail?infoNo=' + post.postNo;
                } else if (post.boardType === 'IT') {
                    postUrl = '${pageContext.request.contextPath}/it/detail?no=' + post.postNo;
                }
                
                const timeAgo = calculateTimeAgo(new Date(post.postCreateDate));
                
                // ✅ data-href 추가
                const $li = $('<li>')
                    .addClass('list-group-item d-flex justify-content-between align-items-center')
                    .attr('data-href', postUrl);
                
                // 왼쪽 컨텐츠 영역 (뱃지 + 게시판 태그 + 제목 + 댓글)
                const $leftDiv = $('<div>').addClass('d-flex align-items-center flex-grow-1');
                
                // NEW 뱃지 (시간이 '방금 전'이면 표시)
                if (timeAgo === '방금 전') {
                    $leftDiv.append($('<span>').addClass('new-badge-hot').text('N'));
                }
                
                // 게시판 태그 추가 (최신글 섹션과 동일한 스타일)
                const boardTagClass = post.boardType.toLowerCase();
                const $boardTag = $('<span>')
                    .addClass('board-tag ' + boardTagClass)
                    .text(post.boardLabel);
                $leftDiv.append($boardTag);
                
                // 제목 링크
                const $titleLink = $('<a>')
                    .attr('href', postUrl)
                    .addClass('text-decoration-none text-reset post-title')
                    .text(unescapeHTML(post.postTitle)); // HTML 엔티티 복원
                
                // 오른쪽 컨텐츠 영역 (댓글 수 + 조회수 표시)
                const $rightDiv = $('<div>').addClass('notice-stats') // CSS에서 정의된 클래스 사용
                    // 댓글 수 (조회수와 동일한 방식으로 표시)
                    .append($('<span>')
                        .append($('<i>').addClass('fa-solid fa-comments'))
                        .append($('<span>').addClass('comment-count').text(post.replyCount || 0))
                    )
                    // 조회수
                    .append($('<span>')
                        .append($('<i>').addClass('fa-solid fa-eye'))
                        .append(post.viewCount || 0)
                    );
                
                // 요소들을 조립
                $leftDiv.append($titleLink);
                $li.append($leftDiv).append($rightDiv);
                
                // 최종적으로 목록에 추가
                $list.append($li);
            });
        },
        error: function(xhr, status, error) {
            console.error('인기글 로드 실패:', error);
            $('.hot-posts-list').html('<li class="list-group-item text-center text-danger">인기글을 불러오는 중 오류가 발생했습니다.</li>');
        }
    });
}

// 시간 경과 계산 (공지사항 파일에서 가져옴)
function calculateTimeAgo(date) {
    const now = new Date();
    const diffMs = now - date;
    const diffMins = Math.floor(diffMs / 60000);
    const diffHours = Math.floor(diffMs / 3600000);
    const diffDays = Math.floor(diffMs / 86400000);

    if (diffMins < 1) return '방금 전';
    if (diffMins < 60) return `${diffMins}분 전`;
    if (diffHours < 24) return `${diffHours}시간 전`;
    return `${diffDays}일 전`;
}

// HTML 이스케이프된 문자열을 원래대로 복원하는 함수
function unescapeHTML(text) {
    if (!text) return '';
    // jQuery의 .html()을 사용하여 안전하게 디코딩
    return $('<div>').html(text).text();
}
</script>