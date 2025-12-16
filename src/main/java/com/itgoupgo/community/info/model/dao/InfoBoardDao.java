package com.itgoupgo.community.info.model.dao;

import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.info.model.vo.InfoBoardBbs;
import com.itgoupgo.community.info.model.vo.InfoBoardFile;
import com.itgoupgo.community.info.model.vo.InfoBoardReply;

@Repository
public class InfoBoardDao {

    @Autowired
    private SqlSessionTemplate sqlSession;

    /**
     * 1. 게시글 목록 전체 개수 조회 (검색 및 카테고리 조건 포함)
     * info-mapper.xml의 selectListCount 호출
     */
    public int selectListCount(Map<String, Object> condition) {
        return sqlSession.selectOne("infoMapper.selectListCount", condition);
    }

    /**
     * 2. 페이징 처리된 게시글 목록 조회
     * Map에 페이징 정보와 검색 조건을 담아 전달합니다.
     * info-mapper.xml의 selectInfoList 호출
     */
    public List<InfoBoardBbs> selectInfoList(Map<String, Object> map) {
        return sqlSession.selectList("infoMapper.selectInfoList", map);
    }
    
    /**
     * 3. 조회수 증가
     * info-mapper.xml의 increaseInfoBbsCount 호출
     */
    public int increaseInfoBbsCount(int infoNo) {
    	return sqlSession.update("infoMapper.increaseInfoBbsCount", infoNo);
    }
    
    /**
     * 4. 게시글 상세 조회
     * info-mapper.xml의 selectInfoBbs 호출
     */
    public InfoBoardBbs selectInfoBbs(int infoNo) {
    	return sqlSession.selectOne("infoMapper.selectInfoBbs", infoNo);
    }

    /**
     * 5. 게시글에 첨부된 파일 목록 조회 (게시글 번호 기준)
     * info-mapper.xml의 selectInfoFileList 호출
     */
    public List<InfoBoardFile> selectInfoFileList(int infoNo) {
        return sqlSession.selectList("infoMapper.selectInfoFileList", infoNo);
    }

    /**
     * 6. 새 게시글 등록
     * Mapper에서 <selectKey>를 통해 infoNo가 InfoBoardBbs 객체에 셋팅됩니다.
     * info-mapper.xml의 insertInfoBbs 호출
     */
    public int insertInfoBbs(InfoBoardBbs infoBbs) {
    	return sqlSession.insert("infoMapper.insertInfoBbs", infoBbs);
    }
    
    /**
     * 7. 첨부 파일 정보 등록 (개별 파일 처리)
     * info-mapper.xml의 insertInfoFile 호출
     * 참고: 파일 리스트를 DAO에서 반복문 처리하는 것은 서비스 레이어로 이동하는 것이 좋습니다.
     * 현재 DAO 구조를 유지하기 위해 List<InfoBoardFile> 대신 단일 InfoBoardFile을 처리하는 방식으로 간소화하고,
     * 기존 List 처리 로직은 주석으로 남겨둡니다. (XML은 단일 파일 INSERT이므로)
     */
    public int insertInfoFile(InfoBoardFile file) {
        return sqlSession.insert("infoMapper.insertInfoFile", file);
    }
    /*
     * (원래 List를 받았던 메서드)
     * public int insertInfoFile(List<InfoBoardFile> fileList) {
     * int result = 0;
     * for (InfoBoardFile file : fileList) {
     * result += sqlSession.insert("infoMapper.insertInfoFile", file);
     * }
     * return result;
     * }
     */
    
    /**
     * 8. 파일 번호로 단일 파일 정보 조회 (다운로드용)
     * info-mapper.xml의 selectInfoFile 호출
     * (기존 selectInfoFileList(int fileNo) 메서드명 변경: Mapper ID에 맞춰 selectInfoFile로 수정)
     */
    public InfoBoardFile selectInfoFile(int fileNo) {
    	return sqlSession.selectOne("infoMapper.selectInfoFile", fileNo);
    }
    
