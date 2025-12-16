package com.itgoupgo.community.mypage.model.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.RowBounds;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.common.model.vo.MyAllPost;
import com.itgoupgo.community.common.model.vo.MyComment;
import com.itgoupgo.community.common.model.vo.PageInfo;
import com.itgoupgo.community.member.model.vo.Member;

@Repository	
public class MyPageDao {
	
	// 회원 조회
	public Member selectMember(SqlSessionTemplate sqlSession, Member m) {
		return sqlSession.selectOne("memberMapper.selectMember", m);
	}
	
	// 회원 정보 수정
	public int updateMember(SqlSessionTemplate sqlSession, Member m) {
		return sqlSession.update("memberMapper.updateMember", m);
	}

	// 비밀번호 수정 - 회원번호로 조회
	public Member selectMemberByNo(SqlSessionTemplate sqlSession, int memberNo) {
		return sqlSession.selectOne("memberMapper.selectMemberByNo", memberNo);
	}

	// 비밀번호 수정
	public int updatePassword(SqlSessionTemplate sqlSession, Member member) {
		return sqlSession.update("memberMapper.updatePassword", member);
	}
	
	// 내 글 조회 요청 (페이징 추가)
	public List<MyAllPost> getAllPosts(SqlSessionTemplate sqlSession, String searchType, String keyword, String orderBy, String memberId, PageInfo pi) {
		Map<String, Object> params = new HashMap<>();
		params.put("searchType", searchType);
		params.put("keyword", "%" + keyword + "%");
		params.put("memberId", memberId);
		params.put("orderBy", orderBy);
		// 페이징 처리를 위한 RowBounds 설정
		int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
		int limit = pi.getBoardLimit();
		
		RowBounds rowBounds = new RowBounds(offset, limit);
		
		return sqlSession.selectList("myPageMapper.selectMyAllPost", params, rowBounds);
	}
	
	// 내 글 전체 개수 조회
	public int getPostCount(SqlSessionTemplate sqlSession, String searchType, String keyword, String memberId) {
		Map<String, Object> params = new HashMap<>();
		params.put("searchType", searchType);
		params.put("keyword", "%" + keyword + "%");
		params.put("memberId", memberId);
		
		return sqlSession.selectOne("myPageMapper.selectMyPostCount", params);
	}
	
	// 내 댓글 조회 (페이징 추가)
	public List<MyComment> selectReply(SqlSessionTemplate sqlSession, int memberNo, PageInfo pi, String orderBy) {
		// 페이징 변수 담기
		int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
		int limit = pi.getBoardLimit();
		
		RowBounds rowBounds = new RowBounds(offset, limit);
		
		// 흠
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		params.put("orderBy", orderBy);
		
		return sqlSession.selectList("myReplyMapper.selectMyReply", params, rowBounds);
	}
	
	// 내글 삭제 요청
	public boolean deletePost(SqlSessionTemplate sqlSession, int memberNo, int postNo, String boardType) {
	    Map<String, Object> params = new HashMap<>();
	    params.put("memberNo", memberNo);
	    params.put("postNo", postNo);

	    int result = 0;
	    
	    switch (boardType) {
	        case "자유":
	            result = sqlSession.update("myPageMapper.updateFreePostDeleteStatus", params);
	            break;
	        case "정보나눔":
	            result = sqlSession.update("myPageMapper.updateInfoPostDeleteStatus", params);
	            break;
	        case "지식인":
	            result = sqlSession.update("myPageMapper.updateKnowledgePostDeleteStatus", params);
	            break;
	        case "스터디":
	            result = sqlSession.update("myPageMapper.updateStudyPostDeleteStatus", params);
	            break;
	        default:
	            break;
	    }
	    return result > 0;
	}

