package com.itgoupgo.community.knowledge.model.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.knowledge.model.dao.KnowledgeDao;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeAttachment;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeBbs;
import com.itgoupgo.community.knowledge.model.vo.Reply;

/**
 * 지식공유 게시판 Service Layer
 * 비즈니스 로직을 처리하고 트랜잭션을 관리합니다.
 */
@Service
public class KnowledgeService {
    
    @Autowired
    private SqlSessionTemplate sqlSession;
    
    @Autowired
    private KnowledgeDao knowledgeDao;
    
    /**
     * 전체 게시글 개수 조회 (검색 조건 포함)
     */
    public int selectListCount(Map<String, String> searchMap) {
        return knowledgeDao.selectListCount(sqlSession, searchMap);
    }
    
    /**
     * 전체 게시글 개수 조회 (검색 조건 없음 - 관리자용)
     */
    public int selectListCount() {
        return knowledgeDao.selectListCountForAdmin(sqlSession);
    }
    
    /**
     * 게시글 목록 조회 (페이징 및 검색 적용)
     */
    public ArrayList<KnowledgeBbs> selectList(Pagination pi, Map<String, String> searchMap) {
        int startRow = (pi.getCurrentPage() - 1) * pi.getBoardLimit() + 1;
        int endRow = startRow + pi.getBoardLimit() - 1;
        
        Map<String, Object> paramMap = new HashMap<>();
        paramMap.put("startRow", startRow);
        paramMap.put("endRow", endRow);
        paramMap.put("category", searchMap.get("category"));
        paramMap.put("searchType", searchMap.get("searchType"));  // ✅ 이 줄 추가!
        paramMap.put("keyword", searchMap.get("keyword"));
        
        return knowledgeDao.selectList(sqlSession, paramMap);
    }
    
    /**
     * 게시글 목록 조회 (관리자용 - admin-mapper 사용, 페이징 포함)
     */
    public ArrayList<KnowledgeBbs> selectList(int currentPage) {
        // 페이징 계산 (한 페이지당 10개)
        int boardLimit = 10;
        int startRow = (currentPage - 1) * boardLimit + 1;
        int endRow = currentPage * boardLimit;
        
        Map<String, Object> paramMap = new HashMap<>();
        paramMap.put("startRow", startRow);
        paramMap.put("endRow", endRow);
        
        return knowledgeDao.selectListForAdmin(sqlSession, paramMap);
    }
    
    /**
     * 게시글 조회수 증가
     */
    public int increaseCount(int knowledgeNo) {
        return knowledgeDao.increaseCount(sqlSession, knowledgeNo);
    }
    
    /**
     * 게시글 상세 조회
     */
    public KnowledgeBbs selectKnowledgeBbs(int knowledgeNo) {
        return knowledgeDao.selectKnowledgeBbs(sqlSession, knowledgeNo);
    }
    
    /**
     * 첨부파일 조회
     */
    public KnowledgeAttachment selectAttachment(int knowledgeNo) {
        return knowledgeDao.selectAttachment(sqlSession, knowledgeNo);
    }
    
    /**
     * 수정용 게시글 조회
     */
    public KnowledgeBbs selectKnowledgeForUpdate(int knowledgeNo) {
        KnowledgeBbs know = knowledgeDao.selectKnowledgeBbs(sqlSession, knowledgeNo);
        if (know != null) {
            KnowledgeAttachment at = knowledgeDao.selectAttachment(sqlSession, knowledgeNo);
            know.setAttachment(at);
        }
        return know;
    }
    
    /**
     * 게시글 등록 (첨부파일 포함)
     */
    @Transactional
    public int insertKnowledge(KnowledgeBbs k, KnowledgeAttachment at) {
        int result = knowledgeDao.insertKnowledge(sqlSession, k);
        
        if (result > 0 && at != null) {
            at.setRefBno(k.getKnowledgeNo());
            result = knowledgeDao.insertAttachment(sqlSession, at);
        }
        
        return result;
    }
    
    /**
     * 게시글 수정 (첨부파일 포함)
     */
    @Transactional
    public int updateKnowledge(KnowledgeBbs k) {
        int result = knowledgeDao.updateKnowledge(sqlSession, k);
        
        if (result > 0 && k.getAttachment() != null) {
            KnowledgeAttachment at = k.getAttachment();
            
            // 새 파일이 있는 경우
            if (at.getChangeName() != null && !at.getChangeName().isEmpty()) {
                if (at.getFileNo() > 0) {
                    // 기존 파일 수정
                    result = knowledgeDao.updateAttachment(sqlSession, at);
                } else {
                    // 새 파일 등록
                    at.setRefBno(k.getKnowledgeNo());
                    result = knowledgeDao.insertAttachment(sqlSession, at);
                }
            }
        }
        
        return result;
    }
    
    /**
     * 게시글 삭제
     */
    @Transactional
    public int deleteKnowledgeBbs(int knowledgeNo) {
        // 1. 해당 게시글의 모든 댓글 삭제
        knowledgeDao.deleteReplyByKnowledgeNo(sqlSession, knowledgeNo);
        
        // 2. 게시글 삭제
        return knowledgeDao.deleteKnowledgeBbs(sqlSession, knowledgeNo);
    }
    
    /**
     * 게시글 일괄 삭제
     */
    @Transactional
    public int deleteKnowledgeBbsCheck(List<Integer> bbsNoList) {
        return knowledgeDao.deleteKnowledgeBbsCheck(sqlSession, bbsNoList);
    }
    
    /**
     * 댓글 목록 조회
     */
    public ArrayList<Reply> selectReplyList(int knowledgeNo) {
        return knowledgeDao.selectReplyList(sqlSession, knowledgeNo);
    }
    
    /**
     * 댓글 등록
     */
    @Transactional
    public int insertReply(Reply reply) {
        return knowledgeDao.insertReply(sqlSession, reply);
    }
    
    /**
     * 댓글 수정
     */
    @Transactional
    public int updateReply(Reply reply) {
        return knowledgeDao.updateReply(sqlSession, reply);
    }
    
    /**
     * 댓글 삭제
     */
    @Transactional
    public int deleteReply(Reply reply) {
        return knowledgeDao.deleteReply(sqlSession, reply);
    }
    
    /**
     * 파일 번호로 첨부파일 조회
     */
    public KnowledgeAttachment selectAttachmentByFileNo(int fileNo) {
        return knowledgeDao.selectAttachmentByFileNo(sqlSession, fileNo);
    }
}