package com.itgoupgo.community.knowledge.controller;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.common.template.FileRenamePolicy;
import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.common.template.XssDefencePolicy;
import com.itgoupgo.community.knowledge.model.service.KnowledgeService;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeAttachment;
import com.itgoupgo.community.knowledge.model.vo.KnowledgeBbs;
import com.itgoupgo.community.knowledge.model.vo.Reply;
import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * KnowledgeController
 * 지식공유 게시판 관련 요청을 처리하는 컨트롤러입니다.
 */
@Controller
@RequestMapping("/knowledge")
public class KnowledgeController {

    @Autowired
    private KnowledgeService knowledgeService;

    /**
     * 게시글 목록 조회 (페이징 적용)
     */
    @GetMapping("/list")
    public String selectList(@RequestParam(value="cpage", defaultValue="1") int currentPage,
            @RequestParam(value="category", required=false) String category,
            @RequestParam(value="searchType", required=false) String searchType,  // 추가
            @RequestParam(value="keyword", required=false) String keyword,
            Model model) {
        
        Map<String, String> searchMap = new HashMap<>();
        if (category != null && !category.isEmpty()) {
            searchMap.put("category", category);
        }
        if (keyword != null && !keyword.isEmpty()) {
            // 검색 키워드 XSS 방어 적용
            String safeKeyword = XssDefencePolicy.defence(keyword);
            searchMap.put("keyword", safeKeyword);
            // searchType 추가
            if (searchType != null && !searchType.isEmpty()) {
                searchMap.put("searchType", searchType);
            }
        }

        int listCount = knowledgeService.selectListCount(searchMap);
        Pagination pi = new Pagination(currentPage, listCount, 5, 10);
        ArrayList<KnowledgeBbs> list = knowledgeService.selectList(pi, searchMap);
        
        model.addAttribute("list", list);
        model.addAttribute("pi", pi);
        
        // 페이징바를 위한 변수 설정
        boolean isKnowledgeSearch = searchMap.size() > 0;
        model.addAttribute("isKnowledgeSearch", isKnowledgeSearch ? "Y" : "");
        Map<String, Object> queryParams = new HashMap<>();
        if (category != null && !category.isEmpty()) {
            queryParams.put("category", category);
        }
        if (searchType != null && !searchType.isEmpty()) {  // 추가
            queryParams.put("searchType", searchType);
        }
        if (keyword != null && !keyword.isEmpty()) {
            // 뷰로 전달되는 쿼리 파라미터도 정화된 키워드를 사용
            String safeKeyword = XssDefencePolicy.defence(keyword);
            queryParams.put("keyword", safeKeyword);
        }
        model.addAttribute("knowledgeSearchParams", queryParams);
        
        return "knowledge/knowledgeListView"; 
    }

    /**
     * 게시글 상세 조회
     */
    @GetMapping("/detail")
    public String selectKnowledgeBbs(@RequestParam(value="kno") int knowledgeNo, Model model, HttpSession session) {

    	int result = knowledgeService.increaseCount(knowledgeNo);
    	
    	if(result > 0) {
    		KnowledgeBbs know = knowledgeService.selectKnowledgeBbs(knowledgeNo);
    		KnowledgeAttachment at = knowledgeService.selectAttachment(knowledgeNo);
    		
    		know.setAttachment(at);
    	    System.out.println("조회된 데이터: " + know);
    	    
    		model.addAttribute("know", know);
			model.addAttribute("at", at);
			
			return "knowledge/knowledgeDetailView";
    	
    	} else {
    		model.addAttribute("errorMsg", "조회에 실패 했습니다.");
    		return "knowledge/knowledgeListView";
    	}
    }
    
    // 글 수정 폼 조회
    @GetMapping("/updateForm")
    public String updateForm(@RequestParam("kno") int knowledgeNo, Model model) {
        KnowledgeBbs know = knowledgeService.selectKnowledgeForUpdate(knowledgeNo);
        
        if (know != null) {
            model.addAttribute("know", know);
            return "knowledge/knowledgeUpdateForm";
        } else {
            model.addAttribute("errorMsg", "수정할 게시글 조회에 실패했습니다.");
            return "common/errorPage";
        }
    }
    
