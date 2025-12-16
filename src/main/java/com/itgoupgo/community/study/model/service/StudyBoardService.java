package com.itgoupgo.community.study.model.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.study.model.dao.StudyBoardDao;
import com.itgoupgo.community.study.model.vo.StudyBoardBbs;
import com.itgoupgo.community.study.model.vo.StudyBoardReply;


// Service 인터페이스 없이 단일 클래스로 구현
@Service
public class StudyBoardService { 
    
    @Autowired
    private StudyBoardDao studyBoardDao;
    
    /**
     * 1. 게시글 목록 전체 개수 조회 (검색 조건 포함)
     */
    public int selectBoardListCount(Map<String, Object> condition) {
        return studyBoardDao.selectListCount(condition);
    }

    /**
     * 2. 페이징 처리된 게시글 목록 조회
     */
    public List<StudyBoardBbs> selectBoardList(Pagination pi, Map<String, Object> condition) {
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
    		
        List<StudyBoardBbs> list = studyBoardDao.selectStudyList(paramMap);
        
        return list;
    }
    
    /**
     * 3. 게시글 상세 조회 (+ 조회수 증가)
     * 조회수 증가와 상세 조회는 하나의 트랜잭션으로 묶는다.
     */
    @Transactional
    public StudyBoardBbs selectBoardBbs(int studyNo) {
    	
    	// 1. 조회수 증가
    	int result = studyBoardDao.increaseStudyViewCount(studyNo);
    	
	    	if (result > 0) {
	    		// 2. 게시글 상세 조회
	    		return studyBoardDao.selectStudyBbs(studyNo);
	    	} else {
	    		// 조회수 증가 실패 시 (데이터베이스 오류 등), null 또는 예외 처리
	    		throw new RuntimeException("게시글 조회수 증가에 실패했습니다.");
	    	}
    }
    
    /**
     * 4. 게시글 등록 (트랜잭션)
     */
    @Transactional
    public boolean insertStudyBbs(StudyBoardBbs sBbs) {
    		int result = studyBoardDao.insertStudyBbs(sBbs);
    	
	    	if(result > 0) {
	    		// 파일 기능은 제외되었으므로, 게시글 등록만 처리
	    		return true;
	    	} else {
	    		return false;
	    	}
    }
    
    /**
     * 5. 게시글 수정 (트랜잭션)
     */
    @Transactional
    public boolean updateStudyBbs(StudyBoardBbs sBbs) {
    	int result = studyBoardDao.updateStudyBbs(sBbs);
    	
	    	if(result > 0) {
	    		// 파일 기능은 제외되었으므로, 게시글 수정만 처리
	    		return true;
	    	} else {
	    		return false;
	    	}
    }
    
    /**
     * 6. 게시글 삭제 (논리적 삭제)
     * @param studyNo 삭제할 게시글 번호
     * @return 삭제 성공 여부
     */
    @Transactional
    public void deleteStudyBbs(int studyNo) {
        // 1. 해당 게시글의 모든 댓글 삭제 상태 변경
        studyBoardDao.deleteReplyByStudyNo(studyNo);
        
        // 2. 게시글 삭제 상태 변경
        int result = studyBoardDao.deleteStudyBbs(studyNo);
        
        if(result == 0) {
            throw new RuntimeException("게시글 삭제에 실패했습니다. (DB UPDATE 실패)");
        }
    }
    
    // ===================================
    // 🌟 댓글 기능
    // ===================================
    
    /**
     * 7. 댓글 목록 조회
     * @param studyNo 게시글 번호
     * @return 댓글 목록
     */
    public List<StudyBoardReply> selectReplyList(int studyNo) {
	    	return studyBoardDao.selectReplyList(studyNo);
	}
    
    /**
     * 8. 댓글 등록 (INSERT)
     * @param reply 등록할 댓글 정보
     * @return 등록 성공 여부 (true/false)
     */
    @Transactional
    public boolean insertReply(StudyBoardReply reply) {
	    	int result = studyBoardDao.insertReply(reply);
	    	return result > 0;
    }
    
    /**
     * 9. 댓글 수정 (UPDATE)
     * @param replyNo 수정할 댓글 번호
     * @param memberNo 작성자 회원 번호
     * @param replyContent 수정할 댓글 내용
     * @return 수정 성공 여부 (true/false)
     */
    @Transactional
    public boolean updateReply(int replyNo, int memberNo, String replyContent) {
	    	int result = studyBoardDao.updateReply(replyNo, memberNo, replyContent);
	    	return result > 0;
    }
    
    /**
     * 10. 댓글 삭제 (논리적 삭제, UPDATE)
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제 성공 여부 (true/false)
     */
    @Transactional
    public boolean deleteReply(int replyNo) {
	    	int result = studyBoardDao.deleteReply(replyNo);
	    	return result > 0;
    }
    
}