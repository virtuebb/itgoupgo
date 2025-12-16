package com.itgoupgo.community.it.model.crawler;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

import com.itgoupgo.community.it.model.vo.ItBbs;

/**
 * 네이버 IT/과학 섹션 뉴스 크롤러 (기자명 + 본문 수집)
 */
public class NaverItNewsCrawler {

    private static final String NAVER_IT_URL = "https://news.naver.com/section/105";

    public List<ItBbs> crawlLatestNews() {
        List<ItBbs> newsList = new ArrayList<>();
        
        System.out.println("========== 크롤링 시작 ==========");
        System.out.println("URL: " + NAVER_IT_URL);

        try {
            // 1. 네이버 IT 섹션 페이지 접속
            Document doc = Jsoup.connect(NAVER_IT_URL)
                                .userAgent("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36")
                                .timeout(15000)
                                .get();

            System.out.println("페이지 연결 성공!");

            // 2. 기사 목록 선택
            Elements items = doc.select("div.sa_item");
            if (items.isEmpty()) items = doc.select("li.sa_item");
            if (items.isEmpty()) items = doc.select("ul.sa_list > li");
            
            System.out.println("최종 발견된 기사 아이템 수: " + items.size());

            int count = 0;
            for (Element item : items) {
                if (count >= 15) break; // 최신 15개만 (본문 크롤링은 시간이 걸림)
                
                try {
                    // 제목 및 링크
                    Element titleTag = item.selectFirst("a.sa_text_title");
                    if (titleTag == null) titleTag = item.selectFirst("a[href*=news.naver.com]");
                    if (titleTag == null) continue;
                    
                    String title = titleTag.text().trim();
                    String link = titleTag.attr("abs:href");
                    
                    if (title.isEmpty() || link.isEmpty()) continue;
                    
                    System.out.println("\n[" + (count + 1) + "] 제목: " + title);
                    
                    // 언론사
                    Element pressTag = item.selectFirst("a.sa_text_press");
                    if (pressTag == null) pressTag = item.selectFirst("div.sa_text_press");
                    String newspaper = (pressTag != null) ? pressTag.text().trim() : "IT뉴스";
                    
                    // 썸네일
                    String thumbnail = extractThumbnail(item);
                    
                    // ⭐ 원본 기사에서 기자명 + 본문 크롤링
                    String[] articleData = crawlArticleDetail(link);
                    String reporter = articleData[0];  // 기자명
                    String content = articleData[1];   // 본문
                    
                    System.out.println("    언론사: " + newspaper);
                    System.out.println("    기자: " + reporter);
                    System.out.println("    본문 길이: " + content.length() + "자");
                    
                    // ItBbs 객체 생성
                    ItBbs itNews = new ItBbs();
                    itNews.setItTitle(truncate(title, 100));
                    itNews.setItContent(truncate(content, 3900)); // 링크도 포함할 공간 확보
                    itNews.setThumbnail(truncate(thumbnail, 500));
                    itNews.setReporter(truncate(reporter, 15));
                    itNews.setNewspaper(truncate(newspaper, 30));
                    itNews.setItCreateDate(new Date(System.currentTimeMillis()));
                    itNews.setItDeleteStatus("N");
                    
                    newsList.add(itNews);
                    count++;
                    
                    // 네이버 서버 부담 줄이기 위해 잠시 대기
                    Thread.sleep(500);
                    
                } catch (Exception e) {
                    System.err.println("개별 기사 처리 오류: " + e.getMessage());
                    continue;
                }
            }
            
            System.out.println("\n========== 크롤링 완료 ==========");
            System.out.println("총 수집된 뉴스: " + newsList.size() + "개");
            
        } catch (Exception e) {
            System.err.println("크롤링 오류: " + e.getMessage());
            e.printStackTrace();
        }

        return newsList;
    }
    