 // 게시글 수정 처리
    @PostMapping("/update")
    public String updateKnowledge(
            @RequestParam("knowledgeNo") int knowledgeNo,
            @RequestParam("knowledgeTitle") String knowledgeTitle,
            @RequestParam("knowledgeContent") String knowledgeContent,
            @RequestParam("knowledgeCategory") String knowledgeCategory,
            @RequestParam(value = "attachment.fileNo", required = false) Integer fileNo,
            @RequestParam(value = "upfile", required = false) MultipartFile newFile,
            HttpSession session,
            Model model) {

        System.out.println("========== 게시글 수정 시작 ==========");
        System.out.println("게시글 번호: " + knowledgeNo);
        System.out.println("제목: " + knowledgeTitle);
        System.out.println("카테고리: " + knowledgeCategory);
        System.out.println("기존 파일 번호: " + fileNo);
        
        // 로그인 체크
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            System.out.println("⚠️ 로그인 필요");
            model.addAttribute("errorMsg", "로그인이 필요합니다.");
            return "redirect:/member/login";
        }
        
    // KnowledgeBbs 객체 생성
    KnowledgeBbs know = new KnowledgeBbs();
    know.setKnowledgeNo(knowledgeNo);
    // 서버측 XSS 방어 적용
    String safeTitle = (knowledgeTitle != null) ? XssDefencePolicy.defence(knowledgeTitle) : null;
    String safeContent = (knowledgeContent != null) ? XssDefencePolicy.defence(knowledgeContent) : null;
    know.setKnowledgeTitle(safeTitle);
    know.setKnowledgeContent(safeContent);
    know.setKnowledgeCategory(knowledgeCategory);
    know.setMemberNo(loginUser.getMemberNo());
        
        // 파일 처리
        String relativePath = "/resources/knowledge_upfiles/";
        
        // 폴더 자동 생성
        String savePath = session.getServletContext().getRealPath(relativePath);
        File folder = new File(savePath);
        if (!folder.exists()) {
            folder.mkdirs();
            System.out.println("📁 업로드 폴더 생성: " + savePath);
        }
        
        // 새 파일 업로드 여부 확인
        if (newFile != null && !newFile.isEmpty()) {
            System.out.println("📎 새 파일 업로드: " + newFile.getOriginalFilename());
            
            KnowledgeAttachment attachment = new KnowledgeAttachment();
            
            // 기존 파일이 있으면 삭제
            if (fileNo != null && fileNo > 0) {
                attachment.setFileNo(fileNo);
                
                KnowledgeAttachment oldAtt = knowledgeService.selectAttachment(knowledgeNo);
                if (oldAtt != null && oldAtt.getChangeName() != null) {
                    String absolutePath = session.getServletContext().getRealPath(oldAtt.getFilePath());
                    File oldFile = new File(absolutePath + oldAtt.getChangeName());
                    if (oldFile.exists() && oldFile.delete()) {
                        System.out.println("🗑️ 기존 파일 삭제 완료");
                    }
                }
            }
            
            // 새 파일 저장
            String changeName = FileRenamePolicy.saveFile(newFile, session, relativePath);
            
            if (changeName != null) {
                attachment.setOriginName(newFile.getOriginalFilename());
                attachment.setChangeName(changeName);
                attachment.setFilePath(relativePath);
                know.setAttachment(attachment);
                System.out.println("✅ 새 파일 저장 완료: " + changeName);
            } else {
                System.out.println("❌ 파일 저장 실패");
                model.addAttribute("errorMsg", "새 파일 저장 중 오류가 발생했습니다.");
                return "common/errorPage";
            }
            
        } else {
            System.out.println("ℹ️ 파일 변경 없음");
            // 파일 변경 없음 - 기존 파일 유지
            if (fileNo != null && fileNo > 0) {
                KnowledgeAttachment existingAtt = new KnowledgeAttachment();
                existingAtt.setFileNo(fileNo);
                know.setAttachment(existingAtt);
            }
        }
        
        // DB 업데이트
        int result = knowledgeService.updateKnowledge(know);
        System.out.println("DB 업데이트 결과: " + result);
        
