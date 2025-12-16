<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700&display=swap" rel="stylesheet">
<title>Insert title here</title>
<style>	
/*내 정보 조회 및 수정 스타일*/

	#profile-List {
	    flex: 0 0 360px; /* 고정 폭 */
	    margin-right: 20px;
	    height: auto;
	    min-height: 650px;
	    border: 1px solid lightgray;
	    box-sizing: border-box;
	}
	

	#wrap > h2, #profile-List {
		margin-left : 300px;
	}
	
	#title {
		width : 1200px;
		margin-left : 300px;
	} 
	   /*프로필, 닉네임 영역*/
    #myInfo1 {
    	height : 225px;
    	display: flex;
	    flex-direction: column;
	    align-items: center;
	    position: relative;
    }
    
    #myInfo1 > div {
    	width : 360px;
    	height : 110px;

 	}
    
    #profile-image {
        width: 80px;
        height: 80px;
        border-radius: 50%;
        position: absolute;
        margin-top: 65px;
    }
    
    p {
    	font-size : 14px;	
    }
      
    /*내 정보 및 글 조회등 메뉴바 영역*/
    #myInfo2 > table  {
    	width : 360px;
    	height : 425px;
    	
    }
 
     #myInfo2 > table td {
        font-size : 18px;
        border-top: solid lightgray 1px;
    }
    
    .mypageList {
    	text-decoration: none;
        color : black;
        padding-left : 14px;
        padding-right : 180px;
    }
    
    .mypageList:hover {
    	color : blue;
    }
    
    /* 모달 스타일 */
    .modal {
	  display: none; 
	  position: fixed; 
	  z-index: 9999; 
	  left: 50%;
	  top: 50%;
	  transform: translate(-50%, -50%); /* 정확히 화면 중앙에 위치 */
	  width: 80%; 
	  height: 100%; 
	  overflow: auto; 
	  background-color: rgba(0,0,0,0.0); 
	}
	
	
	/* 모달 콘텐츠 */
	.modal-content {
	  background-color: #fefefe;
	  margin: 10% auto; 
	  padding: 20px;
	  border: 1px solid #888;
	  width: 50%; 
	  border-radius: 8px;
	  position: relative;
	}
	
	/* 닫기 버튼 */
	.close {
	  color: #aaa;
	  float: right;
	  font-size: 28px;
	  font-weight: bold;
	  cursor: pointer;
	}

	.close:hover,
	.close:focus {
	  color: black;
	}
	
	
	#bookmarkTable, #likeTable {
		border-collapse: separate; 
	  	border: none;
	  	border-spacing: 0 10px; 
	}
	

	#bookmarkTable td,
	#likeTable td {
	    border: none; 
	    padding: 8px;           /* 여백 */
	    text-align: left;       /* 정렬 */
	 	overflow: hidden;    
	}
	
	
	#bookmarkTable a,
	#likeTable a {
	 	text-decoration: none; /* 밑줄 제거 */
	  	color: black;           /* 글자색 변경 (선택) */
	}

	#bookmarkTable a:hover,
	#likeTable a:hover {
 	 	text-decoration: underline; /* (선택) 마우스 올렸을 때만 밑줄 */
  		color: #0078d7;             /* hover 시 색상 */
	}
	
	
	#bookmarkTable td:first-child,
	#likeTable td:first-child {
  	width: 20%;       /* 칸 폭 줄이기 (px, %, em 가능) */
  	color: gray;     /* 글자색 변경 */
  	font-size : 12px;
	}
	
	#bookmarkTable td:nth-child(3),
	#likeTable td:nth-child(3) {
  	text-align : right;
  	color: gray;     /* 글자색 변경 */
	}
	
	/* 행마다 다른 색 적용 */
	#bookmarkTable tr:nth-child(odd),
	#likeTable tr:nth-child(odd) {
	    background-color: #f9f9f9;
	}
	
	#bookmarkTable tr:nth-child(even),
	#likeTable tr:nth-child(even) {
	    background-color: #fff;
	}	
</style>
	
	
</style>
</head>
<body>

	<div id="title">
			<br><br>
			<h2> 내 정보 </h2>
			<br>
	</div>

	<div id="profile-List">
		<div id="myInfo1">
			<div></div>
			<img src="${pageContext.request.contextPath}/resources/profileImages/koongya.jpg" 
				 alt="프로필 이미지" id="profile-image">
			<br><br>	 
			<p>닉네임</p>	 
		</div>
		
		<div id="myInfo2">
			<table>
           	    <tr><td><a href="${pageContext.request.contextPath}/myPage" class="mypageList">내 정보 조회 및 수정</a></td></tr>
                <tr><td><a href="${pageContext.request.contextPath}/myPage/pwdEdit" class="mypageList">비밀번호 수정 </a></td></tr>
                <tr><td><a href="${pageContext.request.contextPath}/myPage/myPost" class="mypageList">내 글 조회</a></td></tr>
                <tr><td><a href="${pageContext.request.contextPath}/myPage/myComment" class="mypageList">내 댓글 조회</a></td></tr>
                <tr><td><a href="#" class="mypageList" onclick="openBookmarkModal(event)">북마크 한 게시글</a></td></tr>
                <tr><td><a href="#" class="mypageList" onclick="openLikeModal(event)">좋아요 한 게시글</a></td></tr>
                <tr><td><a href="${pageContext.request.contextPath}/myPage/messageBox" class="mypageList"
							   onclick="window.open(this.href, '쪽지함', 'width=560, height=800'); return false;">쪽지함</a></td></tr>
                <tr><td><a href="${pageContext.request.contextPath}/myPage/deleteAccount" class="mypageList">회원탈퇴</a></td></tr>
            </table>
		</div>
		
			</div>
	<div id="bookmarkModal" class="modal">
	  <div class="modal-content">
	    <span class="close" onclick="closeBookmarkModal()">&times;</span>
	    <h5 style="margin : 0px 0px 20px 30px;">북마크 한 게시글</h5>
		    <table id="bookmarkTable" border="1" style="width:100%; border-collapse: collapse;">
			   <tbody>
				    <!-- JS로 북마크 게시글 행 채우기 -->
			   </tbody>		   
	    	</table>
	     
	
	  </div>
	</div>
	
	<div id="likeModal" class="modal">
	  <div class="modal-content">
	    <span class="close" onclick="closeLikeModal()">&times;</span>
	    <h5 style="margin : 0px 0px 20px 30px;">좋아요 한 게시글</h5>
		    <table id="likeTable" border="1" style="width:100%; border-collapse: collapse;">
			   <tbody>
				    <!-- JS로 북마크 게시글 행 채우기 -->
			   </tbody>		   
	    	</table>
	     
	
	  </div>
	</div>
	<jsp:include page="../mypage/myBookmark.jsp" />
	<jsp:include page="../mypage/myLike.jsp" />
		

</body>
</html>