    /**
     * 원본 기사 페이지에서 기자명과 본문 추출
     */
    private String[] crawlArticleDetail(String articleUrl) {
        String reporter = "기자미상";
        String content = "";
        
        try {
            Document newsDoc = Jsoup.connect(articleUrl)
                                    .userAgent("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36")
                                    .timeout(8000)
                                    .get();
            
            // 1. 기자명 추출 (여러 패턴 시도)
            Element reporterEl = newsDoc.selectFirst("em.media_end_head_journalist_name");
            if (reporterEl == null) {
                reporterEl = newsDoc.selectFirst("span.byline_s");
            }
            if (reporterEl == null) {
                reporterEl = newsDoc.selectFirst("span.article_writer");
            }
            if (reporterEl == null) {
                reporterEl = newsDoc.selectFirst("p.journalist");
            }
            if (reporterEl == null) {
                reporterEl = newsDoc.selectFirst("em.byline");
            }
            
            if (reporterEl != null) {
                reporter = reporterEl.text().trim();
                // "기자" 텍스트 제거
                reporter = reporter.replace("기자", "").trim();
                // 이메일 제거
                reporter = reporter.replaceAll("[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}", "").trim();
            }
            
            System.out.println("    기자명 추출: " + reporter);
            
            // 2. 본문 내용 추출 (여러 셀렉터 시도)
            Element articleBody = newsDoc.selectFirst("#newsct_article");
            if (articleBody == null) {
                articleBody = newsDoc.selectFirst("div#articleBodyContents");
            }
            if (articleBody == null) {
                articleBody = newsDoc.selectFirst("div.article_body");
            }
            if (articleBody == null) {
                articleBody = newsDoc.selectFirst("div#articeBody");
            }
            if (articleBody == null) {
                articleBody = newsDoc.selectFirst("div.news_end_body_content");
            }
            
            if (articleBody != null) {
                // 불필요한 요소 제거
                articleBody.select("script, style, iframe, .ad, .advertisement").remove();
                articleBody.select("strong.media_end_summary").remove(); // 요약문 제거
                articleBody.select("em.img_desc").remove(); // 이미지 설명 제거
                
                content = articleBody.text().trim();
                
                // 특수 문자 정리
                content = content.replaceAll("\\s+", " "); // 연속 공백 제거
                content = content.replaceAll("// flash.*?}", ""); // Flash 관련 스크립트 제거
                
                // 본문이 너무 길면 요약
                if (content.length() > 3000) {
                    content = content.substring(0, 3000) + "...\n\n[원문 링크: " + articleUrl + "]";
                } else {
                    content += "\n\n[원문 링크: " + articleUrl + "]";
                }
            } else {
                content = "[본문을 가져올 수 없습니다]\n\n[원문 링크: " + articleUrl + "]";
            }
            
        } catch (Exception e) {
            System.err.println("    기사 상세 크롤링 오류: " + e.getMessage());
            content = "[본문을 가져올 수 없습니다]\n\n[원문 링크: " + articleUrl + "]";
        }
        
        return new String[]{reporter, content};
    }
    
    /**
     * 썸네일 이미지 추출
     */
    private String extractThumbnail(Element item) {
        String thumbnail = "";
        Element imgTag = item.selectFirst("img");
        if (imgTag != null) {
            thumbnail = imgTag.attr("data-src");
            if (thumbnail.isEmpty()) thumbnail = imgTag.attr("src");
            if (thumbnail.isEmpty()) thumbnail = imgTag.attr("data-lazy-src");
            
            // 상대 URL을 절대 URL로 변환
            if (!thumbnail.isEmpty() && !thumbnail.startsWith("http")) {
                thumbnail = "https:" + thumbnail;
            }
        }
        return thumbnail;
    }
    
    /**
     * 문자열 길이 제한
     */
    private String truncate(String str, int maxLength) {
        if (str == null) return "";
        return str.length() > maxLength ? str.substring(0, maxLength) : str;
    }
    
    /**
     * 테스트용 더미 데이터 생성
     */
    public List<ItBbs> createDummyNews() {
        List<ItBbs> dummyList = new ArrayList<>();
        
        System.out.println("========== 더미 데이터 생성 시작 ==========");
        
        String[] titles = {
            "AI 기술의 새로운 혁신, GPT-5 출시 예정",
            "삼성전자, 차세대 갤럭시 폴더블 공개",
            "테슬라, 완전 자율주행 기술 상용화 임박",
            "애플, 비전 프로 2세대 개발 중",
            "구글, 양자컴퓨터 상용화 발표"
        };
        
        String[] newspapers = {"전자신문", "디지털타임스", "IT조선", "ZDNet Korea", "테크M"};
        String[] reporters = {"김민수", "이영희", "박지원", "최준호", "정수진"};
        String[] contents = {
            "인공지능 기술이 급속도로 발전하면서 GPT-5의 출시가 임박했다는 소식이 전해졌다. 업계 관계자들은 이번 모델이 이전 버전보다 훨씬 향상된 성능을 보일 것으로 기대하고 있다.",
            "삼성전자가 새로운 폴더블 스마트폰을 공개했다. 화면 크기와 내구성이 대폭 개선되었으며, 멀티태스킹 기능도 강화되었다.",
            "테슬라의 완전 자율주행 기술이 상용화 단계에 접어들었다. 안전성 테스트를 통과하면서 곧 일반 소비자들도 이용할 수 있을 전망이다.",
            "애플이 비전 프로의 차세대 모델을 개발 중이라는 소식이 전해졌다. 더 가볍고 배터리 성능이 개선된 제품이 될 것으로 보인다.",
            "구글이 양자컴퓨터 기술의 상용화를 발표했다. 이는 컴퓨팅 산업에 혁명적인 변화를 가져올 것으로 예상된다."
        };
        
        for (int i = 0; i < titles.length; i++) {
            ItBbs dummy = new ItBbs();
            dummy.setItTitle(titles[i]);
            dummy.setItContent(contents[i] + "\n\n[원문 링크: https://news.naver.com/test/" + i + "]");
            dummy.setThumbnail("https://via.placeholder.com/300x200");
            dummy.setReporter(reporters[i]);
            dummy.setNewspaper(newspapers[i]);
            dummy.setItCreateDate(new Date(System.currentTimeMillis()));
            dummy.setItDeleteStatus("N");
            
            dummyList.add(dummy);
        }
        
        System.out.println("더미 데이터 " + dummyList.size() + "개 생성 완료");
        
        return dummyList;
    }
}