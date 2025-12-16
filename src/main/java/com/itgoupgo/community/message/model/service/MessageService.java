package com.itgoupgo.community.message.model.service;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.itgoupgo.community.message.model.dao.MessageDao;
import com.itgoupgo.community.message.model.vo.Message;

@Service
public class MessageService {

    @Autowired
    private MessageDao messageDao;

    @Autowired
    private SqlSessionTemplate sqlSession;

    // 1. 쪽지 보내기
    public int insertMessage(Message msg) {
        return messageDao.insertMessage(sqlSession, msg);
    }

    // 2. 받은 쪽지 목록 조회
    public List<Message> selectReceivedList(int memberNo) {
        return messageDao.selectReceivedList(sqlSession, memberNo);
    }

    // 3. 보낸 쪽지 목록 조회
    public List<Message> selectSentList(int memberNo) {
        return messageDao.selectSentList(sqlSession, memberNo);
    }
    
    // 4. 삭제한 쪽지 목록 조회
    public List<Message> selectTrashList(int memberNo) {
        return messageDao.selectTrashList(sqlSession, memberNo);
    }

    // 5. 쪽지 상세 조회
    public Message selectMessageDetail(int msgNo) {
        return messageDao.selectMessageDetail(sqlSession, msgNo);
    }

    // 6. 읽음처리
    public int updateReadDate(int msgNo) {
        return messageDao.updateReadDate(sqlSession, msgNo);
    }

    // 7. 쪽지 삭제 (휴지통으로 이동) - 사용자별로 삭제
    public int deleteMessage(int msgNo, int memberNo) {
        return messageDao.deleteMessage(sqlSession, msgNo, memberNo);
    }
    
    // 8. 쪽지 복구 - 사용자별로 복구
    public int restoreMessage(int msgNo, int memberNo) {
        return messageDao.restoreMessage(sqlSession, msgNo, memberNo);
    }
    
    // 9. 영구 삭제 - 사용자별로 영구 삭제 (양쪽 다 삭제한 경우 DB에서 삭제)
    public int permanentDelete(int msgNo, int memberNo) {
        return messageDao.permanentDelete(sqlSession, msgNo, memberNo);
    }
    
    // 10. 회원 닉네임으로 회원번호 조회
    public int getMemberNoByNick(String memberNick) {
        Integer result = messageDao.getMemberNoByNick(sqlSession, memberNick);
        return result != null ? result : 0;
    }
}