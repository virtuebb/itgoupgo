package com.itgoupgo.community.message.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.message.model.service.MessageService;
import com.itgoupgo.community.message.model.vo.Message;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/message")
public class MessageController {

    @Autowired
    private MessageService messageService;

    // 받은 쪽지함
    @GetMapping("/messageBox")
    public String messageBox(HttpSession session, Model model) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        List<Message> list = messageService.selectReceivedList(memberNo);
        model.addAttribute("list", list);
        return "mypage/messageBox";
    }

    // 보낸 쪽지함
    @GetMapping("/messageBoxSent")
    public String messageBoxSent(HttpSession session, Model model) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        List<Message> list = messageService.selectSentList(memberNo);
        model.addAttribute("list", list);
        return "mypage/messageBoxSent";
    }
    
    // 휴지통
    @GetMapping("/messageBoxTrash")
    public String messageBoxTrash(HttpSession session, Model model) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        List<Message> list = messageService.selectTrashList(memberNo);
        model.addAttribute("list", list);
        return "mypage/messageBoxTrash";
    }
    
    // 쪽지 상세보기
    @GetMapping("/detail")
    public String detail(@RequestParam("msgNo") int msgNo, 
                        HttpSession session, 
                        Model model,
                        RedirectAttributes ra) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        Message msg = messageService.selectMessageDetail(msgNo);
        
        // 본인의 쪽지인지 확인
        if (msg.getSender() != loginUser.getMemberNo() && 
            msg.getReceiver() != loginUser.getMemberNo()) {
            ra.addFlashAttribute("alertMsg", "접근 권한이 없습니다.");
            return "redirect:/message/messageBox";
        }
        
        // 받은 쪽지인 경우에만 읽음처리
        if (msg.getReceiver() == loginUser.getMemberNo() && msg.getMsgReadDate() == null) {
            messageService.updateReadDate(msgNo);
            msg = messageService.selectMessageDetail(msgNo); // 업데이트된 정보 다시 조회
        }
        
        model.addAttribute("msg", msg);
        return "mypage/messageDetail";
    }

    // 쪽지 작성 폼
    @GetMapping("/write")
    public String writeForm(@RequestParam(value = "receiverNick", required = false) String receiverNick,
                           Model model) {
        if (receiverNick != null) {
            model.addAttribute("receiverNick", receiverNick);
        }
        return "mypage/messageWrite";
    }

    // 쪽지 전송
    @PostMapping("/send")
    public String sendMessage(@ModelAttribute Message msg,
                             @RequestParam("receiverNick") String receiverNick,
                             HttpSession session,
                             RedirectAttributes ra) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int sender = loginUser.getMemberNo();
        
        // 자기 자신에게 보내는지 체크
        if (receiverNick.equals(loginUser.getMemberNick())) {
            ra.addFlashAttribute("alertMsg", "자기 자신에게는 쪽지를 보낼 수 없습니다.");
            return "redirect:/message/write";
        }
        
        // 수신자 닉네임으로 회원번호 조회
        int receiverNo = messageService.getMemberNoByNick(receiverNick);
        
        if (receiverNo == 0) {
            ra.addFlashAttribute("alertMsg", "존재하지 않는 회원 닉네임입니다.");
            return "redirect:/message/write";
        }
        
        msg.setSender(sender);
        msg.setReceiver(receiverNo);
        
        int result = messageService.insertMessage(msg);
        
        if (result > 0) {
            ra.addFlashAttribute("alertMsg", "쪽지가 성공적으로 전송되었습니다.");
        } else {
            ra.addFlashAttribute("alertMsg", "쪽지 전송에 실패했습니다.");
        }
        
        return "redirect:/message/messageBoxSent";
    }

    // 쪽지 삭제 (휴지통으로 이동)
    @PostMapping("/delete")
    public String deleteMessage(@RequestParam(value = "msgNoList", required = false) List<Integer> msgNoList,
                               @RequestParam(value = "msgNo", required = false) Integer msgNo,
                               @RequestParam(value = "from", defaultValue = "inbox") String from,
                               HttpSession session,
                               RedirectAttributes ra) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        int successCount = 0;
        
        // 단일 삭제
        if (msgNo != null) {
            successCount = messageService.deleteMessage(msgNo, memberNo);
        }
        // 다중 삭제
        else if (msgNoList != null && !msgNoList.isEmpty()) {
            for (Integer no : msgNoList) {
                successCount += messageService.deleteMessage(no, memberNo);
            }
        }
        
        if (successCount > 0) {
            ra.addFlashAttribute("alertMsg", successCount + "개의 쪽지가 휴지통으로 이동되었습니다.");
        }
        
        // 삭제 후 원래 페이지로 리다이렉트
        if ("sent".equals(from)) {
            return "redirect:/message/messageBoxSent";
        }
        return "redirect:/message/messageBox";
    }
    
    // 쪽지 복구
    @PostMapping("/restore")
    public String restoreMessage(@RequestParam(value = "msgNoList", required = false) List<Integer> msgNoList,
                                HttpSession session,
                                RedirectAttributes ra) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        int successCount = 0;
        
        if (msgNoList != null && !msgNoList.isEmpty()) {
            for (Integer msgNo : msgNoList) {
                successCount += messageService.restoreMessage(msgNo, memberNo);
            }
        }
        
        if (successCount > 0) {
            ra.addFlashAttribute("alertMsg", successCount + "개의 쪽지가 복구되었습니다.");
        }
        
        return "redirect:/message/messageBoxTrash";
    }
    
    // 영구 삭제
    @PostMapping("/permanentDelete")
    public String permanentDelete(@RequestParam(value = "msgNoList", required = false) List<Integer> msgNoList,
                                 HttpSession session,
                                 RedirectAttributes ra) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        
        int memberNo = loginUser.getMemberNo();
        int successCount = 0;
        
        if (msgNoList != null && !msgNoList.isEmpty()) {
            for (Integer msgNo : msgNoList) {
                successCount += messageService.permanentDelete(msgNo, memberNo);
            }
        }
        
        if (successCount > 0) {
            ra.addFlashAttribute("alertMsg", successCount + "개의 쪽지가 영구 삭제되었습니다.");
        }
        
        return "redirect:/message/messageBoxTrash";
    }
}