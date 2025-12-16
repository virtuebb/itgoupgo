package com.itgoupgo.community.common.template;

/**
 * 페이징 처리를 위한 데이터 클래스
 * 기존 PageInfo 역할을 대체하여 사용
 */
public class Pagination {
    
    // 페이징에 필요한 7개의 변수
    private int listCount;      // 총 게시글 개수
    private int currentPage;    // 현재 페이지
    private int pageLimit;      // 페이지 하단에 보여질 페이징바의 최대 개수
    private int boardLimit;     // 한 페이지에 보여질 게시글의 최대 개수
    
    private int maxPage;        // 가장 마지막 페이지
    private int startPage;      // 페이징바의 시작 수
    private int endPage;        // 페이징바의 끝 수
    
    // 기본 생성자
    public Pagination() {}
    
    // 전체 필드를 받는 생성자
    public Pagination(int listCount, int currentPage, int pageLimit, int boardLimit,
                     int maxPage, int startPage, int endPage) {
        this.listCount = listCount;
        this.currentPage = currentPage;
        this.pageLimit = pageLimit;
        this.boardLimit = boardLimit;
        this.maxPage = maxPage;
        this.startPage = startPage;
        this.endPage = endPage;
    }
    
    /**
     * 4개의 기본 변수를 받아서 나머지 3개를 계산하는 생성자
     * Service에서 new Pagination(currentPage, listCount, pageLimit, boardLimit) 형태로 사용
     */
    public Pagination(int currentPage, int listCount, int pageLimit, int boardLimit) {
        this.listCount = listCount;
        this.currentPage = currentPage;
        this.pageLimit = pageLimit;
        this.boardLimit = boardLimit;
        
        // maxPage 계산
        this.maxPage = (int)Math.ceil((double)listCount / boardLimit);
        
        // startPage 계산
        this.startPage = (currentPage - 1) / pageLimit * pageLimit + 1;
        
        // endPage 계산
        this.endPage = startPage + pageLimit - 1;
        
        // endPage가 maxPage를 초과하지 않도록 조정
        if(endPage > maxPage) {
            endPage = maxPage;
        }
    }
    
    // Getter 메서드들
    public int getListCount() {
        return listCount;
    }
    
    public int getCurrentPage() {
        return currentPage;
    }
    
    public int getPageLimit() {
        return pageLimit;
    }
    
    public int getBoardLimit() {
        return boardLimit;
    }
    
    public int getMaxPage() {
        return maxPage;
    }
    
    public int getStartPage() {
        return startPage;
    }
    
    public int getEndPage() {
        return endPage;
    }
    
    // Setter 메서드들
    public void setListCount(int listCount) {
        this.listCount = listCount;
    }
    
    public void setCurrentPage(int currentPage) {
        this.currentPage = currentPage;
    }
    
    public void setPageLimit(int pageLimit) {
        this.pageLimit = pageLimit;
    }
    
    public void setBoardLimit(int boardLimit) {
        this.boardLimit = boardLimit;
    }
    
    public void setMaxPage(int maxPage) {
        this.maxPage = maxPage;
    }
    
    public void setStartPage(int startPage) {
        this.startPage = startPage;
    }
    
    public void setEndPage(int endPage) {
        this.endPage = endPage;
    }
    
    @Override
    public String toString() {
        return "Pagination [listCount=" + listCount + ", currentPage=" + currentPage 
                + ", pageLimit=" + pageLimit + ", boardLimit=" + boardLimit 
                + ", maxPage=" + maxPage + ", startPage=" + startPage 
                + ", endPage=" + endPage + "]";
    }
    
    /**
     * 기존 코드 호환성을 위한 static 메서드
     * PageInfo 대신 Pagination 객체를 반환
     * @deprecated 새 코드에서는 생성자를 직접 사용하세요
     */
    public static Pagination getPageInfo(int listCount, int currentPage, 
                                         int pageLimit, int boardLimit) {
        return new Pagination(currentPage, listCount, pageLimit, boardLimit);
    }
}