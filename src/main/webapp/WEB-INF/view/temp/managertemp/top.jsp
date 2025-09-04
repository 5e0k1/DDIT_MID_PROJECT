<%@page import="kr.or.ddit.planit.vo.CompanyVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
CompanyVo company = (CompanyVo) request.getSession().getAttribute("company");

%>
<!--
	설명 : 로그인 후 보여지는 페이지의 탑 바
	--개정이력--
	/	날짜		/	담당자	/	내용
	/2025-04-23	/	김석원	/	상단에 포인트 - 세션에서 로그인한 계정정보를 받아와서 출력	

 -->

<header class="top-bar">
	<div class="logo">
		<a href="#" id="logo"><img
			alt="<%=request.getContextPath()%>/resource/img/logo.png"
			src="<%=request.getContextPath()%>/resource/img/logo.png"> </a>
	</div>
	<div class="menu">
		<span id="points" class="points"></span>
		<button id="logout-btn" class="logout-btn">로그아웃</button>
	</div>
</header>
<script>
var companyPoint = <%= company.getComPoint() %>;
companyPoint = companyPoint.toLocaleString();
var point = document.getElementById('points');
var pointValue = `보유 포인트 : \${companyPoint}`
point.innerHTML = pointValue;
</script>
<style>
.logout-btn {
  margin-right: 80px;
  background-color: #a4704e;
  color: white;
  border: none;
  padding: 8px 16px;
  font-size: 16px;
  border-radius: 6px;
  cursor: pointer;
}

.logout-btn:hover {
  background-color: #8c5c3e;
}

.points {
  margin-top: 10px;
  font-size: 20px;
  font-weight: 700;
  color: #4b3621;
}
.top-bar {
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	z-index: 1000;
	display: flex;
	justify-content: space-between;
	align-items: center;
	background-color: #F6EBDD;
	padding: 20px 50px;
	/
}

.logo {
	margin-left: 40px;
}

.logo img {
	width: 80px;
	height: auto;
}

.logo a:visited, .logo a:hover, .logo a:active {
	color: white;
	transform: scale(1.2);
}

.menu a:visited, .menu a:hover, .menu a:active {
	transform: scale(1.2);
}

.menu {
	display: flex;
	gap: 80px;
	margin-right: 50px;
}

.menu a {
	text-decoration: none;
	color: black;
	font-size: 20px;
}

body {
	padding-top: 120px;
}
</style>
<script>
	var logo = document.getElementById('logo');
	logo.addEventListener('click',function(){
		location.href = '<%= request.getContextPath()%>/manager/managerMain.do';
	})
	
	var logoutBtn = document.getElementById('logout-btn');
	logoutBtn.addEventListener('click',function(){
		location.href = '<%= request.getContextPath()%>/managerLogout.do';
	})
</script>
