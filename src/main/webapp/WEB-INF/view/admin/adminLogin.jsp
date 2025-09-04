<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script
	src="<%=request.getContextPath()%>/resource/js/jquery.serializejson.min.js"></script>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/admin/loginCss.css" />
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
						url : '/PlanIt/AdminLogin.do',
						method : 'post',
						data : {
							inputId : inputId,
							inputPw : inputPw
						},
						dataType : 'json',
						success : function(res) {
							if (res.flag == '성공') {
								location.href = "/PlanIt/admin/AdminMain.do";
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
<title>Insert title here</title>
</head>
<body>
	<div class="right">
		<div class="logo">
			<img src="<%=request.getContextPath()%>/resource/img/logo.png"
				alt="PlanIt 로고" />
		</div>
		<div class = "info">플래닛 관리자 페이지</div> <br> <br>
		<div class="form-group">
			<input type="text" placeholder="아이디를 입력하세요." id="inputId" />
		</div> <br>
		<div class="form-group">
			<input type="password" placeholder="비밀번호를 입력하세요." id="inputPw" /><span
				id="loginMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <br> 
		</div>
		<button class="login-btn" id="login">로그인</button> <br>

		<div class="separator"></div>
		<p>PlaNit 관리자 외에 접근이 불가합니다.</p>
		
	</div>
</body>
</html>