package com.itgoupgo.community.study.model.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.study.model.vo.StudyBoardBbs;
import com.itgoupgo.community.study.model.vo.StudyBoardReply;

@Repository
public class StudyBoardDao {

    @Autowired
    private SqlSessionTemplate sqlSession;

    /**
     * 1. 게시글 목록 전체 개수 조회 (검색 및 카테고리 조건 포함)
     * study-mapper.xml의 selectListCount 호출
     */
    public int selectListCount(Map<String, Object> condition) {
        return sqlSession.selectOne("studyMapper.selectListCount", condition);
    }

    /**
     * 2. 페이징 처리된 게시글 목록 조회
     * Map에 페이징 정보와 검색 조건을 담아 전달합니다.
     * study-mapper.xml의 selectStudyList 호출
     */
    public List<StudyBoardBbs> selectStudyList(Map<String, Object> map) {
        return sqlSession.selectList("studyMapper.selectStudyList", map);
    }
    
    /**
     * 3. 게시글 상세 조회 (조회수 증가 미포함)
     * study-mapper.xml의 selectStudyBbs 호출
     */
    public StudyBoardBbs selectStudyBbs(int studyNo) {
    	return sqlSession.selectOne("studyMapper.selectStudyBbs", studyNo);
    }
    
    /**
     * 4. 게시글 조회수 증가
     * study-mapper.xml의 increaseStudyViewCount 호출
     */
    public int increaseStudyViewCount(int studyNo) {
    		return sqlSession.update("studyMapper.increaseStudyViewCount", studyNo);
    }

    /**
     * 5. 게시글 등록
     * study-mapper.xml의 insertStudyBbs 호출
     */
    public int insertStudyBbs(StudyBoardBbs sBbs) {
        return sqlSession.insert("studyMapper.insertStudyBbs", sBbs);
    }
    
    /**
     * 6. 게시글 수정
     * study-mapper.xml의 updateStudyBbs 호출
     */
    public int updateStudyBbs(StudyBoardBbs sBbs) {
    		return sqlSession.update("studyMapper.updateStudyBbs", sBbs);
    }
    
    /**
     * 7. 게시글 삭제 (논리적 삭제)
     * study-mapper.xml의 deleteStudyBbs 호출
     */
    public int deleteStudyBbs(int studyNo) {
    		return sqlSession.update("studyMapper.deleteStudyBbs", studyNo);
    }
    
    // ===================================
    // 🌟 댓글 기능 (StudyBoardReply)
    // ===================================
    
    /**
     * 8. 댓글 목록 조회
     * study-mapper.xml의 selectReplyList 호출
     * @param studyNo 댓글이 달린 게시글 번호
     * @return 댓글 목록
     */
    public List<StudyBoardReply> selectReplyList(int studyNo) {
    		return sqlSession.selectList("studyMapper.selectReplyList", studyNo);
    }
    
    /**
     * 9. 댓글 등록
     * study-mapper.xml의 insertReply 호출
     * @param reply 등록할 댓글 정보 (replyContent, memberNo, studyNo 포함)
     * @return 등록된 행의 개수 (1)
     */
    public int insertReply(StudyBoardReply reply) {
    		return sqlSession.insert("studyMapper.insertReply", reply);
    }
    
    /**
     * 10. 댓글 수정
     * study-mapper.xml의 updateReply 호출
     * @param replyNo 수정할 댓글 번호
     * @param memberNo 작성자 회원 번호
     * @param replyContent 수정할 댓글 내용
     * @return 수정된 행의 개수 (1)
     */
    public int updateReply(int replyNo, int memberNo, String replyContent) {
    		HashMap<String, Object> paramMap = new HashMap<>();
    		paramMap.put("replyNo", replyNo);
    		paramMap.put("memberNo", memberNo);
    		paramMap.put("replyContent", replyContent);
    		return sqlSession.update("studyMapper.updateReply", paramMap);
    }
    
    /**
     * 11. 댓글 삭제 (논리적 삭제)
     * study-mapper.xml의 deleteReply 호출
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제된 행의 개수 (1)
     */
    public int deleteReply(int replyNo) {
    		return sqlSession.update("studyMapper.deleteReply", replyNo);
    }
    
    /**
     * 12. 게시글 번호 기준, 연관된 모든 댓글 논리적 삭제
     * study-mapper.xml의 deleteReplyByStudyNo 호출
     */
    public int deleteReplyByStudyNo(int studyNo) {
        return sqlSession.update("studyMapper.deleteReplyByStudyNo", studyNo);
    }
}