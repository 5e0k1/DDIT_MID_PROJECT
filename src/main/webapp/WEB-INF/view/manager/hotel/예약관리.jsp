<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>예약 관리</title>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<style>
.타이틀{
	padding: 40px 100px 0 400px;
	font-size: 20px;
	color: black;
	font-weight: bold;
}
.나의예약관리{
	margin-bottom: 30px;
	font-size: 20px;
	color: black;
	font-weight: bold;
}
.main-content {
	padding: 30px 270px;
	border-radius: 10px;
}
.예약관리{
	width: 900px;
	background: white;
	padding: 40px 40px;
	border-radius: 15px; 
	margin-top: 50px;
}
body {
	background-color: #fcf9f4;
}
.reservation-manage-content {
  padding: 20px;
  font-family: 'Segoe UI', sans-serif;
}

.filter-bar {
  margin-bottom: 16px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.filter-bar label {
  font-weight: bold;
  font-size: 14px;
  color: #333;
}

.filter-bar select {
  padding: 5px 10px;
  font-size: 14px;
  border: 1px solid #ccc;
  border-radius: 4px;
  appearance: none;
  background-color: #fff;
  background-image: url("data:image/svg+xml;utf8,<svg fill='gray' height='18' viewBox='0 0 24 24' width='18' xmlns='http://www.w3.org/2000/svg'><path d='M7 10l5 5 5-5z'/></svg>");
  background-repeat: no-repeat;
  background-position: right 8px center;
  background-size: 14px;
  cursor: pointer;
}

.filter-bar select:focus {
  outline: none;
  border-color: #a98c6d;
  box-shadow: 0 0 2px rgba(169, 140, 109, 0.4);
}

.reservation-manage-content h2 {
  margin-top: 10px;
  font-size: 18px;
  color: #444;
  margin-bottom: 10px;
}

.reservation-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 14px;
  color: black;
}

thead{
	background-color: #f2eeeb;
}

tbody {
	background-color: #FCFAF8;
}

.reservation-table th,
.reservation-table td {
  border: 1px solid #ccc;
  padding: 8px;
  text-align: center;
}

.reservation-table th {
  background-color: #f2eeeb;
  font-weight: 600;
}

.reservation-table tr:nth-child(even) {
/*   background-color: #fcfcfc; */
}
</style>
</head>
<body style="overflow-x: hidden">
	

	<main class="main-content">
	<div class="타이틀">예약관리</div>
	<div class="예약관리">
		<div class="나의예약관리">예약리스트</div>
		<div class="reservation-manage-content">
		  <div class="filter-bar">
		    <label for="year">연도</label>
		    <select id="year">
		      <option value="2023">2023년</option>
		      <option value="2024">2024년</option>
		      <option value="2025" selected>2025년</option>
		    </select>

		    <label for="month">월</label>
		    <select id="month">
		      <option value="1">1월</option>
		      <option value="2">2월</option>
		      <option value="3">3월</option>
		      <option value="4">4월</option>
		      <option value="5" selected>5월</option>
		      <option value="6">6월</option>
		      <option value="7">7월</option>
		      <option value="8">8월</option>
		      <option value="9">9월</option>
		      <option value="10">10월</option>
		      <option value="11">11월</option>
		      <option value="12">12월</option>
		    </select>
		  </div>

		  <h2>2025년 5월 예약 목록</h2>
		  <table class="reservation-table">
		    <thead>
		      <tr>
		        <th>예약번호</th>
		        <th>숙소</th>
		        <th>호실</th>
		        <th>예약일</th>
		        <th>고객 아이디</th>
		      </tr>
		    </thead>
		    <tbody>
		      <tr>
		        <td>R1001</td>
		        <td>호텔인터시티</td>
		        <td>301호 스탠다드</td>
		        <td>2025-05-02</td>
		        <td>guestA1</td>
		      </tr>
		      <tr>
		        <td>R1002</td>
		        <td>계룡스파텔</td>
		        <td>402호 디럭스</td>
		        <td>2025-05-03</td>
		        <td>userB2</td>
		      </tr>
		      <tr>
		        <td>R1003</td>
		        <td>호텔ICC</td>
		        <td>503호 슈페리어</td>
		        <td>2025-05-06</td>
		        <td>alphaC3</td>
		      </tr>
		      <tr>
		        <td>R1004</td>
		        <td>스탕달호텔</td>
		        <td>펜트하우스 VIP</td>
		        <td>2025-05-08</td>
		        <td>vipD4</td>
		      </tr>
		    </tbody>
		  </table>
		</div>
		</div>
	</main>
</body>
</html>
