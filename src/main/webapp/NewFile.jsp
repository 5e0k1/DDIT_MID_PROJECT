<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
   content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>Insert title here</title>
<script src="http://code.jquery.com/jquery-latest.min.js"></script>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script src="<%=request.getContextPath()%>/js/userscript.js"></script>
<jsp:include page="/WEB-INF/view/temp/admintemp/top.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/admintemp/sidebar.jsp"></jsp:include>
<style>
thead {
   background-color: #F5F2EF;
}

tbody {
   background-color: #FCFAF8;
}

/* 공통 레이아웃에서 왼쪽과 위쪽 마진 추가 */
#content {
   margin-top: 150px; /* 위쪽 마진 */
   margin-left: 20px; /* 왼쪽 마진 */
}

body { */
   font-family: 'Pretendard', sans-serif; */
   margin: 0; */
   padding: 30px; */
   margin-top: 50px; */
   padding-top: 120px;
   margin-left: 100px;
   background-color: #fcf9f4;
}

/* 기존 container 스타일 */
.container {
   width: 80%; /* 전체적으로 약간 축소 */
   margin: 0 auto;
   margin-top: 190px;
}

/* Page title */
.page-title {
   font-size: 22px; /* 크기 약간 축소 */
   font-weight: bold;
   margin-bottom: 25px; /* 아래 여백 조금 줄임 */
}

/* Card styles */
.card {
   max-height: 360px; /* 카드 높이 축소 */
   overflow-y: auto;
   background-color: #fff;
   padding: 18px; /* 패딩 약간 축소 */
   margin-bottom: 20px;
   border-radius: 8px;
   box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.card h2 {
   font-size: 18px; /* 제목 크기 축소 */
   margin-bottom: 12px;
}

/* Table Container for 3 tables */
.table-container {
   display: flex;
   justify-content: space-between;
   gap: 15px; /* 테이블 간격 줄이기 */
   margin-bottom: 25px; /* 아래 여백 줄이기 */
}

.table-container .card {
   width: 31%; /* 테이블들이 더 좁게 배치 */
}

table {
   width: 100%;
   border-collapse: collapse;
}

table th, table td {
   padding: 6px; /* 셀 패딩 줄이기 */
   text-align: left;
   border: 1px solid #ddd;
}

table th {
   background-color: #EEDFCB;
   font-size: 15px;
}

table td {
   font-size: 12px;
}
/* Chart Styles */
.chart-container {
   display: flex;
   justify-content: space-between;
   gap: 15px; /* 간격 줄이기 */
}

.chart-container .card {
   width: 48%; /* 차트와 미확인 문의 카드 크기 축소 */
}

.chart-content {
   background-color: #white;
   height: 220px; /* 차트 높이 줄이기 */
   width: 100%;
   border-radius: 8px;
}
</style>
</head>
<body>
   <!-- 여기 아래에 qa들어감 -->
   <div id="content">
      <div class="container">
         <h1 class="page-title">관리자 홈</h1>

         <!-- Table Container for 3 tables -->
         <div class="table-container">
            <div class="card">
               <h2>정산 목록</h2>
               <table>
                  <thead>
                     <tr>
                        <th>숙소명</th>
                        <th>신청일</th>
                        <th>정산 회차</th>
                        <th>신청금액</th>
                     </tr>
                  </thead>
                  <tbody>
                     <tr>
                        <td>호텔선샤인</td>
                        <td>2025-05-01</td>
                        <td>3회차</td>
                        <td>50,000,000</td>
                     </tr>
                     <tr>
                        <td>신라스테이 구로</td>
                        <td>2025-03-02</td>
                        <td>2회차</td>
                        <td>1,000,000</td>
                     </tr>
                     <tr>
                        <td>계룡스파텔</td>
                        <td>2025-01-01</td>
                        <td>2회차</td>
                        <td>8,670,000</td>
                     </tr>
                  </tbody>
               </table>
            </div>

            <div class="card">
               <h2>삭제 신청 목록</h2>
               <table>
                  <thead>
                     <tr>
                        <th>번</th>
                        <th>숙소명</th>
                        <th>신청일</th>
                        <th>구분</th>
                     </tr>
                  </thead>
                  <tbody>
                     <tr>
                        <td>1</td>
                        <td>파라다이스시티</td>
                        <td>2025-04-27</td>
                        <td>숙소삭제</td>
                     </tr>
                     <tr>
                        <td>2</td>
                        <td>인스파이어 엔터테. . .</td>
                        <td>2025-03-18</td>
                        <td>후기삭제</td>
                     </tr>
                  </tbody>
               </table>
            </div>

            <div class="card">
               <h2>신규 숙소 등록 신청</h2>
               <table>
                  <thead>
                     <tr>
                        <th>번</th>
                        <th>숙소명</th>
                        <th>신청일</th>
                     </tr>
                  </thead>
                  <tbody>
                     <tr>
                        <td>1</td>
                        <td>더 위크앤</td>
                        <td>2025-04-17</td>
                     </tr>
                     <tr>
                        <td>2</td>
                        <td>맨호텔</td>
                        <td>2025-04-01</td>
                     </tr>
                     <tr>
                        <td>3</td>
                        <td>에어스카이 호텔</td>
                        <td>2025-03-25</td>
                     </tr>
                  </tbody>
               </table>
            </div>
         </div>

         <!-- Chart and Inquiries container -->
         <div class="chart-container">
            <div class="card">
               <h2>월간 매출 차트</h2>
               <div class="chart-content">
                  <!-- Placeholder for the chart -->
                  <div class="chart-content">
                     <canvas id="monthlySalesChart" width="650" height="220"></canvas>
                  </div>
               </div>
            </div>

            <div class="card">
               <h2>미확인 문의 내용</h2>
               <table>
                  <thead>
                     <tr>
                        <th>유형</th>
                        <th>문의자</th>
                        <th>카테고리</th>
                        <th>신청일</th>
                     </tr>
                  </thead>
                  <tbody>
                     <tr>
                        <td>고객</td>
                        <td>김석원</td>
                        <td>이벤트</td>
                        <td>2025-05-02</td>
                     </tr>
                     <tr>
                        <td>업체</td>
                        <td>신라스테이호텔</td>
                        <td>정산</td>
                        <td>2025-04-27</td>
                     </tr>
                     <tr>
                        <td>고객</td>
                        <td>뽀로로</td>
                        <td>이벤트</td>
                        <td>2025-04-01</td>
                     </tr>
                     <tr>
                        <td>업체</td>
                        <td>파라다이스시티</td>
                        <td>정산</td>
                        <td>2025-03-27</td>
                     </tr>
                  </tbody>
               </table>
            </div>
         </div>
      </div>
   </div>
</body>
<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
  const ctx = document.getElementById('monthlySalesChart').getContext('2d');
  const monthlySalesChart = new Chart(ctx, {
    type: 'bar',
    data: {
      labels: ['1월', '2월', '3월', '4월', '5월', '6월'],
      datasets: [{
        label: '월간 매출 (단위: 백만원)',
        data: [120, 150, 180, 90, 200, 170],
        backgroundColor: '#7DAFFF',
        borderColor: '#4F88D9',
        borderWidth: 1,
        borderRadius: 4,
        barPercentage: 0.5,           // 막대 너비 비율 축소
        categoryPercentage: 0.6       // 카테고리 내에서 차지하는 비율 축소
      }]
    },
    options: {
      responsive: false,              // 고정 사이즈 유지
      plugins: {
        legend: {
          position: 'top'
        },
        title: {
          display: true,
          text: '2025년 상반기 매출 통계',
          font: {
            size: 14
          }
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



</html>
