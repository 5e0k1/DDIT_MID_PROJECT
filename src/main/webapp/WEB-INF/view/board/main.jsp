<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<script src="/PlanIt/resource/js/jquery-3.7.1.js"></script>
<script src="/PlanIt/js/planner/userscript.js"></script>
<script
	src="//cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick.min.js"></script>

<link rel="stylesheet"
	href="//cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick.css" />
<link rel="stylesheet"
	href="//cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick-theme.css" />
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100..900;1,100..900&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="/PlanIt/resource/css/member/mainCss.css" />
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>Planit</title>
<jsp:include page="/WEB-INF/view/temp/main/prescript.jsp"></jsp:include>

<script>
$(function(){
	loadBanners();
});
	function loadBanners() {
	$.ajax({
		url : '/PlanIt/bannerShowList.do',
		method : 'get',
		dataType : 'json',
		cache: false,
		success : function(data) {
			console.log(data);
			
			data.forEach(item => {
				const imgPath = "/upload/" + item.bannerUrl + "?t=" + new Date().getTime(); 
				if(item.bannerType == 1){
					$('#fBanner').append(`
						<div>
							<a href=""><img alt="" src="\${imgPath}"></a>
						</div>`);
				}
				if(item.bannerType == 2){
					$('#sBanner').append(`
						<div class="touristPost1">
							<img alt="" src="\${imgPath}">
						</div>`);
				}
			});

			$('#fBanner').slick({
				slidesToShow : 1,
				slidesToScroll : 1,
				autoplay : true,
				autoplaySpeed : 3000
			});

			$('#sBanner').slick({
				dots : true,
				infinite : true,
				speed : 300,
				slidesToShow : 1,
				adaptiveHeight : true
			});
		},
		error : function(xhr){
			console.log("배너 로딩 오류: " + xhr.status);
		}
	});
	}
</script>
</head>

<body style="overflow-x: hidden">

	<jsp:include page="/WEB-INF/view/temp/main/top.jsp"></jsp:include>
	<div class="bannerContainer">
		<div class="content-wrapper">
			<div class="recBox">
				<div id="fBanner" class="autoplay">
					<!-- 슬릭 배너 1번 -->
				</div>
			</div>
		</div>
	</div>
	<div id="sBanner" class="one-time">
		<!-- 슬릭 배너 2번 -->
	</div>

	<div class="secondContainer">
		<h3 class="글씨조절">나의 여행을 시작해보세요!</h3>
		<br>
		<div class="imgBox">

			<!-- 지역 선택 카드들 -->
			<!-- 생략: 기존 코드 동일 -->
			<!-- 복붙하신 코드에 그대로 유지하면 됩니다 -->

			<div class="floot1">
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=1">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/서울.jpg">
						</div>
						<h3>SEOUL</h3>
						<p>대한민국 서울</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=5">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/대구.jpg">
						</div>
						<h3>DAEGU</h3>
						<p>대한민국 대구</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=6">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/부산.jpeg">
						</div>
						<h3>BUSAN</h3>
						<p>대한민국 부산</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=2">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/인천.PNG">
						</div>
						<h3>INCHEON</h3>
						<p>대한민국 인천</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=4">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/광주.jpg">
						</div>
						<h3>GWANGJU</h3>
						<p>대한민국 광주</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=3">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/대전.jpg">
						</div>
						<h3>DAEJEON</h3>
						<p>대한민국 대전</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=8">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/세종.jpg">
						</div>
						<h3>SEJONG</h3>
						<p>대한민국 세종</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=17">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/경기도.jpg">
						</div>
						<h3>GYENGGI</h3>
						<p>대한민국 경기</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=89">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/충청북도.PNG">
						</div>
						<h3>
							CHUNGCHEONG <br>BUK-DO
						</h3>
						<p>대한민국 충청북도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=80">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/충청남도.jpg">
						</div>
						<h3>
							CHUNGCHEONG <br>NAM-DO
						</h3>
						<p>대한민국 충청남도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=70">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/전라북도.jpg">
						</div>
						<h3>JEOLLABUK-DO</h3>
						<p>대한민국 전라북도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=64">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/전라남도.jpg">
						</div>
						<h3>JEOLLANAM-DO</h3>
						<p>대한민국 전라남도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=54">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/경상북도.jpg">
						</div>
						<h3>
							GYEONGSANG <br>BUK-DO
						</h3>
						<p>대한민국 경상북도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=46">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/경상남도.png">
						</div>
						<h3>
							GYEONGSANG <br>BUK-DO
						</h3>
						<p>대한민국 경상남도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=9">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/강원도.PNG">
						</div>
						<h3>GANGWON-DO</h3>
						<p>대한민국 강원도</p>
					</a>
				</div>
				<div class="f-group">
					<a href="<%=request.getContextPath()%>/planner.do?name=7">
						<div class="img-wrapper">
							<img alt=""
								src="<%=request.getContextPath()%>/resource/img/울산.jpg">
						</div>
						<h3>ULSAN</h3>
						<p>대한민국 울산</p>
					</a>
				</div>
			</div>
		</div>
	</div>

	<jsp:include page="/WEB-INF/view/temp/main/footer.jsp"></jsp:include>
</body>
</html>
