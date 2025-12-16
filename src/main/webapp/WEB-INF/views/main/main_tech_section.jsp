<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<style>
/* ---------------------------------------------------- */
/* 1. 섹션 타이틀 및 레이아웃 통일 */
/* ---------------------------------------------------- */
.tech-section {
    /* 캐러셀 버튼이 섹션 바깥으로 나올 수 있도록 relative 포지셔닝을 유지합니다. */
    position: relative; 
    margin-bottom: 3rem;
}

/* 섹션 타이틀 (공지사항/인기글과 동일하게 진한 연보라색 계열로 통일) */
.tech-section .section-title {
    font-size: 1.5rem;
    font-weight: bold;
    color: #483d8b; /* 진한 연보라색 계열로 통일 */
    margin-bottom: 1.5rem;
}

/* 더 보기 버튼 스타일 */
.tech-section .btn-more {
    border-color: #A094F2;
    color: #483d8b;
    transition: all 0.2s ease;
}

.tech-section .btn-more:hover {
    background-color: #483d8b;
    color: white;
}

/* ---------------------------------------------------- */
/* 2. 캐러셀 버튼 스타일 개선 (배경 제거, 보라색 아이콘, 외곽으로 이동) */
/* ---------------------------------------------------- */

/* 캐러셀 컨트롤 버튼 (좌우 화살표) 스타일 */
.carousel-control-prev,
.carousel-control-next {
    width: 50px; 
    background-color: transparent; /* 배경색 제거 */
    opacity: 0.8; /* 기본 투명도 설정 (항상 보이도록) */
    transition: all 0.3s ease;
}

/* ✅ 위치 조정 요청 반영: 캐러셀 경계선 바깥으로 이동하여 겹치게 만듭니다. */
/* left: 0px 대신, 음수 값을 주어 캐러셀 영역 밖으로 버튼을 빼냅니다. */
.carousel-control-prev {
    left: -25px; /* 왼쪽으로 20px 이동 */
}
.carousel-control-next {
    right: -25px; /* 오른쪽으로 20px 이동 */
}

.carousel-control-prev:hover,
.carousel-control-next:hover {
    opacity: 1; /* 호버 시에만 더 명확하게 */
}

/* 화살표 아이콘 색상 및 크기 조정 */
.carousel-control-prev-icon,
.carousel-control-next-icon {
    filter: none; 
    background-image: none; /* Bootstrap의 기본 배경 이미지 제거 */
    width: 1.5rem; 
    height: 1.5rem;
    color: #483d8b; /* 진한 보라색 계열로 통일 */
    font-size: 1.8rem;
}

/* Font Awesome 아이콘을 사용하여 명확하게 표시 */
.carousel-control-prev-icon::before {
    content: "\f053"; /* fa-chevron-left */
    font-family: 'Font Awesome 6 Free';
    font-weight: 900;
    color: #483d8b;
}

.carousel-control-next-icon::before {
    content: "\f054"; /* fa-chevron-right */
    font-family: 'Font Awesome 6 Free';
    font-weight: 900;
    color: #483d8b;
}


/* 캐러셀 내부 카드 컨테이너에 좌우 패딩을 주어 화살표 공간 확보 */
/* 화살표가 외부로 이동했으므로, 이 내부 패딩은 카드 정렬을 위한 용도로만 남겨둡니다. 
   캐러셀 내부 카드들의 좌우 여백을 줄여 전체 너비를 확보합니다. */
.carousel-inner-cards {
    padding-left: 10px; 
    padding-right: 10px;
}

/* ---------------------------------------------------- */
/* 3. 카드 스타일 통일 (공지사항/인기글과 유사한 효과) */
/* ---------------------------------------------------- */
.tech-section .card {
    border: 1px solid var(--border-gray);
    border-radius: 0.6rem; 
    transition: all 0.3s ease;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05); 
    height: 100%;
}

/* 카드 호버 효과: 공지사항/인기글과 동일 */
.tech-section .card:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(160, 148, 242, 0.15); 
}

.tech-section .card-img-top {
    height: 180px; 
    object-fit: cover;
    border-top-left-radius: 0.6rem;
    border-top-right-radius: 0.6rem;
}

.tech-section .card-title {
    font-size: 1.1rem;
    font-weight: bold;
    /* 2줄로 제목 길이 제한 */
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    height: 3.2em; 
}

