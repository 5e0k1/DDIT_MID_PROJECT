<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="ko">
<head>

<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script
	src="<%=request.getContextPath()%>/resource/js/jquery.serializejson.min.js"></script>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/member/findAccount/findIdRes.css" />
<meta charset="UTF-8">
<script>
<%
	UserVo vo = (UserVo)request.getAttribute("res");
	
	String res = null;
	String res2 = null;
	String email = null;
	if(vo != null){
	email = vo.getUserMail();
	res = "<p>아래의 e-mail로 임시비밀번호가 발급되었습니다.</p><br><p class='userid'>"+email+"</p><br>";
	res2 = "임시비밀번호가 발급되었습니다.";
	}
	if(vo == null){
		res = "<p>아이디 또는 이메일주소가 확인되지 않습니다.<br><br>회원가입 시 등록된 아이디와 이메일주소를<br>입력해주시기 바랍니다.</p>";
		res2 = "임시비밀번호 발급이 실패했습니다.";
	}
%>
	
	
	
</script>
<meta charset="UTF-8">
<title>비밀번호 찾기</title>
<link rel="stylesheet" href="findId.css">
</head>
<body>
	<div class="container">
		<div class="box">
			<div class="logo"><img alt="" src="<%=request.getContextPath()%>/resource/img/logo.png"></div>
			<h2>비밀번호 찾기</h2>
			<p class="info">
				<%=res2 %>
			</p>
			<div class="result-box">
				<%=res %>
			</div>
			<p class="message">즐거운 여행 되시길 바랍니다!</p>
			<form action="/PlanIt/LoginPage.do">
				<button type="submit" class="login-btn">로그인 화면</button>
			</form>
		</div>
	</div>
</body>
</html>