        if (result > 0) {
            session.setAttribute("alertMsg", "게시글이 성공적으로 수정되었습니다.");
            System.out.println("========== 게시글 수정 완료 ==========");
            return "redirect:/knowledge/detail?kno=" + know.getKnowledgeNo();
        } else {
            System.out.println("❌ 게시글 수정 실패");
            model.addAttribute("errorMsg", "게시글 수정에 실패했습니다.");
            return "common/errorPage";
        }
    }

    /**
     * 게시글 등록 폼 이동
     */
    @GetMapping("/enrollForm")
    public String enrollForm() {
        return "knowledge/knowledgeEnrollForm";
    }

    /**
     * 게시글 등록 처리
     */
    @PostMapping("/insert")
    public ModelAndView insertKnowledge(
            KnowledgeBbs k,
            @RequestParam(value = "upfile", required = false) MultipartFile upfile,
            ModelAndView mv,
            HttpSession session) { 

        Member loginUser = (Member) session.getAttribute("loginUser");
        
        if (loginUser == null) {
            mv.addObject("alertMsg", "로그인 정보가 없습니다.");
            mv.setViewName("member/loginForm");
            return mv;
        }
        
    k.setMemberNo(loginUser.getMemberNo()); 
    k.setMemberNick(loginUser.getMemberNick()); 

    // 서버측 XSS 방어 적용 (제목/내용)
    if (k.getKnowledgeTitle() != null) k.setKnowledgeTitle(XssDefencePolicy.defence(k.getKnowledgeTitle()));
    if (k.getKnowledgeContent() != null) k.setKnowledgeContent(XssDefencePolicy.defence(k.getKnowledgeContent()));

        KnowledgeAttachment at = null;
        
        if(!((MultipartFile) upfile).getOriginalFilename().equals("")) {
            String changeName = FileRenamePolicy.saveFile(upfile, session, "/resources/knowledge_upfiles/");
            
            at = new KnowledgeAttachment();
            at.setOriginName(upfile.getOriginalFilename());
            at.setChangeName(changeName);
            at.setFilePath("/resources/knowledge_upfiles/");  // ✅ 이 줄을 수정! (board_upfiles → knowledge_upfiles)
        }

        int result = knowledgeService.insertKnowledge(k, at);
        
        if(result > 0) { 
            session.setAttribute("alertMsg", "성공적으로 게시글이 등록되었습니다.");
            mv.setViewName("redirect:/knowledge/list");
            return mv;
        } else { 
            if(at != null) {
                String savePath = session.getServletContext().getRealPath("/resources/knowledge_upfiles/");  // ✅ 이 줄도 수정!
                new File(savePath + at.getChangeName()).delete();
            }
            mv.addObject("errorMsg", "게시글 작성에 실패했습니다.");
            mv.setViewName("common/errorPage");
        }
        
        return mv;
    }	
    
    /**
     * 게시글 삭제
     */
    @GetMapping("/delete")
    public String deleteKnowledgeBbs(@RequestParam(value="kno") int knowledgeNo, RedirectAttributes ra) {
        int result = knowledgeService.deleteKnowledgeBbs(knowledgeNo);
        
        if (result > 0) {
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 삭제되었습니다.");
            return "redirect:/knowledge/list";
        } else {
            ra.addFlashAttribute("alertMsg", "게시글 삭제에 실패했습니다.");
            return "redirect:/knowledge/detail?kno=" + knowledgeNo;
        }
    }

    // 댓글 조회
    @GetMapping(value = "rlist", produces = "application/json; charset=UTF-8")
    @ResponseBody
    public List<Reply> selectReplyList(@RequestParam("kno") int knowledgeNo) {
        System.out.println("댓글 목록 조회 AJAX 요청. KnowledgeNo: " + knowledgeNo);
        return knowledgeService.selectReplyList(knowledgeNo);
    }
    
    // 댓글 등록
    @PostMapping(value = "rinsert", produces = "text/plain; charset=UTF-8")
    @ResponseBody
    public String insertReply(@RequestBody Reply reply, HttpSession session) {
    	
    	if (session.getAttribute("loginUser") == null) {
            Member testUser = new Member(); 
            testUser.setMemberNo(1);      
            testUser.setMemberNick("길동이");
            session.setAttribute("loginUser", testUser);
            System.out.println("댓글 테스트 진행 중!");
        }
    	Member loginUser = (Member)session.getAttribute("loginUser");
    	
    	if (loginUser == null) { 
            return "fail"; 
        }
          reply.setMemberNo(loginUser.getMemberNo());
              // 댓글 내용 XSS 방어
              if (reply.getReplyContent() != null) reply.setReplyContent(XssDefencePolicy.defence(reply.getReplyContent()));
        
              int result = knowledgeService.insertReply(reply);
        return result > 0 ? "success" : "fail";
    }
    
    // 댓글 수정
    @PostMapping(value = "rupdate", produces = "text/plain; charset=UTF-8")
    @ResponseBody
    public String updateReply(@RequestBody Reply reply, HttpSession session) {
    	
    	Member loginUser = (Member)session.getAttribute("loginUser");
    	
    	if (loginUser == null) { 
            return "fail"; 
        }
          reply.setMemberNo(loginUser.getMemberNo());
              // 댓글 내용 XSS 방어
              if (reply.getReplyContent() != null) reply.setReplyContent(XssDefencePolicy.defence(reply.getReplyContent()));
              int result = knowledgeService.updateReply(reply);
        
        return result > 0 ? "success" : "fail";
    }
    
    // 댓글 삭제
    @PostMapping(value = "rdelete", produces = "text/plain; charset=UTF-8")
    @ResponseBody
    public String deleteReply(@RequestBody Reply reply, HttpSession session) {
    	
    	Member loginUser = (Member)session.getAttribute("loginUser");
    	
    	if (loginUser == null) { 
            return "fail"; 
        }
    	reply.setMemberNo(loginUser.getMemberNo());
    	
        int result = knowledgeService.deleteReply(reply);
        return result > 0 ? "success" : "fail";
    }
   
 // 파일 다운로드
    @GetMapping("/download")
    public void downloadFile(@RequestParam("fno") int fileNo, 
                             HttpServletResponse response, 
                             HttpSession session) throws IOException {
        
        System.out.println("========== 파일 다운로드 시작 ==========");
        System.out.println("파일 번호: " + fileNo);
        
        // 1. 파일 정보 조회
        KnowledgeAttachment attachment = knowledgeService.selectAttachmentByFileNo(fileNo);
        
        if (attachment == null) {
            System.out.println("❌ 파일 정보를 찾을 수 없음");
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "파일을 찾을 수 없습니다.");
            return;
        }
        
        System.out.println("📄 파일 정보: " + attachment);
        
        // 2. 무조건 knowledge_upfiles 폴더에서 파일 찾기
        String savePath = session.getServletContext().getRealPath("/resources/knowledge_upfiles/");
        File downloadFile = new File(savePath + attachment.getChangeName());
        
        System.out.println("📁 파일 경로: " + downloadFile.getAbsolutePath());
        System.out.println("📁 파일 존재 여부: " + downloadFile.exists());
        
        if (!downloadFile.exists()) {
            System.out.println("❌ 파일이 서버에 존재하지 않음");
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "파일이 존재하지 않습니다.");
            return;
        }
        
        // 3. 파일 다운로드 응답 설정
        String originName = attachment.getOriginName();
        String encodedFilename = new String(originName.getBytes("UTF-8"), "ISO-8859-1");
        
        response.setContentType("application/octet-stream");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + encodedFilename + "\"");
        response.setContentLengthLong(downloadFile.length());
        
        // 4. 파일 전송
        try (FileInputStream fis = new FileInputStream(downloadFile);
             BufferedInputStream bis = new BufferedInputStream(fis);
             OutputStream os = response.getOutputStream()) {
            
            byte[] buffer = new byte[4096];
            int bytesRead;
            
            while ((bytesRead = bis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            
            os.flush();
            System.out.println("✅ 파일 다운로드 완료");
            
        } catch (IOException e) {
            System.err.println("❌ 파일 다운로드 중 오류 발생: " + e.getMessage());
            throw e;
        }
    }
}