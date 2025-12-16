package com.itgoupgo.community.util;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import jakarta.mail.internet.InternetAddress; 

import java.io.UnsupportedEncodingException; 
import java.nio.charset.StandardCharsets; 

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource; 
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import lombok.extern.slf4j.Slf4j; 

/**
 * 이메일 발송 기능을 전담하는 서비스 클래스입니다.
 * ⚠️ CID (Content-ID) 방식으로 로고를 HTML에 삽입합니다.
 * 로고가 첨부파일처럼 보이는 현상은 이메일 클라이언트의 특성으로 인해 발생할 수 있으나,
 * 이는 로고의 "가시성"과 "크기 확대"를 보장하는 가장 안정적인 방법입니다.
 */
@Service
@Slf4j
public class MailService {
	
	@Autowired
	private JavaMailSender mailSender;
	
	@Value("${spring.mail.username}")
	private String senderEmail;
	
	@Value("${mail.sender.name}")
	private String senderName;
    
    // 로고 파일을 Resource로 주입받습니다.
    // Base64 로직이 제거되었으므로, @PostConstruct도 제거합니다.
    @Value("classpath:static/images/logo1.PNG")
    private Resource logoResource;
    
	
	// 메일 발송 메서드
	public boolean sendVerificationEmail(String recipientEmail, String code) {
		
		log.info("인증 메일 발송 시도: {} 에게 코드 {}", recipientEmail, code);
		
		MimeMessage message = mailSender.createMimeMessage();
		
		try {
            // 인라인 이미지를 사용하려면 반드시 multipart(true)로 설정해야 합니다.
			MimeMessageHelper helper = new MimeMessageHelper(message, true, StandardCharsets.UTF_8.name()); 
			
            // 한글 발신자 이름 깨짐 방지 로직
            try {
                InternetAddress fromAddress = new InternetAddress(senderEmail, senderName, StandardCharsets.UTF_8.name());
                helper.setFrom(fromAddress); 
            } catch (UnsupportedEncodingException e) {
                log.error("발신자 이름 인코딩 중 오류 발생. 이메일 주소만 설정합니다: {}", e.getMessage());
                helper.setFrom(senderEmail); 
            }
			
			helper.setTo(recipientEmail);
			helper.setSubject("[IT GO UP GO] 회원가입 인증 코드입니다.");
			
			// 메일 내용 (HTML 형식)
			String content = buildEmailContent(code);
            
            // 1. HTML 내용 설정
			helper.setText(content, true); // true: HTML 형식 사용
            
            // 2. 인라인 이미지 첨부 (Content-ID 사용)
            if (logoResource.exists()) {
                // CID는 'logo_cid'로 설정하고, HTML에서 <img src='cid:logo_cid'>로 참조합니다.
                helper.addInline("logo_cid", logoResource, "image/png"); 
                log.info("로고 이미지를 인라인으로 추가했습니다. CID: logo_cid");
            } else {
                 log.error("로고 파일을 찾을 수 없어 인라인 이미지 추가를 건너뜁니다. 경로를 확인해 주세요: classpath:static/images/logo1.PNG");
            }
			
			mailSender.send(message);
			log.info("인증 메일 발송 성공: {}", recipientEmail);
			return true;
			
		} catch (MessagingException e) {
			log.error("메일 발송 중 MessagingException 발생: {}", e.getMessage());
			e.printStackTrace();
			return false;
		} catch (Exception e) {
			log.error("메일 발송 중 예상치 못한 오류 발생: {}", e.getMessage());
			e.printStackTrace();
			return false;
		}
	}
	
	// HTML 메일 내용 구성
	private String buildEmailContent(String code) {
        // CID를 이미지 URL로 사용합니다.
        String logoUrl = "cid:logo_cid"; 
        
        String primaryColor = "#A094F2";
        String alertColor = "#C00000";
        String textColor = "#0D0D0D";
        String bgColor = "#F7F7F7";
        String cardBgColor = "#FFFFFF";

		String html = "<div style='font-family: Arial, sans-serif; border: 1px solid #e0e0e0; padding: 20px; max-width: 600px; margin: 0 auto; background-color: " + cardBgColor + "; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.05);'>"
	 	 	 	 	+ "<div style='text-align: center; margin-bottom: 20px;'>"
                        // CID를 src로 사용하고, 200px 크기를 유지합니다.
	 	 	 	 	+ "<img src='" + logoUrl + "' alt='IT GO UP GO 로고' style='width: 200px; height: auto; margin-bottom: 10px; border-radius: 8px;'>" 
	 	 	 	 	+ "<h2 style='color: " + primaryColor + "; margin: 0; font-size: 24px;'>IT GO UP GO 회원가입 이메일 인증</h2>"
	 	 	 	 	+ "</div>"
	 	 	 	 	+ "<p style='color: " + textColor + "; font-size: 16px; line-height: 1.5;'>안녕하세요. 저희 커뮤니티에 가입해 주셔서 감사합니다.</p>"
	 	 	 	 	+ "<p style='color: " + textColor + "; font-size: 16px; line-height: 1.5;'>아래 <strong>6자리 인증 코드</strong>를 회원가입 화면에 입력하여 인증을 완료해 주세요.</p>"
	 	 	 	 	+ "<div style='background-color: " + bgColor + "; padding: 20px; text-align: center; border-radius: 8px; margin: 30px 0;'>"
	 	 	 	 	+ "<span style='font-size: 32px; font-weight: bold; color: " + primaryColor + "; letter-spacing: 5px;'>"
	 	 	 	 	+ code
	 	 	 	 	+ "</span>"
	 	 	 	 	+ "</div>"
	 	 	 	 	+ "<p style='color: " + alertColor + "; font-size: 14px; text-align: center;'>본 코드는 <strong>5분 후</strong>에 만료됩니다.</p>"
	 	 	 	 	+ "<br>"
	 	 	 	 	+ "<p style='color: " + textColor + "; font-size: 14px; line-height: 1.5;'>인증 코드를 요청하지 않으셨다면 이 메일을 무시하셔도 됩니다.</p>"
	 	 	 	 	+ "<hr style='border: 0; border-top: 1px solid #eee; margin: 20px 0;'>"
	 	 	 	 	+ "<p style='font-size: 12px; color: #999; text-align: center;'>&copy; 2025 IT GO UP GO Community. All rights reserved.</p>"
	 	 	 	 	+ "</div>";
		return html;
	}
}
