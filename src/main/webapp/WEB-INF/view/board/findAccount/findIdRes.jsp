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
	int num = (Integer)request.getAttribute("num");
	
	String name = null;
	String id = null;
	String res = null;
	
	if(vo != null){
	id = vo.getUserId();
	name = vo.getUserName();
	res = "<p>"+name+"님의 아이디는</p><p class='userid'>"+id+"</p><p>입니다.</p>";
	}
	if(vo == null){
		res = "<p>이름 또는 휴대폰번호가 확인되지 않습니다.<br><br>회원가입 시 등록된 이름과 휴대폰번호를<br>입력해주시기 바랍니다.</p>";
	}
%>
	
	
	
</script>
<meta charset="UTF-8">
<title>아이디 찾기</title>
<link rel="stylesheet" href="findId.css">
</head>
<body>
	<div class="container">
		<div class="box">
			<div class="logo"><img alt="" src="<%=request.getContextPath()%>/resource/img/logo.png"></div>
			<h2>아이디 찾기</h2>
			<p class="info">
				해당 정보로 가입된 아이디가
				<span class="highlight">
				총 <%=num%>개
				</span>
				있습니다.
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
