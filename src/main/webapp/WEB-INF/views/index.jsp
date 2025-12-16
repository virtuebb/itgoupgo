<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ITGOUPGO 취준생 커뮤니티</title>
<link rel="icon" href="${ pageContext.request.contextPath }/images/it.png" type="image/png">
<style>
html, body {
    margin: 0;
    padding: 0;
    background-color: #ffffff;
    font-family: 'Pretendard', 'Noto Sans KR', sans-serif;
    color: #212529;
    line-height: 1.6;
}

/* ===== 공통 색상 ===== */
:root {
    --main-color: #A094F2;
    --text-dark: #212529;
    --text-light: #6c757d;
    --border-gray: #e9ecef;
}

/* ===== Hero Section ===== */
.hero-section {
    background: 
        linear-gradient(rgba(0, 0, 0, 0.45), rgba(0, 0, 0, 0.45)),
        url("${pageContext.request.contextPath}/resources/images/main.jpg") center/cover no-repeat;
    color: white;
    text-align: center;
    padding: 120px 20px;
    position: relative;
}

.hero-title {
    font-size: 2.8rem;
    font-weight: 800;
    opacity: 0;
    transform: translateY(20px);
    animation: fadeUp 1s ease-out forwards;
}

.hero-title::after {
    content: "";
    display: block;
    width: 80px;
    height: 4px;
    background-color: var(--main-color);
    margin: 16px auto 0;
    border-radius: 2px;
}

.hero-sub {
    font-size: 1.1rem;
    margin-top: 10px;
    opacity: 0;
    transform: translateY(20px);
    animation: fadeUp 1s ease-out 0.3s forwards;
    color: rgba(255, 255, 255, 0.85);
}

/* ===== 공통 섹션 ===== */
.section {
    padding: 70px 0;
    background-color: #ffffff;
}

.container {
    width: 90%;
    max-width: 1200px;
    margin: 0 auto;
}

/* 2열 구성 */
.two-column {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 2rem;
}

/* 그리드 아이템이 텍스트에 의해 확장되지 않도록 설정 */
.two-column > div {
    min-width: 0; /* 그리드 아이템이 최소 너비보다 작아질 수 있도록 허용 */
    overflow: hidden; /* 콘텐츠가 그리드 경계를 벗어나지 않도록 */
    display: flex;
    flex-direction: column;
}

@media (max-width: 992px) {
    .two-column {
        grid-template-columns: 1fr;
        gap: 3rem;
    }
}

/* ===== 섹션 타이틀 ===== */
.section-title {
    font-size: 1.6rem;
    font-weight: 700;
    color: var(--main-color);
    border-left: 5px solid var(--main-color);
    padding-left: 12px;
    margin-bottom: 1.2rem;
}

/* ===== 카드 스타일 ===== */
.card {
    border: 1px solid var(--border-gray);
    border-radius: 12px;
    padding: 20px;
    transition: all 0.3s ease;
    background-color: #fff;
}

.card:hover {
    transform: translateY(-4px);
    box-shadow: 0 6px 18px rgba(160, 148, 242, 0.15);
}

/* ===== 버튼 ===== */
.btn-primary {
    background-color: var(--main-color);
    color: #fff;
    border: none;
    padding: 10px 22px;
    border-radius: 8px;
    cursor: pointer;
    font-weight: 600;
    transition: background 0.3s ease;
}

.btn-primary:hover {
    background-color: #8d84e8;
}

/* ===== 링크 ===== */
a {
    color: var(--main-color);
    text-decoration: none;
    transition: color 0.3s ease;
}

a:hover {
    color: #7c6fe5;
}

/* ===== 푸터 ===== */
footer {
    background-color: #f8f9fa;
    color: var(--text-light);
    padding: 40px 0;
    text-align: center;
    font-size: 0.9rem;
    border-top: 1px solid var(--border-gray);
}

/* Fade animation */
@keyframes fadeUp {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
</style>
</head>
<body>

    <!-- ✅ 메뉴바 -->
    <jsp:include page="common/menubar.jsp" />

    <!-- ✅ Hero Section -->
    <section class="hero-section">
        <h1 class="hero-title">ITGOUPGO에 오신 것을 환영합니다!</h1>
        <p class="hero-sub">취업 준비생들을 위한 정보공유 & 스터디 플랫폼</p>
    </section>

    <!-- ✅ 인기글 + 공지사항 2열 섹션 -->
    <section class="section">
        <div class="container two-column">
            <!-- 왼쪽: 인기글 -->
            <div>
                <jsp:include page="main/main_hot_posts.jsp" />
            </div>

            <!-- 오른쪽: 공지사항 -->
            <div>
                <jsp:include page="main/main_notice.jsp" />
            </div>
        </div>
    </section>

    <!-- ✅ 최신글 섹션 -->
    <section class="section">
        <div class="container">
            <jsp:include page="main/main_new_section.jsp" />
        </div>
    </section>

    <!-- ✅ IT 뉴스 섹션 -->
    <section class="section">
        <div class="container">
            <jsp:include page="main/main_tech_section.jsp" />
        </div>
    </section>

    <!-- ✅ 푸터 -->
    <jsp:include page="common/footer.jsp" />

	<!-- Tawk.to -->
    <script type="text/javascript">
        var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
        (function(){
        var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
        s1.async=true;
        s1.src='https://embed.tawk.to/690d6bc6a2e13a195dc6492c/1j9e6q0ib';
        s1.charset='UTF-8';
        s1.setAttribute('crossorigin','*');
        s0.parentNode.insertBefore(s1,s0);
        })();
    </script>
</body>
</html>
