package com.itgoupgo.community.member.model.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import com.itgoupgo.community.member.model.vo.Member;

/**
 * 전통적인 방식의 DAO 클래스 (MyBatis Mapper 역할을 겸함)
 * ServiceImpl에서 SqlSessionTemplate 객체를 받아 쿼리를 실행합니다.
 * @Repository: DAO 역할임을 명시하며 Bean으로 등록
 */
@Repository
public class MemberDao {
	
	// 로그인용 쿼리문 실행 메소드 (SELECT)
	public Member loginMember(SqlSessionTemplate sqlSession, Member m) {
		
		// SELECT 문 : 단일행 조회 (selectOne 메소드)
		return sqlSession.selectOne("memberMapper.loginMember", m);
	}

	// 회원가입용 쿼리문 실행 메소드 (INSERT)
	public int insertMember(SqlSessionTemplate sqlSession, Member m) {
		
		return sqlSession.insert("memberMapper.insertMember", m);
	}
	
	// 회원 정보 수정용 쿼리문 실행 메소드 (UPDATE)
	public int updateMember(SqlSessionTemplate sqlSession, Member m) {
		
		return sqlSession.update("memberMapper.updateMember", m);
	}
	
	// 비밀번호 변경용 쿼리문 실행 메소드 (UPDATE)
	public int updatePwd(SqlSessionTemplate sqlSession, Member m) {
		
		return sqlSession.update("memberMapper.updatePwd", m);
	}
	
	// 회원 탈퇴용 쿼리문 실행 메소드 (UPDATE)
	public int deleteMember(SqlSessionTemplate sqlSession, String memberId) { //  userId -> memberId 변경
	
		return sqlSession.update("memberMapper.deleteMember", memberId); //  userId -> memberId 변경
	}

	// 아이디 중복 확인용 쿼리문 실행 메소드 (SELECT)
	public int ajaxIdCheck(SqlSessionTemplate sqlSession, String checkId) {

		return sqlSession.selectOne("memberMapper.ajaxIdCheck", checkId);
	}
    
	// 닉네임 중복 확인용 쿼리문 실행 메소드 (SELECT)
	public int ajaxNicknameCheck(SqlSessionTemplate sqlSession, String checkNickname) {

		return sqlSession.selectOne("memberMapper.ajaxNicknameCheck", checkNickname);
	}
	
	// -----------------------------------------------------
	// 계정 찾기 관련 DAO
	// -----------------------------------------------------
		
	/**
	 * 이름과 이메일로 회원 아이디를 조회합니다. (아이디 찾기)
	 * @param sqlSession
	 * @param m (memberName, email 필드 사용)
	 * @return 조회된 memberId (없으면 null)
	 */
	public List<String> findIdByEmailAndName(SqlSessionTemplate sqlSession, Member m) {
		// SELECT 문 : 단일값 조회 (selectOne 메소드, 결과 타입 String)
		return sqlSession.selectList("memberMapper.findIdByEmailAndName", m);
	}
	
	/**
	 * 아이디와 이메일로 해당 회원의 존재 여부를 확인합니다. (비밀번호 재설정 전 확인)
	 * @param sqlSession
	 * @param m (memberId, email 필드 사용)
	 * @return 일치하는 회원의 수 (0 또는 1)
	 */
	public int countMemberByIdAndEmail(SqlSessionTemplate sqlSession, Member m) {
		// SELECT 문 : 단일 카운트 조회 (selectOne 메소드, 결과 타입 _int)
		return sqlSession.selectOne("memberMapper.countMemberByIdAndEmail", m);
	}
	
	/**
	 * ID를 기반으로 DB에 저장된 현재 비밀번호의 해시값을 조회합니다.
	 * @param memberId 회원 ID
	 * @return DB에 저장된 해시된 비밀번호 문자열
	 */
	public String selectPwdByMemberId(SqlSessionTemplate sqlSession, String memberId) {

	    return sqlSession.selectOne("memberMapper.selectPwdByMemberId", memberId); 
	}
	
	
}