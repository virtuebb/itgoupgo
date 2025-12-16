package com.itgoupgo.community.info.controller;

import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itgoupgo.community.common.template.Pagination;
import com.itgoupgo.community.common.template.XssDefencePolicy;
import com.itgoupgo.community.info.model.service.InfoBoardService;
import com.itgoupgo.community.info.model.vo.InfoBoardBbs;
import com.itgoupgo.community.info.model.vo.InfoBoardFile;
import com.itgoupgo.community.info.model.vo.InfoBoardReply;
import com.itgoupgo.community.member.model.vo.Member;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/info")
public class InfoBoardController {
    
    @Autowired
    private InfoBoardService infoBoardService;
    
    // 페이지 하단에 보여질 페이징바 최대 개수 (요구사항 반영: 5)
    private static final int PAGE_LIMIT = 5;
    
    // 한 페이지에 보여질 게시글의 최대 개수 (변경 없음)
    private static final int BOARD_LIMIT = 10; 

    private final String RELATIVE_FILE_PATH = "/resources/info_upfiles/";
    
    // 🌟 [추가] 파일 개수 제한 상수
    private static final int MAX_FILES = 5;
    // ----------------------------------------------------
    // 1. 게시글 목록 조회 (list)
    // ----------------------------------------------------
    @GetMapping("/list")
    public String infoBoardList(
            @RequestParam(value="cpage", defaultValue="1") int currentPage, 
            @RequestParam Map<String, Object> paramMap, 
            Model model) {

        // DB 쿼리용 조건 맵 (Null/Empty 값이면 제외)
        Map<String, Object> condition = new HashMap<>(); 
        
        // View/Pagingbar 상태 유지를 위한 쿼리 파라미터 맵 (빈 값이라도 유지)
        // paramMap에서 cpage를 제외한 모든 요청 파라미터를 queryParams에 담습니다.
        Map<String, Object> queryParams = new HashMap<>();
        
        boolean isFiltered = false; 

        String infoCategory = (String) paramMap.get("infoCategory"); 
        String searchType = (String) paramMap.get("searchType");
        String keyword = (String) paramMap.get("keyword"); 
        
        // ----------------------------------------------------
        // 1. Controller -> DAO/Service (DB 쿼리용 condition 맵 설정)
        //    : 실제 쿼리 필터링이 필요한 유효한 값만 담음.
        // ----------------------------------------------------
        // A. 카테고리 필터링 처리
        if (infoCategory != null && !infoCategory.isEmpty()) {
            condition.put("infoCategory", infoCategory);
            queryParams.put("infoCategory", infoCategory);
            isFiltered = true; // 카테고리 필터링 적용됨
        }
        
        // B. 제목/내용/작성자 검색 처리
        if (searchType != null && !searchType.isEmpty()) {
            // searchType은 키워드의 유무와 관계없이 View에 전달되어야 폼 상태를 유지할 수 있음
            queryParams.put("searchType", searchType); 
            isFiltered = true; // 검색 타입이 선택되었으므로 필터링 적용됨

            if (keyword != null && !keyword.isEmpty()) {
            	// 🌟 [수정] 검색 키워드에 XSS 방어 적용
                String safeKeyword = XssDefencePolicy.defence(keyword);
            	
                condition.put("searchType", searchType);
                condition.put("searchKeyword", safeKeyword); // Mapper에서 사용하는 이름
                queryParams.put("keyword", safeKeyword);
                
            } else {
                 // 키워드는 비어있지만, searchType만 넘어온 경우 (예: '제목' 선택 후 빈칸 검색)
                 // View가 폼 상태를 유지할 수 있도록 빈 키워드를 명시적으로 넣어 페이징바에 포함되도록 함
                 queryParams.put("keyword", "");
            }
        }
        
        
        // =======================================================
        // 1. listCount 조회
        int listCount = infoBoardService.selectBoardListCount(condition); 
        
        // [최종 방어 로직] 페이지 초과 요청 방지 및 강제 조정
        int maxPage = (int) Math.ceil((double) listCount / BOARD_LIMIT); 

        if (maxPage > 0 && currentPage > maxPage) {
            currentPage = maxPage;
        } 
        
        if (listCount == 0 && currentPage > 1) {
            currentPage = 1;
        }
        // 방어 로직 끝

        // 2. Pagination 객체 생성 (올바른 순서: currentPage, listCount, PAGE_LIMIT, BOARD_LIMIT)
        Pagination pi = new Pagination(currentPage, listCount, PAGE_LIMIT, BOARD_LIMIT);

        // 3. Service를 통해 게시글 목록 조회 (조정된 currentPage를 가진 pi 사용)
        List<InfoBoardBbs> list = infoBoardService.selectBoardList(pi, condition);
        
        // 4. View에 전달
        model.addAttribute("list", list);
        model.addAttribute("pi", pi);
        model.addAttribute("isInfoSearch", isFiltered ? "Y" : ""); 
        model.addAttribute("infoSearchParams", queryParams); 
        
        return "info/infoListView";
    }
    
