<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@page import="kr.or.ddit.planit.vo.CompanyVo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!--
	설명 : 로그인 후 보여지는 페이지의 사이드 바
	--개정이력--
	/	날짜		/	담당자	/	내용
	/2025-04-23	/	김석원	/	상단에 포인트 - 세션에서 로그인한 계정정보를 받아와서 출력	

 -->

<%
	CompanyVo company = (CompanyVo) request.getSession().getAttribute("company");
	
%>
<% String path = request.getContextPath(); %>
<aside class="sidebar">
	<a href="<%=path %>/manager/mainContent.do?target=프로필" class="profileMain">
	<div class="name">
		<img alt="" src="<%=request.getContextPath()%>/resource/img/Profile Photo.png">
		<h5><%= company.getComName() %>관리자</h5>
	</div>
	</a>
	<hr class="section-divider" />
	<div class="contents">
		<h1>contents</h1>
	</div>
	<ul>
		<li class="li1">
			<a href="<%=path %>/manager/mainContent.do?target=관리자홈"><img alt="" src="<%=request.getContextPath()%>/resource/img/home_ico.png">관리자 홈</a>
		</li>

		<li class="li2" onclick="toggleSubmenu('accommodationSubmenu')">
			<a href="javascript:void(0)">
				<img src="<%=request.getContextPath()%>/resource/img/숙소.png" alt="">숙소
			</a>
		</li>
		<ul class="submenu" id="accommodationSubmenu">
			<li><a href="<%=path %>/manager/mainContent.do?target=숙소관리">숙소 관리</a></li>
			<li><a href="<%=path %>/manager/mainContent.do?target=숙소등록">숙소 등록</a></li>
			<li><a href="<%=path %>/manager/mainContent.do?target=객실관리">객실 관리</a></li>
			<li><a href="<%=path %>/manager/mainContent.do?target=객실등록">객실 등록</a></li>
			<li><a href="<%=path %>/manager/mainContent.do?target=예약관리"">예약 관리</a></li>
		</ul>

		<li class="li3">
			<a href="<%=path %>/manager/mainContent.do?target=정산">
				<img alt="" src="<%=request.getContextPath()%>/resource/img/달러.png">정산
			</a>
		</li>

		<li class="li4">
			<a href="<%=path %>/manager/mainContent.do?target=공지사항">
				<img alt="" src="<%=request.getContextPath()%>/resource/img/확성기.png">공지사항
			</a>
		</li>

		<li class="li5" onclick="toggleSubmenu('inquirySubmenu')">
			<a href="javascript:void(0)">
				<img alt="" src="<%=request.getContextPath()%>/resource/img/문의.png">1:1문의
			</a>
		</li>
		<ul class="submenu" id="inquirySubmenu">
			<li><a href="<%=path %>/manager/mainContent.do?target=문의내역">문의 내역</a></li>
			<li><a href="<%=path %>/manager/mainContent.do?target=문의하기">문의 하기</a></li>
		</ul>
		<!-- 
		<li class="li6" onclick="toggleSubmenu('couponSubmenu')">
			<a href="javascript:void(0)" >
				<img src="<%=request.getContextPath()%>/resource/img/쿠폰.png" alt="">쿠폰
			</a>
		</li>
		<ul class="submenu" id="couponSubmenu">
			<li><a href="<%=path %>/manager/mainContent.do?target=쿠폰관리">쿠폰 관리</a></li>
		</ul>
		 -->
	</ul>
</aside>

<!-- 스크립트 -->
<script>
	function toggleSubmenu(id) {
		const submenu = document.getElementById(id);

		// 닫기 전에 모두 닫기
		document.querySelectorAll('.submenu').forEach(el => {
			if (el.id !== id) {
				el.classList.remove('open');
			}
		});

		submenu.classList.toggle('open');
	}
</script>

<!-- 스타일 -->
<style>

.profileMain {
	text-decoration: none;
}
/* 기본 스타일 */
ul {
	padding: 0;
	margin: 0;
	list-style: none;
}

ul li {
	margin: 0;
	padding: 0;
}

ul li a {
	display: block;
	padding: 12px 16px;
	text-decoration: none;
	font-weight: bold;
}

ul li a img {
	padding: 0 10px 0 20px;
}

.li1 a {
	background-color: #D6BAA3;
	color: #4E342E;
	font-weight: bold;
	text-decoration: none;
}

.li2 a,
.li3 a,
.li4 a,
.li5 a,
.li6 a {
	background-color: #EEDFCB;
	color: #4E342E;
	text-decoration: none;
}

.li4 a img {
	padding-right: 0;
}

.section-divider {
	border: none;
	border-top: 1px solid #333;
	margin-top: 18px;
	width: 100%;
}

.name {
	display: flex;
}

.name img {
	margin-top: 16px;
	margin-left: 20px;
	width: 40px;
	height: 40px;
}

.name h5 {
	margin-top: 25px;
	margin-left: 20px;
	color: #4E342E;
	font-weight: 900;
	width: 200px;
	font-size: 20px;
	text-decoration: none;
}

.sidebar {
	margin-top: 30px;
	position: fixed;
	top: 80px;
	left: 0;
	width: 220px;
	height: 100%;
	background-color: #FBF9F6;
	padding: 30px 0;
	box-shadow: 2px 0 5px rgba(0, 0, 0, 0.05);
	overflow-y: auto;
}

.contents h1 {
	margin-top: 20px;
	margin-bottom: 15px;
	margin-left: 20px;
	color: #4E342E;
	font-size: 1.8rem;
	font-weight: 900;
}

.sidebar ul li a img {
	margin-right: 10px;
}

.sidebar ul li a:hover {
	transform: scale(1.1);
	transition: transform 0.2s;
}

/* submenu 애니메이션 */
.submenu {
	max-height: 0;
	overflow: hidden;
	transition: max-height 0.4s ease;
	background-color: #f5f0e9;
	margin: 0;
	padding: 0;
}

.submenu.open {
	max-height: 500px; /* 충분히 크게 설정 */
}

.submenu li {
	padding: 0px 20px;
}

.submenu li a {
	color: #4E342E;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
}

.submenu li a:hover {
	text-decoration: none;
}

body {
	margin-left: 250px;
}
.profileMain:link{
	text-decoration: none;
}
.profileMain:hover{
	text-decoration: none;
}

</style>