	// 특정 게시글의 모든 댓글 삭제 (논리삭제)
	public int deleteAllRepliesByPost(SqlSessionTemplate sqlSession, int postNo, String boardType) {
	    Map<String, Object> params = new HashMap<>();
	    params.put("postNo", postNo);

	    int result = 0;

	    switch (boardType) {
	        case "자유":
	            result = sqlSession.update("myPageMapper.deleteAllFreeRepliesByPost", params);
	            break;
	        case "정보나눔":
	            result = sqlSession.update("myPageMapper.deleteAllInfoRepliesByPost", params);
	            break;
	        case "지식인":
	            result = sqlSession.update("myPageMapper.deleteAllKnowledgeRepliesByPost", params);
	            break;
	        case "스터디":
	            result = sqlSession.update("myPageMapper.deleteAllStudyRepliesByPost", params);
	            break;
	        default:
	            break;
	    }

	    return result;
	}

	
	
	// 내 댓글 전체 개수 조회
	public int getReplyCount(SqlSessionTemplate sqlSession, int memberNo) {
		
		
		return sqlSession.selectOne("myReplyMapper.selectMyReplyCount", memberNo);
	}
	
	// 댓글 삭제
	public boolean deleteReply(SqlSessionTemplate sqlSession, int memberNo, int replyNo, String boardType) {
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		params.put("replyNo", replyNo);
		
		int result = 0;
		
		switch (boardType) {
			case "자유":
				result = sqlSession.update("myReplyMapper.deleteFreeReply", params);
				break;
			case "지식인":
				result = sqlSession.update("myReplyMapper.deleteKnowledgeReply", params);
				break;
			case "스터디":
				result = sqlSession.update("myReplyMapper.deleteStudyReply", params);
				break;
			case "정보나눔":
				result = sqlSession.update("myReplyMapper.deleteInfoReply", params);
				break;	
			default:
				break;
		}
		
		return result > 0;
	}
	
	// 내 북마크 전체 개수 조회
	public int selectBookmarkCount(SqlSessionTemplate sqlSession, int memberNo) {
		return sqlSession.selectOne("myPageMapper.selectBookmarkCount", memberNo);
	}
	
	// 내 북마크 조회
	public List<MyAllPost> selectBookmark(SqlSessionTemplate sqlSession, int memberNo, PageInfo pi) {
		int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
		int limit = pi.getBoardLimit();
		
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		
		RowBounds rowBounds = new RowBounds(offset, limit);
		
		return sqlSession.selectList("myPageMapper.selectBookmark", params, rowBounds);
	}
	
	// 북마크 삭제
	public boolean deleteBookmark(SqlSessionTemplate sqlSession, int memberNo, int postNo, String boardType) {
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		params.put("postNo", postNo);
		
		int result = 0;
		
		switch (boardType) {
			case "정보나눔":
				result = sqlSession.delete("myPageMapper.deleteInfoBookmark", params);
				break;
			case "IT 뉴스":
				result = sqlSession.delete("myPageMapper.deleteItBookmark", params);
				break;
			default:
				break;
		}
		
		return result > 0;
	}
	// 내 좋아요 전체 개수 조회
	public int selectLikeCount(SqlSessionTemplate sqlSession, int memberNo) {
		return sqlSession.selectOne("myPageMapper.selectLikeCount", memberNo);
	}

	// 내 좋아요 조회
	public List<MyAllPost> selectLike(SqlSessionTemplate sqlSession, int memberNo, PageInfo pi) {
		int offset = (pi.getCurrentPage() - 1) * pi.getBoardLimit();
		int limit = pi.getBoardLimit();
		
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		
		RowBounds rowBounds = new RowBounds(offset, limit);
		
		return sqlSession.selectList("myPageMapper.selectLike", params, rowBounds);
	}
	
	// 좋아요 삭제
	public boolean deleteLike(SqlSessionTemplate sqlSession, int memberNo, int postNo, String boardType) {
		Map<String, Object> params = new HashMap<>();
		params.put("memberNo", memberNo);
		params.put("postNo", postNo);
		
		int result = 0;
		
		switch (boardType) {
			case "자유":
				result = sqlSession.delete("myPageMapper.deleteFreeLike", params);
				break;
			case "지식인":
				result = sqlSession.delete("myPageMapper.deleteKnowledgeLike", params);
				break;
			default:
				break;
		}
		
		return result > 0;
	}
}