package com.itgoupgo.community.info.model.vo;

/**
 * 정보 공유 게시판 목록 검색 및 필터링 조건을 담기 위한 VO
 * - 카테고리 필터, 검색 타입, 검색 키워드를 담당
 */
public class InfoSearchCondition {
    
    // 카테고리 필터링 값 (예: '팁', '노하우' 등)
    private String infoCategory;
    
    // 검색 타입 (예: "title", "content", "writer" 중 하나)
    private String searchType;
    
    // 사용자가 입력한 검색 키워드
    private String searchKeyword;

    // --- 기본 생성자 ---
    public InfoSearchCondition() {}

    // --- 매개변수 생성자 (필요 시 추가) ---
    public InfoSearchCondition(String infoCategory, String searchType, String searchKeyword) {
        this.infoCategory = infoCategory;
        this.searchType = searchType;
        this.searchKeyword = searchKeyword;
    }

    // --- Getter / Setter ---
    public String getInfoCategory() {
        return infoCategory;
    }

    public void setInfoCategory(String infoCategory) {
        this.infoCategory = infoCategory;
    }

    public String getSearchType() {
        return searchType;
    }

    public void setSearchType(String searchType) {
        this.searchType = searchType;
    }

    public String getSearchKeyword() {
        return searchKeyword;
    }

    public void setSearchKeyword(String searchKeyword) {
        this.searchKeyword = searchKeyword;
    }

    // --- toString() ---
    @Override
    public String toString() {
        return "InfoSearchCondition [infoCategory=" + infoCategory + ", searchType=" + searchType
                + ", searchKeyword=" + searchKeyword + "]";
    }
}