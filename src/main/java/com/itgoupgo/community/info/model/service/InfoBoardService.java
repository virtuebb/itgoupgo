package com.itgoupgo.community.info.model.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.info.model.dao.InfoBoardDao;
import com.itgoupgo.community.info.model.vo.InfoBoardBbs;
import com.itgoupgo.community.info.model.vo.InfoBoardFile;
import com.itgoupgo.community.info.model.vo.InfoBoardReply;



// Service 인터페이스 없이 단일 클래스로 구현
@Service
public class InfoBoardService { 
    
    @Autowired
    private InfoBoardDao infoBoardDao;
    
    /**
     * 1. 게시글 목록 전체 개수 조회 (검색 조건 포함)
     */
    public int selectBoardListCount(Map<String, Object> condition) {
        return infoBoardDao.selectListCount(condition);
    }

    /**
     * 2. 페이징 처리된 게시글 목록 조회
     */
    public List<InfoBoardBbs> selectBoardList(Pagination pi, Map<String, Object> condition) {
    		// Pagination 객체 수정 없이 Getter를 활용하여 startRow, endRow 계산
        int currentPage = pi.getCurrentPage();
        int boardLimit = pi.getBoardLimit();

        // 1. DB 조회에 필요한 startRow, endRow 계산
        int startRow = (currentPage - 1) * boardLimit + 1;
        int endRow = startRow + boardLimit - 1;

        // 2. DAO로 전달할 Map 생성 및 데이터 추가 (핵심 수정)
        // condition 맵의 내용을 모두 paramMap에 복사 (평탄화)
        Map<String, Object> paramMap = new HashMap<>(condition); 
        
        // 페이징 정보를 paramMap에 추가
        paramMap.put("startRow", startRow); 
        paramMap.put("endRow", endRow);  
        
        // DAO로 전달되는 최종 파라미터 확인
//        System.out.println("---------------------------------------------");
//        System.out.println("[DEBUG/Service] DAO 파라미터(Map): " + paramMap);
//        System.out.println("---------------------------------------------");
        
        // =========================================================
        // 🌟 [핵심 수정] DAO 호출 결과를 'list' 변수에 저장합니다.
        List<InfoBoardBbs> list = infoBoardDao.selectInfoList(paramMap);
        
        // 🌟 [디버그 로그] list 변수를 사용합니다.
//        System.out.println("---------------------------------------------");
//        System.out.println("[DEBUG/Service] DAO 파라미터(Map): " + paramMap);
//        System.out.println("[DEBUG/Service] selectBoardList 결과 개수: " + list.size() + "개"); 
//        System.out.println("---------------------------------------------");
        // =========================================================
        
        return list; // list를 반환합니다.
    }

    /**
     * 3. 게시글 상세 조회 (+ 조회수 증가)
     * 하나의 트랜잭션으로 조회수 증가와 게시글 조회를 묶습니다.
     */
    @Transactional
    public InfoBoardBbs selectBoardDetailAndIncreaseCount(int infoNo) {
        
        // 1. 조회수 증가
        int result = infoBoardDao.increaseInfoBbsCount(infoNo);
        
        InfoBoardBbs infoBbs = null;
        
        if (result > 0) {
            // 2. 게시글 상세 조회
            infoBbs = infoBoardDao.selectInfoBbs(infoNo);
            
            if (infoBbs != null) {
                // 3. 첨부 파일 목록 조회 후 VO에 셋팅
                List<InfoBoardFile> fileList = infoBoardDao.selectInfoFileList(infoNo);
                infoBbs.setFileList(fileList);
            }
        }
        
        return infoBbs;
    }
    
    /**
     * 4. 게시글 상세 조회 (조회수 증가 X) - 주로 수정 폼에서 사용
     */
    public InfoBoardBbs selectBoardDetail(int infoNo) {
        InfoBoardBbs infoBbs = infoBoardDao.selectInfoBbs(infoNo);
        if (infoBbs != null) {
            List<InfoBoardFile> fileList = infoBoardDao.selectInfoFileList(infoNo);
            infoBbs.setFileList(fileList);
        }
        return infoBbs;
    }