    // ----------------------------------------------------
    // 2. 게시글 등록 폼 이동 (enrollForm)
    // ----------------------------------------------------
    @GetMapping("/enrollForm")
    public String infoEnrollForm(HttpSession session, RedirectAttributes ra) {
    		Member loginUser = (Member)session.getAttribute("loginUser");// loginUser 객체 가져오기 [cite: 3]
    		    
    		    // 🌟 수정 시작: 로그인 여부와 ID가 'admin'인지 동시에 체크
    		    if (loginUser == null || !"admin".equals(loginUser.getMemberId())) { 
    		        ra.addFlashAttribute("alertMsg", "관리자만 접근 가능합니다."); // 메시지 변경
    		        return "redirect:/info/list";
    		    }
    		    // 🌟 수정 끝
        return "info/infoEnrollForm";
    }
    
    // ----------------------------------------------------
    // 3. 게시글 등록 (insert)
    // ----------------------------------------------------
    @PostMapping("/insert")
    public String insertBoard(
            InfoBoardBbs infoBbs, 
            @RequestParam(value="upFileList", required=false) List<MultipartFile> upFileList,
            HttpSession session,
            RedirectAttributes ra) {
        
        Member loginUser = (Member)session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getMemberId())) {
        		ra.addFlashAttribute("alertMsg", "관리자 권한이 없습니다."); // 메시지 변경
            return "redirect:/info/list"; 
        }
        infoBbs.setMemberNo(loginUser.getMemberNo()); 
        
        List<InfoBoardFile> fileList = new ArrayList<>();
        try {
        		// 🌟 [추가] 등록 시 파일 개수 제한 검증
            if (upFileList != null) {
                int newUploadCount = 0;
                for (MultipartFile upFile : upFileList) {
                    if (upFile != null && !upFile.isEmpty() && upFile.getSize() > 0) {
                        newUploadCount++;
                    }
                }
                
                if (newUploadCount > MAX_FILES) {
                    ra.addFlashAttribute("alertMsg", "파일 첨부 오류: 기존 파일을 포함하여 최대 " + MAX_FILES + "개의 파일까지만 첨부 가능합니다. 파일 개수를 확인해주세요.");
                    ra.addFlashAttribute("fileLimitError", true);
                    // 등록 폼으로 다시 이동
                    return "redirect:/info/enrollForm"; 
                }
                
                 for (MultipartFile upFile : upFileList) {
                    if (upFile != null && !upFile.isEmpty() && upFile.getSize() > 0) {
                        String changeName = saveFile(upFile, session); // 파일 물리적 저장
                        
                        InfoBoardFile file = new InfoBoardFile();
                        file.setOriginName(upFile.getOriginalFilename());
                        file.setChangeName(changeName);
                        file.setFilePath(RELATIVE_FILE_PATH);
                        fileList.add(file);
                    }
                }
            }
            
            // 서버 측 XSS 방어: 제목/내용 치환 ⬅️ 추가된 로직
            if (infoBbs.getInfoTitle() != null) infoBbs.setInfoTitle(XssDefencePolicy.defence(infoBbs.getInfoTitle()));
            if (infoBbs.getInfoContent() != null) infoBbs.setInfoContent(XssDefencePolicy.defence(infoBbs.getInfoContent()));
            
            infoBoardService.insertBoard(infoBbs, fileList);
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 등록되었습니다.");
            return "redirect:/info/detail?infoNo=" + infoBbs.getInfoNo();
            
        } catch (Exception e) {
        		// 롤백 발생 시 첨부했던 파일 물리적 삭제 (Clean-up)
            // [수정 3] 상대 경로를 다시 실제 경로로 변환하여 삭제
            String rootPath = session.getServletContext().getRealPath(RELATIVE_FILE_PATH);
            for(InfoBoardFile file : fileList) {
                new File(rootPath + file.getChangeName()).delete(); 
            }
            e.printStackTrace();
            ra.addFlashAttribute("alertMsg", "게시글 등록에 실패했습니다. 관리자에게 문의하세요.");
            return "redirect:/info/list"; 
        }
    }
    
    // ----------------------------------------------------
    // 4. 게시글 상세 조회 (detail)
    // ----------------------------------------------------
    @GetMapping("/detail")
    public String boardDetail(@RequestParam("infoNo") int infoNo,
    		Model model,
    		RedirectAttributes ra,
    		HttpSession session) {
        
        try {
            InfoBoardBbs iBbs = infoBoardService.selectBoardDetailAndIncreaseCount(infoNo); 
            
            if (iBbs != null) {
            		boolean isBookmarked = false;
                Member loginUser = (Member) session.getAttribute("loginUser");
                
                // 로그인 상태일 때만 북마크 상태를 확인합니다.
                if (loginUser != null) {
                    // Service에 구현된 메서드를 호출하여 북마크 여부(true/false)를 조회
                    isBookmarked = infoBoardService.checkBookmarkStatus(infoNo, loginUser.getMemberNo());
                }

                model.addAttribute("iBbs", iBbs);
                model.addAttribute("isBookmarked", isBookmarked); // 🌟 3. JSP로 북마크 상태 전달
                
                return "info/infoDetailView"; 
            } else {
                ra.addFlashAttribute("alertMsg", "존재하지 않거나 삭제된 게시글입니다.");
                return "redirect:/info/list"; 
            }
        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("alertMsg", "게시글 상세 조회에 실패했습니다.");
            return "redirect:/info/list"; 
        }
    }
    
    // ----------------------------------------------------
    // 5. 게시글 수정 폼 이동 (updateForm)
    // ----------------------------------------------------
    @GetMapping("/updateForm")
    public String boardUpdateForm(@RequestParam("infoNo") int infoNo, Model model, RedirectAttributes ra, HttpSession session) {
        
        Member loginUser = (Member)session.getAttribute("loginUser");
        if (loginUser == null) {
        	// ra.addFlashAttribute("alertMsg", "로그인 후 이용 가능합니다."); // 🌟 [삭제] Alert 제거
            return "redirect:/info/detail?infoNo=" + infoNo;
        }
        
        InfoBoardBbs iBbs = infoBoardService.selectBoardDetail(infoNo); 
        
        // 2. 게시글 존재 여부 확인
        if (iBbs == null) {
             // ra.addFlashAttribute("alertMsg", "존재하지 않는 게시글입니다."); // 🌟 [삭제] Alert 제거
        		System.out.println("LOG:: updateForm - 게시글이 존재하지 않습니다."); // 👈 로그 추가
        		return "redirect:/info/list";
        }
        
        // 🌟 [추가] 로그: DB에서 조회된 memberNo 값 확인
        System.out.println("LOG:: updateForm - iBbs.getMemberNo(): " + iBbs.getMemberNo()); // 👈 Null check 통과 후 안전하게 로그 출력
        
        // 3. 🌟 권한 확인: 작성자와 로그인 사용자가 동일한지 확인 🌟
        if (loginUser.getMemberNo() != iBbs.getMemberNo()) {
            // ra.addFlashAttribute("alertMsg", "작성자만 수정할 수 있습니다."); // 🌟 [삭제] Alert 제거
            return "redirect:/info/detail?infoNo=" + infoNo;
        } 
        // 🌟 [추가] 조회수 증가를 되돌림
        iBbs.setInfoView(iBbs.getInfoView() - 1);
        // 4. 권한 통과 시
        model.addAttribute("iBbs", iBbs);
        return "info/infoEnrollForm";
    }
    
    // ----------------------------------------------------
    // 6. 게시글 수정 (update)
    // ----------------------------------------------------
    @PostMapping("/update")
    public String updateBoard(
            InfoBoardBbs infoBbs,
            @RequestParam(value="upFileList", required=false) List<MultipartFile> upFileList,
            @RequestParam(value="delFileNo", required=false) String[] delFileNoArr, 
            HttpSession session,
            RedirectAttributes ra) {
    		// 🌟 [임시 코드] 전달된 값 확인
        System.out.println("전달된 infoNo: " + infoBbs.getInfoNo());
        System.out.println("전달된 infoTitle: " + infoBbs.getInfoTitle());
        System.out.println("전달된 infoContent: " + infoBbs.getInfoContent());
        
        Member loginUser = (Member)session.getAttribute("loginUser");
        // 1. 권한 확인 (로그인 사용자 정보가 infoBbs에 담겨 넘어온 memberNo와 일치하는지 확인)
        if (loginUser == null || loginUser.getMemberNo() != infoBbs.getMemberNo()) {
        		System.err.println("LOG:: 권한 오류로 Service 호출 실패."); // 👈 로그 추가
            System.err.println("로그인 유저 No: " + (loginUser != null ? loginUser.getMemberNo() : "null"));
            System.err.println("게시글 작성자 No: " + infoBbs.getMemberNo());
        	
        		// ra.addFlashAttribute("alertMsg", "권한이 없거나 로그인 상태가 만료되었습니다."); // 🌟 [삭제] Alert 제거
            return "redirect:/info/detail?infoNo=" + infoBbs.getInfoNo(); 
        }
        
        // ======================================================
        // 🌟 [핵심 수정] DB에서 현재 첨부된 파일 목록을 조회하여 정확한 개수를 얻어옵니다.
        // ======================================================
        InfoBoardBbs originalBbs = infoBoardService.selectBoardDetail(infoBbs.getInfoNo());
        
        // 게시글 번호 확인 (게시글이 DB에 없는 경우 방어)
        if (originalBbs == null) {
            ra.addFlashAttribute("alertMsg", "존재하지 않는 게시글입니다."); 
            return "redirect:/info/list";
        }

        // 1. 기존에 첨부되어 있던 파일 개수 확인 (DB 조회 결과 사용)
        int existingFileCount = 0;
        if (originalBbs.getFileList() != null) {
            existingFileCount = originalBbs.getFileList().size();
        }
        
        // 2. 삭제할 파일 개수 확인 (기존 로직 유지)
        int deletedFileCount = 0;
        if (delFileNoArr != null) {
            deletedFileCount = delFileNoArr.length;
        }
        
        // 3. 새로 업로드된 파일 개수 확인 (실제 파일이 있는 경우만 카운트)
        int newUploadCount = 0;
        if (upFileList != null) {
            for (MultipartFile upFile : upFileList) {
                // 빈 MultipartFile 객체를 제외하고 실제 파일만 카운트
                if (upFile != null && !upFile.isEmpty() && upFile.getSize() > 0) {
                    newUploadCount++;
                }
            }
        }
        
        // 최종 파일 개수 계산: (기존 개수 - 삭제될 개수) + 새로 업로드된 개수
        int finalFileCount = (existingFileCount - deletedFileCount) + newUploadCount;

        // 🌟 최종 검증: 5개 초과 시 등록 실패 처리 (인라인 메시지 사용)
        if (finalFileCount > MAX_FILES) {
            ra.addFlashAttribute("alertMsg", 
                                 "첨부 파일은 최대 " + MAX_FILES + "개까지만 유지할 수 있습니다. (현재 등록/유지 예정 개수: " + finalFileCount + "개)");
            ra.addFlashAttribute("fileLimitError", true);
            // 수정 폼으로 다시 이동
            return "redirect:/info/updateForm?infoNo=" + infoBbs.getInfoNo(); 
        }
        
        List<InfoBoardFile> newFileList = new ArrayList<>();
        try {
            if (upFileList != null && !upFileList.isEmpty()) {
                 for (MultipartFile upFile : upFileList) {
                	 // 🌟 [점검] 파일이 비어있는지 확인하는 조건문 강화
                	 	if (upFile != null && !upFile.isEmpty() && upFile.getSize() > 0) {
                         String changeName = saveFile(upFile, session); // 파일 물리적 저장
                         
                         InfoBoardFile file = new InfoBoardFile();
                         file.setOriginName(upFile.getOriginalFilename());
                         file.setChangeName(changeName);
                         file.setFilePath(RELATIVE_FILE_PATH);
                         newFileList.add(file);
                     }
                }
            }
            
            infoBoardService.updateBoard(infoBbs, newFileList, delFileNoArr);
            // ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 수정되었습니다.");
            return "redirect:/info/detail?infoNo=" + infoBbs.getInfoNo();
            
        } catch (Exception e) {
        	// 실패 시 새로 첨부했던 파일 물리적 삭제 (Clean-up)
            // 상대 경로를 다시 실제 경로로 변환하여 삭제
            String rootPath = session.getServletContext().getRealPath(RELATIVE_FILE_PATH);
            for(InfoBoardFile file : newFileList) {
                new File(rootPath + file.getChangeName()).delete(); 
            }
            e.printStackTrace();
            //ra.addFlashAttribute("alertMsg", "게시글 수정에 실패했습니다. 관리자에게 문의하세요.");
            return "redirect:/info/detail?infoNo=" + infoBbs.getInfoNo(); 
        }
    }
    
    // ----------------------------------------------------
    // 7. 게시글 삭제 (delete)
    // ----------------------------------------------------
    @GetMapping("/delete")
    public String deleteBoard(@RequestParam("infoNo") int infoNo,
    							 RedirectAttributes ra,
    							 HttpSession session) {
        
        Member loginUser = (Member)session.getAttribute("loginUser");
        if (loginUser == null) {
            ra.addFlashAttribute("alertMsg", "로그인 후 이용 가능합니다.");
            return "redirect:/info/detail?infoNo=" + infoNo;
        }
        
        try {
            infoBoardService.deleteBoard(infoNo); 
            ra.addFlashAttribute("alertMsg", "게시글이 성공적으로 삭제되었습니다.");
            return "redirect:/info/list";
        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("alertMsg", "게시글 삭제에 실패했습니다.");
            return "redirect:/info/detail?infoNo=" + infoNo;
        }
    }
    
    // ----------------------------------------------------
    // 8. 파일 다운로드 (download)
    // ----------------------------------------------------
    @GetMapping("/download")
    public void fileDownload(
            @RequestParam("fileNo") int fileNo,
            HttpServletResponse response,
            HttpSession session) throws IOException {
        
    	// 1. 파일 정보 조회 (DB)
        InfoBoardFile file = infoBoardService.selectInfoFile(fileNo); 
        
        if (file == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found in database.");
            return;
        }
        
        // 2. 물리적 저장 경로 설정
        // 절대 경로 = 서버 실제 경로 + 정의된 상대 경로 + 변경된 파일명
        String filePath = session.getServletContext().getRealPath(RELATIVE_FILE_PATH) + file.getChangeName(); 
        
        File downFile = new File(filePath);
        
        if (!downFile.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Physical file not found on server.");
            return;
        }
        
        // 3. 파일 다운로드 처리 (기존 로직 유지)
        String originName = file.getOriginName();
        String encodedFileName;
        try {
        	encodedFileName = java.net.URLEncoder.encode(originName, "UTF-8").replaceAll("\\+", "%20");
        } catch (UnsupportedEncodingException e) {
        	encodedFileName = originName; // 인코딩 실패 시 원본 이름 사용 (다운로드 문제 발생 가능)
        }
        
        response.setContentType("application/octet-stream"); 
        response.setHeader("Content-Disposition", "attachment; filename=\"" + encodedFileName + "\""); 
        response.setContentLength((int) downFile.length());
        
        try (
            java.io.FileInputStream fis = new java.io.FileInputStream(downFile);
            java.io.OutputStream os = response.getOutputStream();
        ) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            os.flush();
        }
    }
    
    // ===================================
    // 파일 저장 유틸리티 메서드
    // ===================================
    /**
     * 전달받은 MultipartFile을 서버의 지정된 경로에 저장 후 변경된 파일명을 반환합니다.
     * @param upFile 업로드된 파일
     * @param session HTTP 세션 객체
     * @return 변경된 파일명 (ChangeName)
     */
    private String saveFile(MultipartFile upFile, HttpSession session) {
        
    	// 파일 저장 경로를 서버가 인식하는 실제 경로로 변경
        String rootPath = session.getServletContext().getRealPath(RELATIVE_FILE_PATH);
    	
        String originName = upFile.getOriginalFilename();
        String ext = originName.substring(originName.lastIndexOf("."));
        String changeName = UUID.randomUUID().toString() + ext; 
        
        // 저장 경로 지정 및 폴더 생성
        File folder = new File(rootPath);
        if (!folder.exists()) {
            folder.mkdirs(); 
        }
        
        // 파일 저장 (물리적)
        try {
            upFile.transferTo(new File(rootPath + changeName));
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("파일 저장에 실패했습니다.", e);
        }
        
        return changeName;
    }
    
	// ----------------------------------------------------
	// 9. 북마크 토글 (등록/삭제)
    // ----------------------------------------------------
    /**
     * AJAX 요청: 북마크 상태를 토글 (등록/삭제)
     * @param infoNo 게시글 번호
     * @param session 현재 세션
     * @return 결과 코드 ("INSERTED", "DELETED", "NOLOGIN", "ERROR")
     */
    @ResponseBody // 응답 본문에 문자열(결과 코드)을 그대로 반환
    @PostMapping("/bookmark")
    public String bookmarkToggle(@RequestParam("infoNo") int infoNo, HttpSession session) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        
        // 1. 로그인 여부 확인
        if (loginUser == null) {
            return "NOLOGIN"; 
        }
        
        try {
            int memberNo = loginUser.getMemberNo();
            
            // 2. Service의 토글 로직 실행
            String result = infoBoardService.bookmarkToggle(infoNo, memberNo);
            
            return result; // "INSERTED" 또는 "DELETED" 반환
            
        } catch (RuntimeException e) {
            // Service에서 발생시킨 트랜잭션 오류 처리 (DB 문제 등)
            e.printStackTrace();
            return "ERROR";
            
        } catch (Exception e) {
            // 기타 예상치 못한 오류
            e.printStackTrace();
            return "ERROR";
        }
    }
    
    // ===================================
    // 🌟 댓글 기능 (Reply)
    // ===================================

    /**
     * AJAX 요청: 댓글 목록 조회
     * @param infoNo 댓글 목록을 조회할 게시글 번호
     * @return JSON 형식의 댓글 목록 (List<InfoReply>)
     */
    @ResponseBody
    @GetMapping(value = "/replyList", produces = "application/json; charset=UTF-8")
    public List<InfoBoardReply> selectReplyList(@RequestParam("infoNo") int infoNo) {
        return infoBoardService.selectReplyList(infoNo);
    }
    
    /**
     * AJAX 요청: 댓글 등록
     * @param infoReply 댓글 정보 (infoNo, replyContent, memberNo)
     * @param session 현재 세션
     * @return 등록 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/insertReply")
    public boolean insertReply(InfoBoardReply infoReply, HttpSession session) {
        
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
        		// [A] 로그인 상태가 아님 (loginUser가 null)
            System.out.println("로그인 상태가 아닙니다. 댓글 등록 불가.");
            return false;
        }
        
        // VO에 작성자 회원 번호 추가
        infoReply.setMemberNo(loginUser.getMemberNo());
        
        // 서버 측 XSS 방어: 댓글 내용 치환 ⬅️ 추가된 로직
        if (infoReply.getReplyContent() != null) infoReply.setReplyContent(XssDefencePolicy.defence(infoReply.getReplyContent()));
        
        // ------------------------------------------------------------------
        // 💡 디버깅 코드 추가: 전달되는 파라미터 및 회원 번호 확인
        // ------------------------------------------------------------------
        System.out.println("댓글 등록 시도: INFO_NO: " + infoReply.getInfoNo()); // 게시글 번호
        System.out.println("댓글 등록 시도: MEMBER_NO: " + infoReply.getMemberNo()); // 작성자 회원 번호
        System.out.println("댓글 등록 시도: REPLY_CONTENT: " + infoReply.getReplyContent()); // 댓글 내용
        // -----
        
        // Service 호출
        return infoBoardService.insertReply(infoReply);
    }
    
    /**
     * AJAX 요청: 댓글 수정
     * @param replyNo 수정할 댓글 번호
     * @param replyContent 수정할 댓글 내용
     * @param session 현재 세션
     * @return 수정 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/updateReply")
    public boolean updateReply(@RequestParam("replyNo") int replyNo, @RequestParam("replyContent") String replyContent, HttpSession session) {
        Member loginUser = (Member) session.getAttribute("loginUser");
        if (loginUser == null) {
            return false;
        }
        // 서버 측 XSS 방어: 댓글 내용 치환 ⬅️ 추가된 로직
        String safeContent = (replyContent != null) ? XssDefencePolicy.defence(replyContent) : "";
        
        // 안전하게 치환된 내용(safeContent)을 Service로 전달하도록 수정
        return infoBoardService.updateReply(replyNo, loginUser.getMemberNo(), safeContent);
    }
    
    /**
     * AJAX 요청: 댓글 삭제 (논리적 삭제)
     * @param replyNo 삭제할 댓글 번호
     * @return 삭제 성공 여부 (true/false)
     */
    @ResponseBody
    @PostMapping("/deleteReply")
    public boolean deleteReply(@RequestParam("replyNo") int replyNo) {
        // Service 호출 (작성자 확인 로직은 JS에서 처리하거나, Service/Mapper에서 WHERE 절에 memberNo를 추가하여 처리해야 함)
        return infoBoardService.deleteReply(replyNo);
    }
}