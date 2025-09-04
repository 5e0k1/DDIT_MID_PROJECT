<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script
	src="<%=request.getContextPath()%>/resource/js/jquery.serializejson.min.js"></script>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/member/loginCss.css" />
<script>
	$(function() {
		
		$('#idFind').on('click', function(){
			location.href = "/PlanIt/findId.do";
		})
		$('#pwFind').on('click', function(){
			location.href = "/PlanIt/findPw.do";
		})
		
		
		
		$('#login').on(
				'click',
				function() {

					inputId = $('#inputId').val();
					inputPw = $('#inputPw').val();

					// 		console.log(inputId); 
					// 		console.log(inputPw); 온거 확인 완료

					$.ajax({
						url : '/PlanIt/Login.do',
						method : 'post',
						data : {
							inputId : inputId,
							inputPw : inputPw
						},
						dataType : 'json',
						success : function(res) {
							if (res.flag == '성공') {
								if(window.opener) window.opener.postMessage('login-success', '*');
								
								location.href = "/PlanIt/main.do";
							} else {
								$('#loginMessage').text(
									'아이디 또는 비밀번호가 일치하지 않습니다.').show();
							}
						},
						error : function(xhr) {
							alert(xhr.status);
						}
					})
				});
	});
</script>
<meta charset="UTF-8">
<title>플래닛 회원가입</title>
</head>
<body>
	<div class="container">
		<div class="logo">
			<a href="main.do"> <img alt=""
				src="<%=request.getContextPath()%>/resource/img/logo.png"></a>
		</div>
		<div class="title">회원 로그인</div>

		<input type="text" placeholder="아이디를 입력하세요" id="inputId"> <input
			type="password" placeholder="비밀번호를 입력하세요" id="inputPw"> <span
			id="loginMessage"
			style="color: red; display: none; font-size: 0.9em;"></span>

		<button class="login-button" id="login">로그인</button>

		<div class="kakao">
			<a
				href="https://kauth.kakao.com/oauth/authorize?response_type=code
		&client_id=3d35b3f31fadc7d1487be892857c7587
		&redirect_uri=http://localhost:28080/PlanIt/kakaoCallback
		&prompt=login">
				<img alt=""
				src="<%=request.getContextPath()%>/resource/img/kakao_login_medium_wide.png">
			</a>
		</div>


		<div class="extra-links">
			<span id="idFind" onclick="">아이디 찾기</span> <span id="pwFind"
				onclick="">비밀번호 찾기</span>
		</div>

		<div class="divider"></div>

		<div class="bottom-text">회원이 아니신가요?</div>
		<a href="memberJoin.do"><button class="signup-button">회원가입</button></a>
	</div>
</body>
</html>