.tech-section .card-text {
    font-size: 0.95rem;
    color: #6c757d;
    /* 3줄로 내용 길이 제한 */
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    height: 4.5em; 
}

.tech-section .card-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background-color: #f8f9fa;
    border-top: 1px solid #eee;
    padding: 0.75rem 1rem;
    font-size: 0.85rem;
}

.tech-section .card-footer i {
    color: #A0A0A0; 
    margin-right: 5px;
}

/* ---------------------------------------------------- */
/* 4. 반응형 디자인 개선 (모바일에서 1개씩 슬라이드) */
/* ---------------------------------------------------- */

@media (max-width: 767.98px) {
    /* 모바일에서는 버튼을 다시 캐러셀 내부로 완전히 들여와서 화면 잘림 방지 */
    .carousel-control-prev {
        left: 0;
    }
    .carousel-control-next {
        right: 0;
    }
    
    .carousel-control-prev,
    .carousel-control-next {
        width: 30px;
        opacity: 0.9;
    }

    .carousel-control-prev-icon,
    .carousel-control-next-icon {
        width: 1.2rem;
        height: 1.2rem;
        font-size: 1.5rem;
    }
}
</style>

<section class="tech-section">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="section-title mb-0 fw-bold"><i class="fa-solid fa-code me-2"></i>테크 지식 / 뉴스</h2>
        <a href="it/list" class="btn btn-sm btn-more">더 보기 <i class="fa-solid fa-arrow-right-long"></i></a>
    </div>

    <div id="techCarousel" class="carousel slide" data-bs-touch="true" data-bs-interval="false">
        
        <!-- 캐러셀 인디케이터 -->
        <c:set var="totalItems" value="${fn:length(itList)}" />
        <c:set var="slideCount" value="${(totalItems + 2) / 3}" /> 
        <div class="carousel-indicators">
            <c:forEach begin="0" end="${slideCount - 1}" varStatus="loop">
                <button type="button" data-bs-target="#techCarousel" data-bs-slide-to="${loop.index}" 
                    class="${loop.index == 0 ? 'active' : ''}" 
                    aria-current="${loop.index == 0 ? 'true' : 'false'}" 
                    aria-label="Slide ${loop.index + 1}"></button>
            </c:forEach>
        </div>

        <div class="carousel-inner">
            <c:forEach var="it" items="${itList}" varStatus="status">
                
                <c:if test="${status.index % 3 == 0}">
                    <div class="carousel-item ${status.index == 0 ? 'active' : ''}">
                        <!-- container 클래스를 제거하고 내부 패딩으로 대체 -->
                        <div class="row g-4 justify-content-center carousel-inner-cards">
                </c:if>

                        <!-- col-md-4: 데스크톱에서 3개씩, col-12: 모바일에서 1개씩 (Bootstrap 기본 동작) -->
                        <div class="col-md-4 col-12">
                            <a href="it/detail?no=${it.itNo}" class="text-decoration-none text-dark d-block h-100">
                                <div class="card h-100">
                                    <!-- 썸네일 -->
                                    <img src="${it.thumbnail != null ? it.thumbnail : pageContext.request.contextPath}/resources/images/placeholder-300x150.svg"
                                        class="card-img-top" alt="뉴스 이미지 ${status.index + 1}"
                                        onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/resources/images/placeholder-300x150.svg';">
                                    <div class="card-body">
                                        <!-- 제목 -->
                                        <h5 class="card-title fw-bold">${it.itTitle}</h5>
                                        <!-- 내용 (HTML 태그 제거 및 길이 제한) -->
                                        <p class="card-text">${fn:replace(it.itContent, '<[^>]*>', '')}</p>
                                    </div>
                                    <div class="card-footer text-muted">
                                        <small class="text-muted">${it.reporter != null ? it.reporter : it.newspaper}</small>
                                        <div class="text-end">
                                            <i class="fa-solid fa-eye"></i> ${it.itView}
                                        </div>
                                    </div>
                                </div>
                            </a>
                        </div>

                <c:if test="${(status.index + 1) % 3 == 0 || status.last}">
                        </div> 
                    </div> 
                </c:if>
                
            </c:forEach>
        </div> 
        
        <!-- Prev Button -->
        <button class="carousel-control-prev" type="button" data-bs-target="#techCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">이전</span>
        </button>
        <!-- Next Button -->
        <button class="carousel-control-next" type="button" data-bs-target="#techCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">다음</span>
        </button>
    </div>
</section>