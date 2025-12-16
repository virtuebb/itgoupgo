package com.itgoupgo.community.member.model.service;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itgoupgo.community.member.model.dao.MemberDao;
import com.itgoupgo.community.member.model.vo.Member;
import com.itgoupgo.community.util.MailService; // MailService 임포트

import jakarta.servlet.http.HttpSession; // HttpSession 임포트

/**
 * 회원 서비스 구현체 (인터페이스 없이 단일 클래스로 트랜잭션 및 비즈니스 로직 관리)
 * SqlSessionTemplate을 DAO에 전달하여 데이터베이스 작업을 수행합니다.
 */
@Service
public class MemberService {
	
	@Autowired
	private SqlSessionTemplate sqlSession;
	
	@Autowired
	private MemberDao memberDao;
    
	@Autowired // MailService 빈 주입
	private MailService mailService; 
    
	//BCryptPasswordEncoder 주입 (Controller나 별도 설정 파일에서 Bean으로 등록되어 있어야 합니다.)
    @Autowired
    private BCryptPasswordEncoder passwordEncoder;
	
	// 이메일 인증 코드 유효 시간 (밀리초): 5분
    private static final long EXPIRE_TIME = 1000 * 60 * 5;	

    
    // ----------------------------------------------------------------------
    // 핵심 CRUD 및 조회 메서드
    // ----------------------------------------------------------------------

    /**
     * 로그인 요청 처리 (아이디로 회원 조회)
     */
	public Member loginMember(Member m) {
		
		// 1. DAO를 호출하여 DB에서 회원 정보를 조회합니다. (암호화된 비밀번호 포함)
		Member loginUser = memberDao.loginMember(sqlSession, m);
		        
        // 2. 조회된 회원 정보가 있고, 비밀번호 필드가 null이 아닐 경우 공백 제거 로직을 수행합니다.
        if (loginUser != null && loginUser.getMemberPwd() != null) {
            
            // DB에서 가져온 암호화된 비밀번호 문자열의 앞뒤 공백을 제거합니다.
            String dbHash = loginUser.getMemberPwd();
            String trimmedPwd = dbHash.trim();
            
            // 공백이 제거된 문자열을 Member 객체에 다시 설정합니다.
            loginUser.setMemberPwd(trimmedPwd);
        }
        
        // 3. 정리된 Member 객체를 Controller로 반환합니다.
		return loginUser;
	}
	
    /**
     * 회원가입 요청 처리
     */
	@Transactional	
	public int insertMember(Member m) {
		
		return memberDao.insertMember(sqlSession, m);
	}
	
    /**
     * 회원 정보 수정
     */
	@Transactional
	public int updateMember(Member m) {
		
		return memberDao.updateMember(sqlSession, m);
	}
	
    /**
     * 비밀번호 변경
     */
	@Transactional
	public int updatePwd(Member m) {
		
		return memberDao.updatePwd(sqlSession, m);
	}
	
    /**
     * 회원 탈퇴 (STATUS='N'으로 변경)
     */
	@Transactional
	public int deleteMember(String memberId) { 
		// 기존 코드에서 userId로 되어있던 매개변수를 memberId로 통일
		return memberDao.deleteMember(sqlSession, memberId);
	}
	
    /**
     * 아이디 중복 체크
     */
	public int ajaxIdCheck(String checkId) {
		
		return memberDao.ajaxIdCheck(sqlSession, checkId);
	}
    
	/**
     * 닉네임 중복 체크
     */
	public int ajaxNicknameCheck(String checkNick) {
		
		return memberDao.ajaxNicknameCheck(sqlSession, checkNick);
	}
    
	// ----------------------------------------------------------------------
	// 아이디 찾기 관련 메서드
	// ----------------------------------------------------------------------
	
	/**
	 * 이름과 이메일로 회원 아이디를 조회합니다.
	 * @param m (memberName, email 필드 사용)
	 * @return 조회된 memberId (없으면 null)
	 */
	public List<String> findIdByEmailAndName(Member m) {
		return memberDao.findIdByEmailAndName(sqlSession, m);
	}
	
	// ----------------------------------------------------------------------
	// 비밀번호 재설정 (찾기) 관련 메서드
	// ----------------------------------------------------------------------
	
	/**
	 * 아이디와 이메일로 회원의 존재 여부를 확인합니다.
	 * @param m (memberId, email 필드 사용)
	 * @return 회원이 존재하면 true, 아니면 false
	 */
	public boolean checkMemberForPwdReset(Member m) {
		return memberDao.countMemberByIdAndEmail(sqlSession, m) > 0;
	}
		
    // ----------------------------------------------------------------------
    // 이메일 인증 관련 메서드 구현
    // ----------------------------------------------------------------------

    /**
     * 6자리 랜덤 숫자 코드를 생성하는 내부 유틸리티 메서드
     */
    private String generateRandomCode() {
        // Math.random()을 사용하여 100000 (포함) ~ 999999 (포함) 범위의 6자리 숫자 생성
        int code = (int) (Math.random() * 900000) + 100000;
        return String.valueOf(code);
    }