    /**
     * 9. 게시글 내용 수정
     * info-mapper.xml의 updateInfoBbs 호출
     */
    public int updateInfoBbs(InfoBoardBbs infoBbs) {
    	return sqlSession.update("infoMapper.updateInfoBbs", infoBbs);
    }

    /**
     * 10. 첨부 파일 논리적 삭제 (수정 시 특정 파일 제거, 파일 번호 기준)
     * info-mapper.xml의 deleteInfoFile 호출
     */
    public int deleteInfoFile(int fileNo) {
        return sqlSession.update("infoMapper.deleteInfoFile", fileNo);
    }
    
    /**
     * 11. 게시글 논리적 삭제
     * info-mapper.xml의 deleteInfoBbs 호출
     */
    public int deleteInfoBbs(int infoNo) {
    		return sqlSession.update("infoMapper.deleteInfoBbs", infoNo);
    }
    
    /**
     * 12. 게시글 번호 기준, 연관된 모든 파일 논리적 삭제
     * info-mapper.xml의 deleteInfoFileByInfoNo 호출
     */
    public int deleteInfoFileByInfoNo(int infoNo) {
        return sqlSession.update("infoMapper.deleteInfoFileByInfoNo", infoNo);
    }
    
    /**
     * 11. 북마크 상태 확인 (infoNo, memberNo 기준)
     * info-mapper.xml의 checkBookmarkStatus 호출
     * @param map (infoNo, memberNo)
     * @return 1 (북마크 됨) 또는 0 (북마크 안 됨)
     */
    public int checkBookmarkStatus(Map<String, Object> map) {
        return sqlSession.selectOne("infoMapper.checkBookmarkStatus", map);
    }

    /**
     * 12. 북마크 등록 (infoNo, memberNo 기준)
     * info-mapper.xml의 insertBookmark 호출
     * @param map (infoNo, memberNo)
     * @return 등록된 행의 개수 (1)
     */
    public int insertBookmark(Map<String, Object> map) {
        return sqlSession.insert("infoMapper.insertBookmark", map);
    }

    /**
     * 13. 북마크 삭제 (infoNo, memberNo 기준)
     * info-mapper.xml의 deleteBookmark 호출
     * @param map (infoNo, memberNo)
     * @return 삭제된 행의 개수 (1)
     */
    public int deleteBookmark(Map<String, Object> map) {
        return sqlSession.delete("infoMapper.deleteBookmark", map);
    }
    
    // ===================================
    // 🌟 댓글 기능 (InfoReply)
    // ===================================
    
    /**
     * 14. 댓글 목록 조회
     * info-mapper.xml의 selectReplyList 호출
     * @param infoNo 댓글이 달린 게시글 번호
     * @return 댓글 목록
     */
    public List<InfoBoardReply> selectReplyList(int infoNo) {
    		return sqlSession.selectList("infoMapper.selectReplyList", infoNo);
    }
    
    /**
     * 15. 댓글 등록
     * info-mapper.xml의 insertReply 호출
     * @param reply 등록할 댓글 정보 (replyContent, memberNo, infoNo 포함)
     * @return 등록된 행의 개수 (1)
     */
    public int insertReply(InfoBoardReply reply) {
    		return sqlSession.insert("infoMapper.insertReply", reply);
    }
    
    /**
     * 16. 댓글 수정
     * info-mapper.xml의 updateReply 호출
     * @param paramMap (replyNo, memberNo, replyContent)
     * @return 수정된 행의 개수 (1)
     */
    public int updateReply(Map<String, Object> paramMap) {
    		return sqlSession.update("infoMapper.updateReply", paramMap);
    }
    
    /**
     * 17. 댓글 삭제 (논리적 삭제)
     * info-mapper.xml의 deleteReply 호출
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제된 행의 개수 (1)
     */
    public int deleteReply(int replyNo) {
    		return sqlSession.update("infoMapper.deleteReply", replyNo);
    }
    
    /**
     * 18. 게시글 번호 기준, 연관된 모든 댓글 논리적 삭제
     * info-mapper.xml의 deleteReplyByInfoNo 호출
     */
    public int deleteReplyByInfoNo(int infoNo) {
        return sqlSession.update("infoMapper.deleteReplyByInfoNo", infoNo);
    }
}