<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%
UserVo user = (UserVo) request.getSession().getAttribute("userVo");

String fileSaveName = (String) request.getSession().getAttribute("fileSaveName");

String imgPath = "/upload/" + fileSaveName;

if (fileSaveName == null || fileSaveName == "") {
	imgPath = request.getContextPath() + "/resource/img/기본프로필.png";
}
String userName = user.getUserName();
%>
<script>
$(function() {
	$('.menu-item').on('click', function() {
		let submenuId = $(this).data('submenu-id');

		$('.menu-item > a').not($(this).children('a')).removeClass('active');

		$('#' + submenuId).toggleClass('open');
		$(this).children('a').toggleClass('active');
		$('.submenu').not('#' + submenuId).removeClass('open');
	})

	$('.menu-link').on('click', function (e) {
		e.preventDefault();
		let page = $(this).data('page');

		$('#content').load(page, function (response, status, xhr) {
			if (status === "error") console.log("Error");
		});
	});
})
</script>

<nav class="sidebar">
	<div class="profile">
		<a href="/PlanIt/mypage.do" class="profile-link">
			<div class="circle"><img src="<%=imgPath%>" alt="프로필 이미지" /></div>
			<h5><%=userName%>님</h5>
		</a>
	</div>

	<hr class="section-divider" />
	<section class="menu-section">
		<h4>contents</h4>

		<ul class="menu-list">

			<li class="menu-item" data-submenu-id="scheduleSubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/일정.png" alt="">나의 일정</a>
				<ul class="submenu" id="scheduleSubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=schedule">전체 일정</a></li>
				</ul>
			 </li>
	 
			 <li class="menu-item" data-submenu-id="reviewSubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/리뷰.png" alt="">나의 후기</a>
				<ul class="submenu" id="reviewSubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=writeReview">후기 작성</a></li>
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=reviewDetails">후기 내역</a></li>
				</ul>
			 </li>
	 
			 <li class="menu-item" data-submenu-id="hotelSubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/호텔.png" alt="">숙소 예약 조회/결제</a>
				<ul class="submenu" id="hotelSubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=hotel">조회/결제</a></li>
				</ul>
			 </li>
	 
			 <li class="menu-item" data-submenu-id="pointSubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/달러.png" alt="">포인트 관리</a>
				<ul class="submenu" id="pointSubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=point">조회/충전</a></li>
				</ul>
			 </li>
	 
			 <li class="menu-item" data-submenu-id="couponSubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/쿠폰.png" alt="">쿠폰</a>
				<ul class="submenu" id="couponSubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=coupon">쿠폰 관리</a></li>
				</ul>
			 </li>
	 
			 <li class="menu-item" data-submenu-id="inquirySubmenu">
				<a href="#"><img src="<%=request.getContextPath()%>/resource/img/문의.png" alt="">1:1 고객 문의</a>
				<ul class="submenu" id="inquirySubmenu">
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=inquiry">문의 하기</a></li>
				  <li><a href="#" class="menu-link" data-page="<%=request.getContextPath()%>/moveController.do?target=inquiryDetails">문의 내역</a></li>
				</ul>
			 </li>

		</ul>
	</section>
</nav>

<!-- 스타일 -->
<style>
.sidebar {
  position: fixed;
  left: 0;
  width: 250px;
  height: 100%;
  box-shadow: 1px 5px 4px rgba(0, 0, 0, 0.1);
  overflow-y: auto;
  background-color: #f5f6fa;
  color: #2c2c2c;
  border-right: 1px solid #ddd;
  z-index: 1000;
}

.profile {
  padding: 20px;
}

.profile-link {
  display: flex;
  align-items: center;
}

.circle {
  width: 45px;
  height: 45px;
  border-radius: 50%;
  overflow: hidden;
  background-color: #ccc;
  flex-shrink: 0;
}

.circle img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.profile h5 {
  margin-left: 15px;
  margin-top : 10px;
  color: #000;
  font-weight: bold;
}

.profile-link:hover {
	text-decoration: none;
}

.section-divider {
  border-top: 2px solid #ccc;
  margin: 0 20px;
}

.menu-section h4 {
  margin: 15px 20px;
  font-weight: 700;
}

.menu-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.menu-item {
  margin-bottom: 4px;
  border-radius: 6px;
  transition: background-color 0.2s;
  border-bottom: 1px solid #e0e0e0;
}

.menu-item > a {
  display: flex;
  align-items: center;
  padding: 12px 20px;
  border-radius: 6px;
  text-decoration: none;
  font-weight: bold;
  color: #2c2c2c;
}

.menu-item > a img {
  width: 20px;
  height: 20px;
  margin-right: 12px;
  object-fit: contain;
  filter: grayscale(100%) brightness(0.3);
  opacity: 0.6;
  transition: filter 0.3s, opacity 0.3s;
}

.menu-item > a:hover {
  transition: 0.2s;
  background-color: #e3e7f7;
  color: #1e50ff;
  box-shadow: 2px 2px 5px rgba(0, 80, 255, 0.15); /* 강조 */
  transform: translateX(2px); /* 이동 애니메이션 */
}

.menu-item > a.active {
  background-color: #dbe6ff;
  color: #1e50ff;
  font-weight: 800;
  box-shadow: inset 4px 0 0 #1e50ff;
}

.menu-item > a:focus {
  outline: none; /* 또는 제거 */
}

.menu-item > a:hover img,
.menu-item > a.active img {
  filter: none;
  opacity: 1;
}

/* 서브메뉴 스타일 */
.submenu {
  max-height: 0;
  overflow: hidden;
  opacity: 0;
  transform: scaleY(0);
  transform-origin: top;
  transition: all 0.3s ease;
  padding-left: 20px;
}

.submenu.open {
  max-height: 500px;
  opacity: 1;
  transform: scaleY(1);
}

.submenu li {
  padding: 8px 10px;
  list-style: none;
}

.submenu a {
  font-size: 14px;
  font-weight: 600;
  text-decoration: none;
  color: #555;
}

.submenu a:hover {
	color: #0d2b94;
}
</style>
