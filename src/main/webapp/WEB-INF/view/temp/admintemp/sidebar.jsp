<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@page import="kr.or.ddit.planit.vo.CompanyVo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!--
	설명 : 로그인 후 보여지는 페이지의 사이드 바
	--개정이력--
	/	날짜		/	담당자	/	내용
	/2025-04-23	/	김석원	/	상단에 포인트 - 세션에서 로그인한 계정정보를 받아와서 출력	
    /2025-04-28	/	정성호	/	공지사항 메뉴 추가 - 공지사항보기, 작성
 -->

<%
CompanyVo company = (CompanyVo) request.getSession().getAttribute("adminVo");
%>
<%
String path = request.getContextPath();
%>
<script>
  $(document).ready(function () {
    $('.menu-link').on('click', function (e) {
      e.preventDefault();
      
      var page = $(this).data('page');
	
//       if (!page) return;
        
      
      $('#content').load(page, function (response, status, xhr) {
        if (status === "error") {
          
        }
      });
    });
  });
</script>
<aside class="sidebar">

	<div class="name">
		<img alt="" src="<%=request.getContextPath()%>/resource/img/기본프로필.png">
		<h5><%=company.getComName()%>관리자
		</h5>
	</div>
	<hr class="section-divider" />
	<div class="contents">
		<h1>contents</h1>
	</div>
	<ul>
		<li class="li1" onclick="toggleSubmenu('mainSubmenu')"><a href="<%=request.getContextPath()%>/admin/AdminMain.do"><img alt=""
				src="<%=request.getContextPath()%>/resource/img/home_ico.png">관리자
				홈</a></li>

		<li class="li2" onclick="toggleSubmenu('placeSubmenu')"><a href="javascript:void(0)"> <img
				src="<%=request.getContextPath()%>/resource/img/장소.png" alt="">장소
		</a><ul class="submenu" id="placeSubmenu">
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=placeManagement">장소 관리</a></li>
		</ul></li>

		<li class="li3" onclick="toggleSubmenu('managementSubmenu')"><a
			href="javascript:void(0)"> <img alt=""
				src="<%=request.getContextPath()%>/resource/img/계정.png">계정
		</a>
		<ul class="submenu" id="managementSubmenu">
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=memberAccount">회원 계정 관리</a></li>
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=hotelAccount">업체 계정 관리</a></li>
		</ul></li>

		<li class="li4" onclick="toggleSubmenu('hotelSubmenu')"><a
			href="javascript:void(0)"> <img alt=""
				src="<%=request.getContextPath()%>/resource/img/숙소.png">숙소
		</a>
		<ul class="submenu" id="hotelSubmenu">
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=hotelManagement">숙소 관리</a></li>
		</ul></li>

		<li class="li5" onclick="toggleSubmenu('inquirySubmenu')"><a
			href="javascript:void(0)"> <img alt=""
				src="<%=request.getContextPath()%>/resource/img/후기.png">후기
		</a>
		<ul class="submenu" id="inquirySubmenu">
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=planReviewsManagement">일정 후기</a></li>
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=hotelReviewsManagement">숙소 후기</a></li>
		</ul></li>

		<li class="li6" onclick="toggleSubmenu('couponSubmenu')"><a
			href="javascript:void(0)"> <img
				src="<%=request.getContextPath()%>/resource/img/쿠폰.png" alt="">쿠폰
		</a>
			<ul class="submenu" id="couponSubmenu">
				<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=coupon">쿠폰 관리</a></li>
			</ul></li>
		<li class="li7" onclick="toggleSubmenu('bannerSubmenu')"><a
			href="javascript:void(0)"> <img
				src="<%=request.getContextPath()%>/resource/img/배너.png" alt="">배너
		</a>
		<ul class="submenu" id="bannerSubmenu">
				<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=bannerInsert">배너
						관리 </a></li>
			</ul></li>
		<li class="li8" onclick="toggleSubmenu('salesSubmenu')"><a
			href="#"> <img
				src="<%=request.getContextPath()%>/resource/img/달러.png" alt="">매출
		</a>
			<ul class="submenu" id="salesSubmenu">
				<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=sales">매출
						현황</a></li>
				<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=adjustment">정산
						관리</a></li>
			</ul></li>
		<li class="li9" onclick="toggleSubmenu('noticeSubmenu')"><a
			href="#"> <img
				src="<%=request.getContextPath()%>/resource/img/확성기.png" alt="">공지사항
		</a>
		<ul class="submenu" id="noticeSubmenu">
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=noticeList" id="bs">공지사항보기</a></li>
			<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=noticeForm" id="cb">공지사항작성</a></li>
		</ul></li>

		<li class="li10" onclick="toggleSubmenu('qaSubmenu')"><a
			href="javascript:void(0)"><img alt=""
				src="<%=request.getContextPath()%>/resource/img/문의.png">1:1 문의</a>
			<ul class="submenu" id="qaSubmenu">
				<li><a href="#" class="menu-link"
					data-page="<%=request.getContextPath()%>/admin/adminMoveController.do?target=qa">전체
						문의 </a></li>
			</ul></li>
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

.li2 a, .li3 a, .li4 a, .li5 a, .li6 a, .li7 a, .li8 a, .li9 a, .li10 a
	{
	background-color: #EEDFCB;
	color: #4E342E;
	text-decoration: none;
	font-weight: bold;
}

.li9 a img {
	padding-right: 0;
}

.section-divider {
	border: none;
	border-top: 1px solid #333;
	margin-top: 10px;
	width: 100%;
}

.name {
	display: flex;
}

.name img {
	width: 45px;
	height: 45px;
	margin-left: 20px;
	margin-top: 10px;
}

.name h5 {
	margin-top: 20px;
	margin-left: 10px;
	color: #4E342E;
	font-weight: 900;
	font-size: 18px;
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
	background-color: #F5F0E9;
}

.submenu li a:hover {
	text-decoration: none;
}

body {
/* 	margin-left: 250px; */
}
</style>