    /**
     * 5. 새 게시글 등록 (파일 첨부 포함)
     * 게시글 등록과 파일 정보 등록을 하나의 트랜잭션으로 묶습니다.
     */
    @Transactional
    public void insertBoard(InfoBoardBbs infoBbs, List<InfoBoardFile> fileList) {
        
        // 1. 게시글 등록 (infoNo가 infoBbs 객체에 셋팅됨)
        int infoResult = infoBoardDao.insertInfoBbs(infoBbs);
        
        if (infoResult == 0) {
            throw new RuntimeException("게시글 등록에 실패했습니다.");
        }
        
        // 2. 파일 목록이 있다면 파일 정보 등록
        if (fileList != null && !fileList.isEmpty()) {
            
        	int insertedCount = 0;
            // 등록된 infoNo를 파일 객체들에 셋팅
            for (InfoBoardFile file : fileList) {
                file.setInfoNo(infoBbs.getInfoNo()); // 게시글 등록 시 생성된 INFO_NO 사용
            
                insertedCount += infoBoardDao.insertInfoFile(file);
            }

            if (insertedCount != fileList.size()) {
                throw new RuntimeException("첨부 파일 정보 등록에 실패했습니다.");
            }
        }
    }

    /**
     * 6. 게시글 수정 (내용 수정, 기존 파일 논리적 삭제, 새 파일 정보 등록)
     * 모든 수정을 하나의 트랜잭션으로 묶습니다.
     */
    @Transactional
    public void updateBoard(InfoBoardBbs infoBbs, List<InfoBoardFile> newFileList, String[] delFileNoArr) {
        
        // 1. 게시글 내용 수정
        int bbsResult = infoBoardDao.updateInfoBbs(infoBbs);
        System.out.println("LOG:: Bbs UPDATE 결과 (1이면 성공): " + bbsResult); // 로그 1
        
        if (bbsResult == 0) {
            throw new RuntimeException("게시글 내용 수정에 실패했습니다.");
        }
        
        // 2. 파일 삭제 (논리적)
        if (delFileNoArr != null && delFileNoArr.length > 0) {
            int deletedFileCount = 0;
            for (String fileNoStr : delFileNoArr) {
	            	try {
	                    int fileNo = Integer.parseInt(fileNoStr); // ⚠️ 여기서 예외 발생 가능성
	                    deletedFileCount += infoBoardDao.deleteInfoFile(fileNo);
	            } catch (NumberFormatException e) {
	                    // 🌟 [추가] 로그를 출력하고 강제 롤백!
	                    System.err.println("LOG:: 파일 번호 변환 실패 (NumberFormatException) - 값: " + fileNoStr);
	                    throw new RuntimeException("파일 번호 변환 오류로 롤백합니다.", e);
	            }
            }
            System.out.println("LOG:: 파일 DELETE 결과: " + deletedFileCount + "개");
        }
        
        // 3. 새로운 파일 등록
        if (newFileList != null && !newFileList.isEmpty()) {
            
        	int insertedCount = 0;
        	
            // 게시글 번호 셋팅 (infoBbs에서 가져온 133번이 여기에 셋팅됩니다)
            for (InfoBoardFile file : newFileList) {
                file.setInfoNo(infoBbs.getInfoNo()); 
                // 🌟 [수정] 파일 등록 시도 전 로그: newFileList의 크기와 현재 파일명 확인
                System.out.println("LOG:: 파일 INSERT 시도 - Total Files: " + newFileList.size() + ", OriginName: " + file.getOriginName());
            
                // DAO 메서드 이름: insertInfoFile
                insertedCount += infoBoardDao.insertInfoFile(file);
            }
            
            System.out.println("LOG:: 파일 INSERT 결과: " + insertedCount + "개"); // 로그 4
            
            if (insertedCount != newFileList.size()) {
                throw new RuntimeException("새 첨부 파일 정보 등록에 실패했습니다.");
            }
        }
        
        System.out.println("LOG:: 트랜잭션 최종 성공. DB 반영 예정."); // 로그 5
    }

