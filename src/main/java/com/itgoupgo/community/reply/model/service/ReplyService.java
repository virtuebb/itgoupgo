package com.itgoupgo.community.reply.model.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.reply.model.dao.ReplyDao;
import com.itgoupgo.community.reply.model.vo.Reply;

@Service
public class ReplyService {
    
    @Autowired
    private ReplyDao replyDao;
    
    /**
     * 특정 게시판의 전체 댓글 수 조회
     */
    public int selectListCount(String boardType) {
        return replyDao.selectListCount(boardType);
    }
    
    /**
     * 모든 게시판의 댓글 수 조회
     */
    public int selectTotalListCount() {
        return replyDao.selectTotalListCount();
    }
    
    /**
     * 특정 게시판의 댓글 목록 조회
     */
    public List<Reply> selectReplyList(String boardType, Pagination pageInfo) {
        return replyDao.selectReplyList(boardType, pageInfo);
    }
    
    /**
     * 모든 게시판의 댓글 목록 조회 (통합)
     */
    public List<Reply> selectAllReplyList(Pagination pageInfo) {
        return replyDao.selectAllReplyList(pageInfo);
    }
    
    /**
     * 특정 게시글의 댓글 목록 조회
     */
    public List<Reply> selectReplyListByBbsNo(String boardType, int boardNo) {
        return replyDao.selectReplyListByBbsNo(boardType, boardNo);
    }
    
    /**
     * 댓글 단건 삭제
     */
    @Transactional
    public int deleteReply(String boardType, int replyNo) {
        return replyDao.deleteReply(boardType, replyNo);
    }
    
    /**
     * 댓글 일괄 삭제
     */
    @Transactional 
    public int batchDeleteReply(Map<String, List<Integer>> groupedReplyNos) {
        // DAO에 작업을 위임
        return replyDao.batchDeleteReply(groupedReplyNos);
    }
    
}