<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<style>
/* 푸터 메뉴 링크 호버 스타일 수정: 검은색/어두운 계열 유지 */
footer .list-inline-item a, footer .footer-info a {
    /* 기본 색상은 인라인 스타일에서 상속받거나 클래스로 지정 (아래 CSS에서 처리) */
    transition: opacity 0.3s ease, color 0.3s ease; /* 전환 효과 유지 */
    color: #555555; /* 정보 텍스트 색상과 비슷하게 지정 */
}
footer .list-inline-item a:hover, footer .footer-info a:hover {
    opacity: 0.7; /* 투명도 조절 */
    /* 검은색 계열로 hover 효과를 주기 위해 색상을 명시적으로 지정 */
    color: #111111 !important; /* 더 진한 검은색으로 변경 */
}
/* 푸터 기본 정보 스타일 */
.footer-info {
    font-size: 0.85rem; /* 정보 텍스트 크기 축소 */
    line-height: 1.6; /* 줄 간격 설정 */
    color: #555555; /* 텍스트 색상 */
}
.footer-info strong {
    font-weight: 600;
    color: #333333;
    margin-right: 5px;
}
</style>
<footer class="text-center py-5 mt-5 border-top"
        style="background-color: var(--footer-bg); color: #333333; transition: background-color 0.4s ease, color 0.4s ease;">
    <div class="container">
        <div class="row align-items-start">
            <div class="col-md-3 text-md-start mb-4 mb-md-0">
                <a href="/community" class="d-inline-block mb-3">
                    <img src="/community/resources/images/itgoupgo_logo.png" alt="ITGOUPGO Logo" style="height: 60px;">
                </a>
                <div class="footer-info">
                    <p class="mb-1">© 2025 ITGOUPGO. All rights reserved.</p>
                    <p class="mb-0">취업을 향한 여정, ITGOUPGO와 함께하세요!</p>
                </div>
            </div>
            <div class="col-md-5 mb-4 mb-md-0 text-md-start">
                <h6 class="text-uppercase fw-bold mb-3">필수 안내</h6>
                <ul class="list-inline mb-0">
                    <li class="list-inline-item me-3"><a href="#" class="text-decoration-none text-dark">이용 약관</a></li>
                    <li class="list-inline-item me-3"><a href="#" class="text-decoration-none text-dark">개인정보처리방침</a></li>
                    <li class="list-inline-item me-3"><a href="#" class="text-decoration-none text-dark">운영정책</a></li>
                    <li class="list-inline-item"><a href="#" class="text-decoration-none text-dark">FAQ</a></li>
                </ul>
            </div>
            <div class="col-md-4 text-md-start">
                <h6 class="text-uppercase fw-bold mb-3">ITGOUPGO 취준생 커뮤니티</h6>
                <div class="footer-info">
                    <p>
                        <strong>주소</strong> 서울특별시 강남구 테헤란로 123 (역삼동, 개발자빌딩 10층)
                    </p>
                    <p>
                        <strong>대표</strong> 김개발 | <strong>사업자등록번호</strong> 123-45-67890
                    </p>
                    <p>
                        <strong>연락처</strong> 02-1234-5678 |
                        <strong>이메일</strong> <a href="mailto:contact@itgoupgo.com" class="text-decoration-none text-dark">contact@itgoupgo.com</a>
                    </p>
                    <p class="mt-2 mb-0">
                        <a href="#" class="text-decoration-none text-dark">회사소개</a> |
                        <a href="#" class="text-decoration-none text-dark">인재채용</a>
                    </p>
                </div>
            </div>
        </div>
    </div>
</footer>