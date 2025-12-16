package com.itgoupgo.community.study.model.vo;

/**
 * 스터디 모집 게시판 목록 검색 및 필터링 조건을 담기 위한 VO
 * - 카테고리 필터, 검색 타입, 검색 키워드를 담당
 * (InfoSearchCondition.java 구조 준수)
 */
public class StudySearchCondition {
    
    // 카테고리 필터링 값 (예: 'Frontend', 'Backend' 등)
    private String studyCategory;
    
    // 검색 타입 (예: "title", "content", "writer" 중 하나)
    private String searchType;
    
    // 사용자가 입력한 검색 키워드
    private String searchKeyword;

    // --- 기본 생성자 ---
    public StudySearchCondition() {}

    // --- 매개변수 생성자 (필요 시 추가) ---
    public StudySearchCondition(String studyCategory, String searchType, String searchKeyword) {
        this.studyCategory = studyCategory;
        this.searchType = searchType;
        this.searchKeyword = searchKeyword;
    }

    // --- Getter / Setter ---
    public String getStudyCategory() {
        return studyCategory;
    }

    public void setStudyCategory(String studyCategory) {
        this.studyCategory = studyCategory;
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

    @Override
    public String toString() {
        return "StudySearchCondition [studyCategory=" + studyCategory + ", searchType=" + searchType
                + ", searchKeyword=" + searchKeyword + "]";
    }
}