    /**
     * 인증 코드 생성, 세션에 저장, 메일 발송
     * @param email 수신자 이메일 주소
     * @param session 인증 코드를 저장할 세션 객체
     * @return 발송된 인증 코드 (발송 실패 시 null)
     */
	public String sendVerificationCode(String email, HttpSession session) {
        
        String code = generateRandomCode();
        
        // 1. 이메일 발송
        boolean isSent = mailService.sendVerificationEmail(email, code);

        if (isSent) {
            // 2. 발송 성공 시 세션에 코드와 만료 시간 저장
            String sessionKey = "verificationCode_" + email;
            String timeKey = "verificationTime_" + email;
            
            session.setAttribute(sessionKey, code);
            session.setAttribute(timeKey, System.currentTimeMillis() + EXPIRE_TIME);
            
            return code;
        } else {
            return null; // 메일 발송 실패
        }
    }

    /**
     * 인증 코드 검증 및 세션 만료 처리
     * @param email 검증할 이메일 주소
     * @param code 사용자가 입력한 인증 코드
     * @param session 저장된 인증 코드와 만료 시간을 포함하는 세션 객체
     * @return 인증 성공 여부
     */
	public boolean verifyCode(String email, String code, HttpSession session) {
        
        String sessionKey = "verificationCode_" + email;
        String timeKey = "verificationTime_" + email;
        
        String storedCode = (String)session.getAttribute(sessionKey);
        Long storedTime = (Long)session.getAttribute(timeKey);
        
        // 1. 세션에 저장된 코드가 없거나, 사용자가 입력한 코드와 불일치하는 경우
        if (storedCode == null || !storedCode.equals(code)) {
            return false;
        }
        
        // 2. 만료 시간 체크
        long currentTime = System.currentTimeMillis();
        if (storedTime != null && currentTime > storedTime) {
            // 시간이 만료된 경우
            session.removeAttribute(sessionKey);
            session.removeAttribute(timeKey);
            return false;
        }
        
        // 3. 인증 성공 시, 세션에서 코드 제거
        session.removeAttribute(sessionKey);
        session.removeAttribute(timeKey);
        
        return true;
    }
	
	
	/**
	 * 아이디와 이메일로 회원의 존재 여부를 확인합니다.
	 * @param m (memberId, email 필드 사용)
	 * @return 회원이 존재하면 true, 아니면 false
	 */
	public boolean countMemberForPwdReset(Member m) {
		return memberDao.countMemberByIdAndEmail(sqlSession, m) > 0;
	}
	
	/**
	 * ID를 기반으로 DB에 저장된 현재 비밀번호의 해시값을 조회합니다.
	 * (DAO에 SqlSessionTemplate을 전달하는 기존 패턴 유지)
	 * @param memberId 회원 ID
	 * @return DB에 저장된 해시된 비밀번호 문자열
	 */
	public String selectPwdByMemberId(String memberId) {
		
		return memberDao.selectPwdByMemberId(sqlSession, memberId);
	}
	
	/**
	 * 최종적으로 비밀번호를 재설정합니다. (이름: resetPwd로 통일)
	 * 1. 새 비밀번호와 기존 비밀번호의 동일성 체크를 수행합니다.
	 * 2. 동일하지 않을 경우 새 비밀번호를 해싱하여 DB에 업데이트합니다.
	 * * @param memberId 비밀번호를 재설정할 회원 ID
	 * @param newPwd 사용자가 입력한 새로운 평문(Plain) 비밀번호
	 * @return DB 업데이트 결과 (1: 성공, 0: 실패)
	 * @throws Exception 비밀번호가 기존과 동일할 경우 예외 발생 (Controller로 전달)
	 */
	@Transactional
	public int resetPwd(String memberId, String newPwd) throws Exception {
	    
	    // 1. DB에서 현재 저장된 기존 비밀번호의 해시값을 조회 (DAO의 selectPwdByMemberId 호출)
	    String currentHashedPwd = memberDao.selectPwdByMemberId(sqlSession, memberId);
	    
	    // **필수 보안 공백 제거**
	    if (currentHashedPwd != null) {
	        currentHashedPwd = currentHashedPwd.trim();
	    }

	    // 2. 새로운 평문 비밀번호와 기존 해시값을 비교
	    if (currentHashedPwd != null && passwordEncoder.matches(newPwd, currentHashedPwd)) {
	        // 비교 결과, 두 비밀번호가 동일한 경우
	        throw new Exception("새 비밀번호가 기존 비밀번호와 동일 합니다.");
	    }
	    
	    // 3. 비밀번호가 기존과 다르다면, 새로운 비밀번호를 해싱
	    String newHashedPwd = passwordEncoder.encode(newPwd);
	    
	    // 4. 업데이트를 위해 Member 객체에 ID와 새 해시값 설정
	    Member member = new Member();
	    member.setMemberId(memberId);
	    member.setMemberPwd(newHashedPwd); // 해시된 비밀번호를 MemberVO에 설정
	    
	    // 5. DAO를 호출하여 DB 업데이트 (DAO의 updatePwd 호출, memberMapper.updatePwd 실행)
	    return memberDao.updatePwd(sqlSession, member);
	}
}