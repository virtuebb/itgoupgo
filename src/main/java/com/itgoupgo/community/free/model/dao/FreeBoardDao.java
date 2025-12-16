package com.itgoupgo.community.free.model.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.free.model.vo.FreeBoard;
import com.itgoupgo.community.free.model.vo.FreeBoardReply;
import com.itgoupgo.community.main.model.vo.RecentPost;

@Repository
public class FreeBoardDao {

    @Autowired
    private SqlSessionTemplate sqlSession;
    
    // 1. 자유게시글 총 개수 조회
    public int getListCount() {
        return sqlSession.selectOne("freeBoardMapper.getListCount");
    }

    // 2. 전체 자유 게시글 목록 조회 (페이징 처리)
    public List<FreeBoard> selectFreeBoardList(Pagination pi) {
        // RowBounds를 이용한 페이징 처리
        int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
        int limit = pi.getBoardLimit();
        RowBounds rowBounds = new RowBounds(offset, limit);
        
        return sqlSession.selectList("freeBoardMapper.selectFreeBoardList", null, rowBounds);
    }

    // 3. 검색된 자유게시글 개수 조회
    public int getSearchCount(HashMap<String, String> map) {
        return sqlSession.selectOne("freeBoardMapper.getSearchCount", map);
    }

    // 4. 검색된 자유게시글 목록 조회 (페이징 처리)
    public List<FreeBoard> selectSearchList(HashMap<String, Object> map, Pagination pi) {
        int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
        RowBounds rowBounds = new RowBounds(offset, pi.getBoardLimit());
        return sqlSession.selectList("freeBoardMapper.selectSearchList", map, rowBounds);
    }

    public int insertFreeBoard(FreeBoard fb) {
        return sqlSession.insert("freeBoardMapper.insertFreeBoard", fb);
    }

    // 게시글 조회수 증가 (상세 조회 로직에 필요)
    public int increaseCount(int freeNo) {
        return sqlSession.update("freeBoardMapper.increaseCount", freeNo);
    }

    // 게시글 상세 조회 (상세 조회 로직에 필요)
    public FreeBoard selectFreeBoard(int freeNo) {
        return sqlSession.selectOne("freeBoardMapper.selectFreeBoard", freeNo);
    }

    public int updateFreeBoard(FreeBoard fb) {
        return sqlSession.update("freeBoardMapper.updateFreeBoard", fb);
    }

    public int deleteFreeBoard(int freeNo) {
        return sqlSession.delete("freeBoardMapper.deleteFreeBoard", freeNo);
    }

    // ✅ 댓글 목록 조회
    public List<FreeBoardReply> selectReplyList(int freeNo) {
        return sqlSession.selectList("freeBoardMapper.selectReplyList", freeNo);
    }

    // ✅ 댓글 등록
    public int insertReply(FreeBoardReply reply) {
        return sqlSession.insert("freeBoardMapper.insertReply", reply);
    }

    // ✅ 댓글 수정
    public int updateReply(int freeReplyNo, int memberNo, String freeReplyContent) {
        HashMap<String, Object> paramMap = new HashMap<>();
        paramMap.put("freeReplyNo", freeReplyNo);
        paramMap.put("memberNo", memberNo);
        paramMap.put("freeReplyContent", freeReplyContent);
        return sqlSession.update("freeBoardMapper.updateReply", paramMap);
    }
    
    // ✅ 댓글 삭제
    public int deleteReply(int freeReplyNo, int memberNo) {
        HashMap<String, Object> paramMap = new HashMap<>();
        paramMap.put("freeReplyNo", freeReplyNo);
        paramMap.put("memberNo", memberNo);
        return sqlSession.update("freeBoardMapper.deleteReply", paramMap);
    }

    // 좋아요/싫어요 관련 DAO
    public int selectLikeCount(int freeNo) {
        return sqlSession.selectOne("freeBoardMapper.selectLikeCount", freeNo);
    }

    public int selectDislikeCount(int freeNo) {
        return sqlSession.selectOne("freeBoardMapper.selectDislikeCount", freeNo);
    }

    // 오늘의 인기글 상위 5개 조회
    public List<FreeBoard> selectHotFreeBoardToday() {
        return sqlSession.selectList("freeBoardMapper.selectHotFreeBoardToday");
    }

    // 모든 게시판의 오늘의 인기글 상위 5개 조회
    public List<RecentPost> selectHotPostsAllBoardsToday() {
        return sqlSession.selectList("freeBoardMapper.selectHotPostsAllBoardsToday");
    }

    public int selectUserLike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.selectOne("freeBoardMapper.selectUserLike", map);
    }

    public int selectUserDislike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.selectOne("freeBoardMapper.selectUserDislike", map);
    }

    public int insertLike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.insert("freeBoardMapper.insertLike", map);
    }

    public int deleteLike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.delete("freeBoardMapper.deleteLike", map);
    }

    public int insertDislike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.insert("freeBoardMapper.insertDislike", map);
    }

    public int deleteDislike(int freeNo, int memberNo) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("freeNo", freeNo);
        map.put("memberNo", memberNo);
        return sqlSession.delete("freeBoardMapper.deleteDislike", map);
    }

    // 모든 게시판의 최신글 10개 조회 (공지사항 제외)
    public List<RecentPost> selectRecentPostList() {
        return sqlSession.selectList("freeBoardMapper.selectRecentPostList");
    }

    public int deleteReplyByFreeNo(int freeNo) {
        return sqlSession.update("freeBoardMapper.deleteReplyByFreeNo", freeNo);
    }
    
    
}