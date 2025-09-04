<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
UserVo userVo = (UserVo) request.getSession().getAttribute("userVo");
int userPoint = userVo.getUserPoint();
java.text.DecimalFormat formatter = new java.text.DecimalFormat("#,###");
String formattedPoint = formatter.format(userPoint);
%>
<script>
	
$(function(){
	$.ajax({
		url : '/PlanIt/userPointList.do',
		method : 'get',
		dataType : 'json',
		success : function(data) {
			console.log(data.pvo);
			console.log(data.pvo2);
			console.log(data.chargePoint);
			console.log(data.useHistory);
			const highlightElement = document.querySelector('.하이라이트1');
			const highlightElement2 = document.querySelector('.하이라이트2');
			highlightElement.textContent = `\${data.chargePoint}`;
			highlightElement2.textContent = `\${data.useHistory}`;
				$('.add1').empty();
				$('.add2').empty();
			data.pvo.forEach(item => {
				 formattedAmount = item.pointAmount.toLocaleString();
				 list1 = `<div class="사용"><div class="상세금액"> 충전금액 \${formattedAmount}</div><br><div class="날짜">\${item.pointChgDate}</div><hr class="선1" /></div>`;
				$('.add1').append(list1);
			})
			data.pvo2.forEach(item2 => {
				 formattedAmount2 = item2.pointAmount.toLocaleString();
				 list2 = `<div class="사용"><div class="상세금액"> 사용금액 \${formattedAmount2}</div><br><div class="날짜">\${item2.pointChgDate}</div><hr class="선1" /></div>`;
				$('.add2').append(list2);
			})
		},
		error : function(xhr) {
			console.log(xhr.status);
		}
	});
});
	

	
</script>



<body style="overflow-x: hidden">

	<p id="h5">포인트 관리</p>
	<div class="flex">
		<div id="grayPointBox">
			<div id="whitePointBox"><%=formattedPoint%></div>
		</div>
		<div id="charge">충전하기</div>
	</div>
	<div class="flex-container">
		<div class="left-box">충전내역</div>

		<div class="right-box">사용내역</div>
	</div>
	<hr class="section-divider" />
	<div class="area">
		<div class="leftArea">
			<div class="flex">
				<p class="총건">총</p>
				<p class="하이라이트1"></p>
				<p class="총건">건</p>
				<br>
			</div>
			<div class="add1"></div>

		</div>
		<div class="vertical-line"></div>
		<div class="rightArea">
			<div class="flex">
				<p class="총건">총</p>
				<p class="하이라이트2"></p>
				<p class="총건">건</p>
				<br>
			</div>
			<div class="add2"></div>
		</div>
	</div>
</body>

<style>
body {
  font-family: 'Noto Sans KR', sans-serif;
  background-color: #F3F6FB;
}

#h5 {
  color: #153D8A;
  font-weight: 700;
  font-size: 24px;
  margin-bottom: 20px;
}

.flex {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

/* 포인트 박스 */
#grayPointBox {
  background-color: #E6ECF5;
  padding: 30px 6px;
  border-radius: 12px;
  width: 300px;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: flex-end;
  box-shadow: 0 4px 8px rgba(0,0,0,0.05);
}

#whitePointBox {
  background-color: white;
  padding: 10px 20px;
  border-radius: 8px;
  font-size: 20px;
  font-weight: bold;
  color: #153D8A;
  width: 100%;
  text-align: right;
  box-shadow: inset 0 1px 4px rgba(0,0,0,0.05);
}

/* 충전 버튼 */
#charge {
  background-color: #153D8A;
  color: white;
  font-weight: bold;
  border-radius: 8px;
  padding: 10px 16px;
  margin-left: 12px;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

#charge:hover {
  background-color: #122f70;
}

/* 제목 */
.flex-container {
  display: flex;
  justify-content: space-between;
  margin-top: 30px;
  margin-bottom: 10px;
}

.left-box, .right-box {
  flex: 1;
  font-weight: bold;
  font-size: 18px;
  color: #153D8A;
}

.section-divider {
  border-top: 2px solid #C9D3E5;
  margin: 10px 0 20px 0;
}

.area {
  display: flex;
  gap: 40px;
}

.leftArea, .rightArea {
  width: 50%;
}

.총건 {
  font-weight: bold;
  color: #333;
  font-size: 16px;
}

.하이라이트1, .하이라이트2 {
  color: #4A66FF;
  font-weight: bold;
  font-size: 16px;
  margin-left: 8px;
}

.사용 {
  background-color: white;
  border: 1px solid #DDE3EB;
  border-radius: 10px;
  padding: 14px 18px;
  margin-bottom: 10px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.04);
}

.상세금액 {
  font-weight: bold;
  font-size: 16px;
  color: #222;
}

.날짜 {
  font-size: 14px;
  color: #666;
  margin-top: 4px;
}

.선1 {
  border: none;
  border-top: 1px solid #E3EAF2;
  margin-top: 12px;
}

.vertical-line {
  width: 1px;
  background-color: #D0D8E5;
  height: auto;
  min-height: 400px;
}
</style>