    /**
     * 7. 게시글 삭제 (논리적 삭제)
     */
    @Transactional
    public void deleteBoard(int infoNo) {
        // 1. 댓글 논리적 삭제
        infoBoardDao.deleteReplyByInfoNo(infoNo);
        
        // 2. 첨부 파일 논리적 삭제
        infoBoardDao.deleteInfoFileByInfoNo(infoNo);
        
        // 3. 게시글 논리적 삭제
        int bbsResult = infoBoardDao.deleteInfoBbs(infoNo);
        
        if (bbsResult == 0) {
            throw new RuntimeException("게시글 삭제에 실패했습니다.");
        }
    }
    
    /**
     * 8. 파일 번호로 파일 정보 조회 (파일 다운로드용)
     * - Mapper 쿼리 ID: selectInfoFile (단일 파일 조회 기능으로 사용)
     */
    public InfoBoardFile selectInfoFile(int fileNo) {
        return infoBoardDao.selectInfoFile(fileNo); // DAO에 이 이름으로 만들 예정
    }
    
 // ----------------------------------------------------
    // [북마크 (스크랩) 기능]
    // ----------------------------------------------------

    /**
     * 8. 북마크 상태 확인 (detailView 로직용)
     * @param infoNo 게시글 번호
     * @param memberNo 회원 번호
     * @return true/false
     */
    public boolean checkBookmarkStatus(int infoNo, int memberNo) {
        Map<String, Object> map = new HashMap<>();
        map.put("infoNo", infoNo);
        map.put("memberNo", memberNo);
        
        // DAO를 통해 쿼리 실행
        int count = infoBoardDao.checkBookmarkStatus(map);
        return count > 0;
    }

    /**
     * 9. 북마크 토글 (AJAX 호출용)
     * @param infoNo 게시글 번호
     * @param memberNo 회원 번호
     * @return "INSERTED" 또는 "DELETED"
     */
    @Transactional
    public String bookmarkToggle(int infoNo, int memberNo) {
        Map<String, Object> map = new HashMap<>();
        map.put("infoNo", infoNo);
        map.put("memberNo", memberNo);

        // 1. 현재 북마크 상태 확인
        if (infoBoardDao.checkBookmarkStatus(map) > 0) {
            // 2. 북마크 되어있다면 -> 삭제 (DELETE)
            int result = infoBoardDao.deleteBookmark(map);
            if (result > 0) {
                return "DELETED";
            } else {
                throw new RuntimeException("북마크 삭제에 실패했습니다.");
            }
        } else {
            // 3. 북마크 안 되어있다면 -> 등록 (INSERT)
            int result = infoBoardDao.insertBookmark(map);
            if (result > 0) {
                return "INSERTED";
            } else {
                throw new RuntimeException("북마크 등록에 실패했습니다.");
            }
        }
    }
    
    // ===================================
    // 🌟 댓글 기능
    // ===================================
    
    /**
     * 10. 댓글 목록 조회
     * @param infoNo 게시글 번호
     * @return 댓글 목록
     */
    public List<InfoBoardReply> selectReplyList(int infoNo) {
    		return infoBoardDao.selectReplyList(infoNo);
    }
    
    /**
     * 11. 댓글 등록 (INSERT)
     * @param reply 등록할 댓글 정보
     * @return 등록 성공 여부 (true/false)
     */
    @Transactional
    public boolean insertReply(InfoBoardReply reply) {
    		int result = infoBoardDao.insertReply(reply);
    		return result > 0;
    }
    
    /**
     * 12. 댓글 수정 (UPDATE)
     * @param replyNo 수정할 댓글 번호
     * @param memberNo 작성자 회원 번호
     * @param replyContent 수정할 댓글 내용
     * @return 수정 성공 여부 (true/false)
     */
    @Transactional
    public boolean updateReply(int replyNo, int memberNo, String replyContent) {
    		HashMap<String, Object> paramMap = new HashMap<>();
    		paramMap.put("replyNo", replyNo);
    		paramMap.put("memberNo", memberNo);
    		paramMap.put("replyContent", replyContent);
    		int result = infoBoardDao.updateReply(paramMap);
    		return result > 0;
    }
    
    /**
     * 13. 댓글 삭제 (UPDATE - 논리적 삭제)
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제 성공 여부 (true/false)
     */
    @Transactional
    public boolean deleteReply(int replyNo) {
    		int result = infoBoardDao.deleteReply(replyNo);
    		return result > 0;
    }
}