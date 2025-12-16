package com.itgoupgo.community.reply.model.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.reply.model.vo.Reply;

@Repository
public class ReplyDao {
    
    @Autowired
    private SqlSessionTemplate sqlSession;
    
    /**
     * 특정 게시판의 전체 댓글 수 조회
     */
    public int selectListCount(String boardType) {
        Integer count = sqlSession.selectOne("replyMapper.selectListCount", boardType);
        return (count != null ? count : 0);
    }
    
    /**
     * 모든 게시판의 댓글 수 조회
     */
    public int selectTotalListCount() {
        Integer count = sqlSession.selectOne("replyMapper.selectTotalListCount");
        return (count != null ? count : 0);
    }
    
    /**
     * 특정 게시판의 댓글 목록 조회 (페이징)
     */
    public List<Reply> selectReplyList(String boardType, Pagination pageInfo) {
        int offset = (pageInfo.getCurrentPage() - 1) * pageInfo.getBoardLimit();
        RowBounds rowBounds = new RowBounds(offset, pageInfo.getBoardLimit());
        return sqlSession.selectList("replyMapper.selectReplyList", boardType, rowBounds);
    }
    
    /**
     * 모든 게시판의 댓글 목록 조회 (페이징) - 통합 조회용
     */
    public List<Reply> selectAllReplyList(Pagination pageInfo) {
        int offset = (pageInfo.getCurrentPage() - 1) * pageInfo.getBoardLimit();
        RowBounds rowBounds = new RowBounds(offset, pageInfo.getBoardLimit());
        return sqlSession.selectList("replyMapper.selectAllReplyList", null, rowBounds);
    }
    
    /**
     * 특정 게시글의 댓글 목록 조회
     */
    public List<Reply> selectReplyListByBbsNo(String boardType, int boardNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("boardType", boardType);
        params.put("boardNo", boardNo);
        return sqlSession.selectList("replyMapper.selectReplyListByBbsNo", params);
    }
    
    /**
     * 댓글 단건 삭제 (상태 변경)
     */
    public int deleteReply(String boardType, int replyNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("boardType", boardType);
        params.put("replyNo", replyNo);
        return sqlSession.update("replyMapper.deleteReply", params);
    }
    
    /**
     * 댓글 일괄 삭제 (상태 변경)
     */
    public int batchDeleteReply(Map<String, List<Integer>> groupedReplyNos) {
        int totalResult = 0;
        
        for (Map.Entry<String, List<Integer>> entry : groupedReplyNos.entrySet()) {
            String boardType = entry.getKey();
            List<Integer> replyNoList = entry.getValue();
            
            if (replyNoList.isEmpty()) continue;

            Map<String, Object> params = new HashMap<>();
            params.put("boardType", boardType);
            params.put("replyNoList", replyNoList);
            
            // "replyMapper.batchDeleteReply" 쿼리 실행
            totalResult += sqlSession.update("replyMapper.batchDeleteReply", params);
        }
        
        return totalResult;
    }
    
}