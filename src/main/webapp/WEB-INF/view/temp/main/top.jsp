<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>


<%
	UserVo vo = (UserVo)session.getAttribute("userVo");
%>
<script>
$(function() {
	$('.regionselect').one('mouseover', function(){
		regionListPrint();
	});
})

$(document).on('mouseleave', '.regionsubmenu', function () {
  $('.place-submenu').hide();
});

$(document).on('mouseenter', '.doregion', function() {
	let regionNo = $(this).data('pno');
	let target = $(this);
	$('.place-submenu').empty().hide();

	subRegionListPrint(regionNo, target); // 여기에 출력 함수 전달
});

$(document).on('click', '.place-submenu', function(e) {
  e.stopPropagation();
});

$(document).on('click', '.region', function() {
	let regionNo = $(this).data('regionno');

	window.location.href = "<%=request.getContextPath()%>/planner.do?name="+regionNo;
});

$(document).on('click', '.doregion', function() {
	let regionNo = $(this).data('pno');

	window.location.href = "<%=request.getContextPath()%>/planner.do?name="+regionNo;
});

$(document).on('mouseleave', '.top-bar', function () {
  $('.place-submenu').hide();
});

$(document).on('click', '.logout', function(e) {
    e.preventDefault(); // a태그 기본 동작 막기

    $.ajax({
        url: '/PlanIt/logout.do',
        method: 'post',
        success: function() {
            alert('로그아웃되었습니다.');
            window.location.href = '/PlanIt/main.do';
        },
        error: function(xhr) {
            console.log('로그아웃 실패:', xhr.status);
        }
    });
});

const regionListPrint = () => {
	$.ajax({
		url : '/PlanIt/regionList.do',
		method : 'get',
		dataType : 'json',
		success : function(res) {
         let code = "";
         $.each(res, function(index, value) {
            if(value.regionNo <= 8) {
               code += `<li class="region" data-regionno="\${value.regionNo}"> \${value.regionName} </li>`				
            } else {
               code += `<li class="doregion" data-pno="\${value.regionNo}"> \${value.regionName} </li>`
            }
         });
         
         $('.regionsubmenu').html(code);
	   },
   	error : function(xhr) {
         console.log(xhr.status);
      }
  });
}

const subRegionListPrint = (pno, target) => {
	$.ajax({
      url : '/PlanIt/subRegionList.do',
      method : 'get',
      dataType : 'json',
      data : {regionPno : pno},
      success : function(res) {
			$('.place-submenu').remove();

			code = `<ul class="place-submenu">`;
			$.each(res, function(index, value) {
				code += `<li class="region" data-regionno="\${value.regionNo}">\${value.regionName}</li>`
			});
			code += `</ul>`;

			$(".place-submenu").remove();
			$(target).append(code);
      },
      error : function(xhr) {
      	console.log(xhr.status);
      }
	});
}
</script>
	
<style>
.top-bar {
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	z-index: 1000;
	display: flex;
	justify-content: space-between;
	align-items: center;
	background-color: #f5f6fa;
	padding: 10px 50px;
	box-shadow: 0 1px 4px rgba(0, 0, 0, 0.1);
	border-bottom: 1px solid #ddd;
}

.logo img {
	width: 110px;
	height: 110px;
	display: inline-block;
}

.menu {
	display: flex;
	gap: 80px;
	margin-right: 240px;
}

/* 드롭다운 동작: hover 시 보여주기 */
.regionmenu:hover .regionsubmenu {
	display: block;
}

.regionsubmenu {
	display: none;
	position: absolute;
	background-color: white;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
	width: 80px;
	border-radius: 6px;
	z-index: 2000;
	list-style: none;
	padding: 0;
}

.regionsubmenu li {
	padding: 10px 16px;
	font-size: 14px;
	transition: background-color 0.2s;
	text-align: center;
	border-bottom: 1px solid #eee;
	position: relative;
	width: 100%;
}

.regionsubmenu li:last-child {
	border-bottom: none;
}

.regionsubmenu li:hover {
	background-color: #e8f0fe;
	color: #1d4ed8;
	cursor: pointer;
	border-radius: 6px;
}

.place-submenu {
  display: none;
  position: absolute;
  left: 100%;
  top: 0;
  z-index: 9999;
  background-color: white;
  border: 1px solid #ccc;
  border-radius: 6px;
  box-shadow: 0px 2px 10px rgba(0, 0, 0, 0.1);
  min-width: 250px;
  max-width: 300px;
  display: grid;
  grid-template-columns: repeat(3, minmax(80px, 1fr)); /* 3열 구성 */
  gap: 5px 10px;
  font-size: 14px;

  pointer-events: auto;

	list-style: none;
	padding: 0;
}

.place-submenu::after {
  content: '';
  display: block;
  width: 100%;
  height: 100%;
  position: absolute;
  top: 0; left: 0;
  z-index: -1;
  pointer-events: none; /* 배경 클릭 무시 */
}

.place-submenu li {
  list-style: none;
  padding: 6px 8px;
  border-radius: 4px;
  /* cursor: pointer; */
  text-align: center;
}

.place-submenu li:last-child {
	border-bottom: none;
}

.place-submenu li:hover {
  background-color: #f3f4f6;
  font-weight: 600;
}

.regionsubmenu li:hover .place-submenu {
  display: grid;
}

.menu a, .regionselect, .region, .doregion {
	text-decoration: none;
	color: #2c2c2c;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.2s;
}

.menu a {
	font-size : 18px;
}

.menu a, .regionselect {
	padding: 6px 12px;
	border-radius: 4px;
}

.regionselect {
	display: inline-block;
	vertical-align: middle;
}

.top-bar .menu a:hover,
.top-bar .logo a:hover {
	transform: none;
}

.menu a:hover, .regionselect:hover {
	color: #1e50ff;
}

</style>

<div class="top-bar">
	<div class="logo">
		<a href="/PlanIt/main.do">
			<img alt="PlanIt 로고" src="<%=request.getContextPath()%>/resource/img/logo.png">
		</a>
	</div>
	<div class="menu">
		<div class="regionmenu">
			<a class="regionselect">지역선택</a>
			<ul class="regionsubmenu"></ul>
		</div>
		<a href="/PlanIt/main/review.do">후기</a>
		<%
			if (vo != null) {
		%>
			<a href="<%=request.getContextPath()%>/mypage.do">마이페이지</a>
			<a class="logout" href="javascript:void(0)">로그아웃</a>
		<%
			} else {
		%>
			<a href="<%=request.getContextPath()%>/LoginPage.do">로그인</a>
		<%
			}
		%>		
	</div>
</div>
