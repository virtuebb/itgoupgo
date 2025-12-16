package com.itgoupgo.community.message.model.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.message.model.vo.Message;

@Repository
public class MessageDao {
 
    public int insertMessage(SqlSessionTemplate sqlSession, Message msg) {
        return sqlSession.insert("messageMapper.insertMessage", msg);
    }

    public List<Message> selectReceivedList(SqlSessionTemplate sqlSession, int memberNo) {
        return sqlSession.selectList("messageMapper.selectReceivedList", memberNo);
    }

    public List<Message> selectSentList(SqlSessionTemplate sqlSession, int memberNo) {
        return sqlSession.selectList("messageMapper.selectSentList", memberNo);
    }
 
    public List<Message> selectTrashList(SqlSessionTemplate sqlSession, int memberNo) {
        return sqlSession.selectList("messageMapper.selectTrashList", memberNo);
    }

    public Message selectMessageDetail(SqlSessionTemplate sqlSession, int msgNo) {
        return sqlSession.selectOne("messageMapper.selectMessageDetail", msgNo);
    }

    public int updateReadDate(SqlSessionTemplate sqlSession, int msgNo) {
        return sqlSession.update("messageMapper.updateReadDate", msgNo);
    }

    public int deleteMessage(SqlSessionTemplate sqlSession, int msgNo, int memberNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("msgNo", msgNo);
        params.put("memberNo", memberNo);
        return sqlSession.update("messageMapper.deleteMessage", params);
    }
    
    public int restoreMessage(SqlSessionTemplate sqlSession, int msgNo, int memberNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("msgNo", msgNo);
        params.put("memberNo", memberNo);
        return sqlSession.update("messageMapper.restoreMessage", params);
    }
    
    public int permanentDelete(SqlSessionTemplate sqlSession, int msgNo, int memberNo) {
        Map<String, Object> params = new HashMap<>();
        params.put("msgNo", msgNo);
        params.put("memberNo", memberNo);
        return sqlSession.delete("messageMapper.permanentDelete", params);
    }
    
    public Integer getMemberNoByNick(SqlSessionTemplate sqlSession, String memberNick) {
        return sqlSession.selectOne("messageMapper.getMemberNoByNick", memberNick);
    }
}