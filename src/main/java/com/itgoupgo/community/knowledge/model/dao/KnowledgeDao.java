package com.itgoupgo.community.knowledge.model.dao;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.knowledge.model.vo.KnowledgeAttachment;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeBbs;
import com.itgoupgo.community.knowledge.model.vo.Reply;

/**
 * 지식공유 게시판 Data Access Object (DAO)
 * MyBatis를 이용해 DB에 직접 접근하여 CRUD 작업을 수행합니다.
 */
@Repository
public class KnowledgeDao {

    /**
     * 게시글 목록 조회 (페이징 및 검색 적용 - knowledge-mapper 사용)
     */
    public ArrayList<KnowledgeBbs> selectList(SqlSessionTemplate sqlSession, Map<String, Object> paramMap) {
        return (ArrayList)sqlSession.selectList("knowledgeMapper.selectKnowledgeList", paramMap);
    }
    
    /**
     * 게시글 목록 조회 (관리자용 페이징 - admin-mapper 사용)
     */
    public ArrayList<KnowledgeBbs> selectListForAdmin(SqlSessionTemplate sqlSession, Map<String, Object> paramMap) {
        return (ArrayList)sqlSession.selectList("adminMapper.selectKnowledgeList", paramMap);
    }

    /**
     * 전체 게시글 개수 조회 (검색 조건 포함 - knowledge-mapper 사용)
     */
    public int selectListCount(SqlSessionTemplate sqlSession, Map<String, String> searchMap) {
        return sqlSession.selectOne("knowledgeMapper.selectListCount", searchMap);
    }
    
    /**
     * 전체 게시글 개수 조회 (관리자용 - admin-mapper 사용)
     */
    public int selectListCountForAdmin(SqlSessionTemplate sqlSession) {
        return sqlSession.selectOne("adminMapper.selectKnowledgeListCount");
    }

    /**
     * 게시글 조회수 증가
     */
    public int increaseCount(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return sqlSession.update("knowledgeMapper.increaseCount", knowledgeNo);
    }
    
    /**
     * 게시글 상세 조회
     */
    public KnowledgeBbs selectKnowledgeBbs(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return sqlSession.selectOne("knowledgeMapper.selectKnowledgeBbs", knowledgeNo);
    }
    
    /**
     * 첨부파일 상세조회
     */
    public KnowledgeAttachment selectAttachment(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return sqlSession.selectOne("knowledgeMapper.selectKnowledgeAttachment", knowledgeNo);
    }
    
    /**
     * 게시글 등록
     */
    public int insertKnowledge(SqlSessionTemplate sqlSession, KnowledgeBbs k) {
        return sqlSession.insert("knowledgeMapper.insertKnowledgeBbs", k);
    }
    
    /**
     * 첨부파일 등록
     */
    public int insertAttachment(SqlSessionTemplate sqlSession, KnowledgeAttachment at) {
        return sqlSession.insert("knowledgeMapper.insertKnowledgeAttachment", at);
    }
    
    /**
     * 게시글 수정
     */
    public int updateKnowledge(SqlSessionTemplate sqlSession, KnowledgeBbs k) {
        return sqlSession.update("knowledgeMapper.updateKnowledgeBbs", k);
    }
    
    /**
     * 첨부파일 수정
     */
    public int updateAttachment(SqlSessionTemplate sqlSession, KnowledgeAttachment at) {
        return sqlSession.update("knowledgeMapper.updateKnowledgeAttachment", at);
    }
    
    /**
     * 게시글 삭제 (DELETE_STATUS 업데이트)
     */
    public int deleteKnowledgeBbs(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return sqlSession.update("adminMapper.deleteKnowledgeBbs", knowledgeNo);
    }
    
    /**
     * 게시글 일괄 삭제
     */
    public int deleteKnowledgeBbsCheck(SqlSessionTemplate sqlSession, List<Integer> bbsNoList) {
        return sqlSession.update("adminMapper.deleteKnowledgeBbsCheck", bbsNoList);
    }
    
    /**
     * 댓글 조회
     */
    public ArrayList<Reply> selectReplyList(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return (ArrayList)sqlSession.selectList("knoReplyMapper.selectReplyList", knowledgeNo);
    }

    /**
     * 댓글 등록
     */
    public int insertReply(SqlSessionTemplate sqlSession, Reply reply) {
        return sqlSession.insert("knoReplyMapper.insertReply", reply);
    }
    
    /**
     * 댓글 수정
     */
    public int updateReply(SqlSessionTemplate sqlSession, Reply reply) {
        return sqlSession.update("knoReplyMapper.updateReply", reply);
    }
    
    /**
     * 댓글 삭제
     */
    public int deleteReply(SqlSessionTemplate sqlSession, Reply reply) {
        return sqlSession.update("knoReplyMapper.deleteReply", reply);
    }
    
    /**
     * 파일 번호로 첨부파일 조회
     */
    public KnowledgeAttachment selectAttachmentByFileNo(SqlSessionTemplate sqlSession, int fileNo) {
        return sqlSession.selectOne("knowledgeMapper.selectAttachmentByFileNo", fileNo);
    }
    
    /**
     * 게시글 번호 기준, 연관된 모든 댓글 논리적 삭제
     */
    public int deleteReplyByKnowledgeNo(SqlSessionTemplate sqlSession, int knowledgeNo) {
        return sqlSession.update("knowledgeMapper.deleteReplyByKnowledgeNo", knowledgeNo);
    }
}