package com.kh.action.controller;

import java.util.ArrayList;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import com.kh.action.model.vo.Person;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class ELContorller {

	@GetMapping("el")
	public String el(HttpServletRequest request, HttpSession session) {
		// EL 기본 구문에 대해 공부할 페이지로 이동시킬 것!!
		// > 공부시 필요한 예제 데이터들을 넘겨보자
		
		//requestScope
		request.setAttribute("classRoom", "D 강의장");
		request.setAttribute("student", new Person("홍길동", 15, "남자"));
		
		//sessionScope
		// 1)HttpSession session = request.getSession();
		// 2)메소드 매개변수로 그냥 정의해서 받아 쓰기
		
		session.setAttribute("academy", "KH 정보교육원");
		session.setAttribute("teacher", new Person("카리나", 25, "여자"));
		//---------------------------------
		
		//특이 케이스용 데이터(내장객체별 중복키값)
		request.setAttribute("scope", "request");
		session.setAttribute("scope", "session");
		ServletContext application = request.getServletContext();
		application.setAttribute("scope","application");
		
		
		return "1_EL/01_el";
	}
	
	@GetMapping("el/operation")
	public String elOperation(HttpServletRequest request) {
		
		request.setAttribute("big", 10);
		request.setAttribute("small", 3);
		request.setAttribute("sOne", "안녕");
		request.setAttribute("sTwo", new String("안녕"));
		
		request.setAttribute("pOne", new Person("윈터",20,"여자"));
		request.setAttribute("pTwo", null);
		
		ArrayList<String> list1 = new ArrayList<>();
		request.setAttribute("lOne", list1);
		
		ArrayList<String> list2 = new ArrayList<>();
		list2.add("ㅋㅋㅋ");
		list2.add("ㅎㅎㅎ..");
		request.setAttribute("lTwo", list2);
		
		
		return "1_EL/02_ELOperation";
	}
	
	
}
