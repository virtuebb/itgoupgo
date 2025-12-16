package com.itgoupgo.community.message.model.vo;
import java.util.Date;

public class Message {
	    
    private int msgNo;              // 쪽지 번호
    private String msgTitle;        // 쪽지 제목
    private String msgContent;      // 쪽지 내용
    private Date msgDate;           // 발신일
    private Date msgReadDate;       // 쪽지 최초 열람 시간
    private char msgDelStatus;      // 쪽지 삭제여부 ('N' 또는 'Y') - 더 이상 사용 안함
    private char senderDelStatus;   // 발신자 삭제여부 ('N' 또는 'Y')
    private char receiverDelStatus; // 수신자 삭제여부 ('N' 또는 'Y')
    private int sender;             // 발신자
    private int receiver;           // 수신자
    private String senderNick;        // 발신자 아이디
    private String receiverNick;      // 수신자 아이디

    // 기본 생성자
    public Message() {}

    // 전체 생성자
    public Message(int msgNo, String msgTitle, String msgContent, Date msgDate, Date msgReadDate, char msgDelStatus, int sender, int receiver) {
        this.msgNo = msgNo;
        this.msgTitle = msgTitle;
        this.msgContent = msgContent;
        this.msgDate = msgDate;
        this.msgReadDate = msgReadDate;
        this.msgDelStatus = msgDelStatus;
        this.sender = sender;
        this.receiver = receiver;
    }

    // getter & setter
    public int getMsgNo() {
        return msgNo;
    }

    public void setMsgNo(int msgNo) {
        this.msgNo = msgNo;
    }

    public String getMsgTitle() {
        return msgTitle;
    }

    public void setMsgTitle(String msgTitle) {
        this.msgTitle = msgTitle;
    }

    public String getMsgContent() {
        return msgContent;
    }

    public void setMsgContent(String msgContent) {
        this.msgContent = msgContent;
    }

    public Date getMsgDate() {
        return msgDate;
    }

    public void setMsgDate(Date msgDate) {
        this.msgDate = msgDate;
    }

    public Date getMsgReadDate() {
        return msgReadDate;
    }

    public void setMsgReadDate(Date msgReadDate) {
        this.msgReadDate = msgReadDate;
    }

    public char getMsgDelStatus() {
        return msgDelStatus;
    }

    public void setMsgDelStatus(char msgDelStatus) {
        this.msgDelStatus = msgDelStatus;
    }

    public int getSender() {
        return sender;
    }

    public void setSender(int sender) {
        this.sender = sender;
    }

    public int getReceiver() {
        return receiver;
    }

    public void setReceiver(int receiver) {
        this.receiver = receiver;
    }

    public String getSenderNick() {
        return senderNick;
    }

    public void setSenderNick(String senderNick) {
        this.senderNick = senderNick;
    }

    public String getReceiverNick() {
        return receiverNick;
    }

    public void setReceiverNick(String receiverNick) {
        this.receiverNick = receiverNick;
    }

    @Override
    public String toString() {
        return "Message{" +
                "msgNo=" + msgNo +
                ", msgTitle='" + msgTitle + '\'' +
                ", msgContent='" + msgContent + '\'' +
                ", msgDate=" + msgDate +
                ", msgReadDate=" + msgReadDate +
                ", msgDelStatus=" + msgDelStatus +
                ", sender=" + sender +
                ", receiver=" + receiver +
                ", senderNick='" + senderNick + '\'' +
                ", receiverNick='" + receiverNick + '\'' +
                '}';
    }
}