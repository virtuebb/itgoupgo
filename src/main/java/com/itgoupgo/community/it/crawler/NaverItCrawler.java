package com.itgoupgo.community.it.crawler;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

import com.itgoupgo.community.it.model.vo.ItBbs;

public class NaverItCrawler {

    public static List<ItBbs> getItNewsList() {
        List<ItBbs> newsList = new ArrayList<>();

        try {
            String url = "https://news.naver.com/section/105"; // IT/과학 섹션
            Document doc = Jsoup.connect(url).get();

            Elements items = doc.select("div.sa_item"); // 기사 목록 요소

            for (Element item : items) {
                ItBbs it = new ItBbs();

                // 제목
                Element titleEl = item.selectFirst("a.sa_text_title");
                it.setItTitle(titleEl != null ? titleEl.text() : "");

                // 링크
                String link = titleEl != null ? titleEl.attr("href") : "";
                it.setItContent(link); // 임시로 링크를 itContent에 저장 (또는 나중에 상세보기에서 사용)

                // 썸네일
                Element imgEl = item.selectFirst("img");
                it.setThumbnail(imgEl != null ? imgEl.attr("src") : null);

                // 신문사
                Element pressEl = item.selectFirst("a.sa_text_press");
                it.setNewspaper(pressEl != null ? pressEl.text() : "");

                // 기자
                Element reporterEl = item.selectFirst("span.sa_text_writer");
                it.setReporter(reporterEl != null ? reporterEl.text() : "");

                // 날짜
                Element dateEl = item.selectFirst("span.sa_text_datetime");
                if (dateEl != null) {
                    // 오늘 날짜로 변환해서 저장 (Date형이라서)
                    it.setItCreateDate(new Date(System.currentTimeMillis()));
                }

                newsList.add(it);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return newsList;
    }
}
