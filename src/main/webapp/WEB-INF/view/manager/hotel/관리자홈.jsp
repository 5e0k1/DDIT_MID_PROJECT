<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>관리자 홈</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
	<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp" />
  <jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp" />
  <jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp" />
  <style>
  .bold {
  	font-weight: bold;
  	color: black;
  	font-size: 17px;
  	margin-bottom: 20px;
  }
  
    body {
      font-family: 'Pretendard', sans-serif;
      background-color: #fcf9f4;
      padding-left: 224px;
      padding-top: 120px;
      width:100vw;
      height:100vh;
      overflow-x: hidden;
      margin-left: 0
    }

    .dashboard-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 20px;
      padding: 40px 60px;
    }

    .card {
      background-color: #fff;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
      height: 100%;
      overflow-y: auto;
      
    }

    .card h2 {
      font-size: 20px;
      margin-bottom: 14px;
      color: #333;
    }

    table {
      width: 100%;
      border-collapse: collapse;
    }

    th, td {
      padding: 10px;
      border: 1px solid #ddd;
      font-size: 13px;
    }

    th {
      background-color: #F5F2EF;
      font-weight: bold;
      color: #333;
    }

    tbody {
      background-color: #FCFAF8;
    }

    .chart-content {
      width: 100%;
      height: 220px;
    }
  </style>
</head>

<body>
  

  <main class="dashboard-grid">
    <!-- 월간 매출 차트 -->
    <div class="card">
      <div class="bold">월간 매출 차트</div>
      <canvas id="monthlySalesChart" width="650" height="220"></canvas>
    </div>

    <!-- 월간 매출 테이블 -->
    <div class="card">
      <div class="bold">월간 매출 테이블</div>
      <table>
        <thead>
          <tr>
            <th>월</th>
            <th>매출</th>
          </tr>
        </thead>
        <tbody>
          <tr><td>3월</td><td>2,310,000원</td></tr>
          <tr><td>4월</td><td>3,450,000원</td></tr>
          <tr><td>5월</td><td>910,000원</td></tr>
        </tbody>
      </table>
    </div>

    <!-- 최근 예약 내역 -->
    
      <div class="card">
      <div class="bold">최근 예약 내역</div> 
      <table>
        <thead>
          <tr>
            <th>번호</th>
            <th>숙소</th>
            <th>호실</th>
            <th>예약일</th>
            <th>고객 아이디</th>
          </tr>
        </thead>
        <tbody>
          <tr><td>1</td><td>호텔인터시티</td><td>301호 스탠다드</td><td>2025-05-02</td><td>guestA1</td></tr>
          <tr><td>2</td><td>계룡스파텔</td><td>402호 디럭스</td><td>2025-05-03</td><td>userB2</td></tr>
          <tr><td>3</td><td>호텔ICC</td><td>503호 슈페리어</td><td>2025-05-06</td><td>alphaC3</td></tr>
          <tr><td>4</td><td>스탕달호텔</td><td>펜트하우스 VIP</td><td>2025-05-08</td><td>vipD4</td></tr>
        </tbody>
      </table>
    </div>

    <!-- 공지사항 -->
    <div class="card">
      <div class="bold">최신 공지사항</div>
      <table>
        <thead>
          <tr><th>제목</th></tr>
        </thead>
        <tbody id="notice-tbody">
          <!-- c태그로 request attribute에 있는 공지사항 출력 -->
          <c:forEach var="notice" items="${noticeList}">
            <tr><td>${notice.noticeTitle}</td></tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </main>

  <script>
    // 매출 차트
    const ctx = document.getElementById('monthlySalesChart').getContext('2d');
    const monthlySalesChart = new Chart(ctx, {
      type: 'bar',
      data: {
        labels: ['1월', '2월', '3월', '4월', '5월'],
        datasets: [{
          label: '월간 매출 (단위: 만원)',
          data: [120, 150, 231, 345, 91],
          backgroundColor: '#7DAFFF',
          borderColor: '#4F88D9',
          borderWidth: 1,
          borderRadius: 4,
          barPercentage: 0.5,
          categoryPercentage: 0.6
        }]
      },
      options: {
        responsive: false,
        plugins: {
          legend: { position: 'top' },
          title: {
            display: true,
            text: '2025년 상반기 매출 통계',
            font: { size: 14 }
          }
        },
        scales: {
          y: {
            beginAtZero: true,
            ticks: {
              callback: function(value) {
                return value + 'M';
              }
            }
          }
        }
      }
    });


  </script>
</body>
</html>