<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script
	src="<%=request.getContextPath()%>/resource/js/jquery.serializejson.min.js"></script>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/manager/loginCss.css" />
<script>
	$(function() {

		$('#login').on(
				'click',
				function() {

					inputId = $('#inputId').val();
					inputPw = $('#inputPw').val();

					// 		console.log(inputId); 
					// 		console.log(inputPw); 온거 확인 완료

					$.ajax({
						url : '/PlanIt/managerLogin.do',
						method : 'post',
						data : {
							inputId : inputId,
							inputPw : inputPw
						},
						dataType : 'json',
						success : function(res) {
							if (res.flag == '성공') {
								location.href = "/PlanIt/manager/managerMain.do";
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
		$('.signup-btn').on('click',function(){
			location.href ="/PlanIt/managerJoin.do";
		})
			
	});
</script>

<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div class="left">
		<img alt="" src="<%=request.getContextPath()%>/resource/img/배경1.png">
		<h1>Plan with you</h1>
	</div>
	<div class="right">
		<div class="logo">
			<img src="<%=request.getContextPath()%>/resource/img/logo.png"
				alt="PlanIt 로고" />
		</div>
		<div class="form-group">
			<input type="text" placeholder="아이디를 입력하세요." id="inputId" />
		</div>
		<div class="form-group">
			<input type="password" placeholder="비밀번호를 입력하세요." id="inputPw" /><span
				id="loginMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <small id ="findIdPw">아이디,비밀번호를 잊으셨나요?</small>
		</div>
		<button class="login-btn" id="login">로그인</button>

		<div class="separator"></div>
		<div class="signup-text">관리자가 아니신가요?</div>
		<button class="signup-btn">회원가입</button>
	</div>
</body>
</html>