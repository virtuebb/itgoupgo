package com.itgoupgo.community.common.model.vo;

public class PageInfo {

	private int listCount;
	private int currentPage;
	private int pageLimit;
	private int boardLimit;
	
	private int maxPage;
	private int startPage;
	private int endPage;
	
	private int startRow;
	private int endRow;
	

	// 기본 생성자
	public PageInfo() {}

	// ✅ 4개 파라미터 생성자 추가 (페이징 자동 계산)
	public PageInfo(int listCount, int currentPage, int pageLimit, int boardLimit) {
		this.listCount = listCount;
		this.currentPage = currentPage;
		this.pageLimit = pageLimit;
		this.boardLimit = boardLimit;
		
		// maxPage 계산: 총 페이지 수
		this.maxPage = (int)Math.ceil((double)listCount / boardLimit);
		
		// startPage 계산: 페이징바의 시작 번호
		this.startPage = ((currentPage - 1) / pageLimit) * pageLimit + 1;
		
		// endPage 계산: 페이징바의 끝 번호
		this.endPage = startPage + pageLimit - 1;
		
		// endPage가 maxPage를 초과하지 않도록 조정
		if(endPage > maxPage) {
			endPage = maxPage;
		}
		
		// startRow, endRow 계산 (Oracle ROWNUM 방식)
		this.startRow = (currentPage - 1) * boardLimit + 1;
		this.endRow = currentPage * boardLimit;
	}

	// 전체 9개 매개변수를 받는 생성자 (기존)
	public PageInfo(int listCount, int currentPage, int pageLimit, int boardLimit,
					int maxPage, int startPage, int endPage, 
					int startRow, int endRow) {
		this.listCount = listCount;
		this.currentPage = currentPage;
		this.pageLimit = pageLimit;
		this.boardLimit = boardLimit;
		this.maxPage = maxPage;
		this.startPage = startPage;
		this.endPage = endPage;
		this.startRow = startRow;
		this.endRow = endRow;
	}

	// Getter / Setter (기존 그대로)
	public int getListCount() {
		return listCount;
	}

	public void setListCount(int listCount) {
		this.listCount = listCount;
	}

	public int getCurrentPage() {
		return currentPage;
	}

	public void setCurrentPage(int currentPage) {
		this.currentPage = currentPage;
	}

	public int getPageLimit() {
		return pageLimit;
	}

	public void setPageLimit(int pageLimit) {
		this.pageLimit = pageLimit;
	}

	public int getBoardLimit() {
		return boardLimit;
	}

	public void setBoardLimit(int boardLimit) {
		this.boardLimit = boardLimit;
	}

	public int getMaxPage() {
		return maxPage;
	}

	public void setMaxPage(int maxPage) {
		this.maxPage = maxPage;
	}

	public int getStartPage() {
		return startPage;
	}

	public void setStartPage(int startPage) {
		this.startPage = startPage;
	}

	public int getEndPage() {
		return endPage;
	}

	public void setEndPage(int endPage) {
		this.endPage = endPage;
	}

	public int getStartRow() {
		return startRow;
	}

	public void setStartRow(int startRow) {
		this.startRow = startRow;
	}

	public int getEndRow() {
		return endRow;
	}

	public void setEndRow(int endRow) {
		this.endRow = endRow;
	}
	
	@Override
	public String toString() {
		return "PageInfo [listCount=" + listCount + ", currentPage=" + currentPage + ", pageLimit=" + pageLimit
				+ ", boardLimit=" + boardLimit + ", maxPage=" + maxPage + ", startPage=" + startPage + ", endPage="
				+ endPage + ", startRow=" + startRow + ", endRow=" + endRow + "]";
	}
}