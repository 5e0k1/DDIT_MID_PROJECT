<%@page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>


<%
LocalDate now = LocalDate.now();
int currentYear = now.getYear(); // 현재 연도
int currentMonth = now.getMonthValue(); // 현재 월
%>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(document).ready(function() {
    function loadData() {
        const year = $('#yearSelect').val();
        const month = $('#monthSelect').val();

        $.ajax({
            url: '/PlanIt/admin/salesList.do',
            type: 'GET',
            data: {
                year: year,
                month: month
            },
            success: function(data) {
				let total = 0;
                $('#salesData').empty();
                $('#totalAmount').empty();
                
                data.forEach(item => {
                	const amount = item.AMOUNT || 0;
                    const type = item.TYPE || '';
                    const numericAmount = Number(amount);
                    const signedAmount = type === '지출' ? -numericAmount : numericAmount;
                    const formattedAmount = Math.abs(signedAmount).toLocaleString(); // 표시만 양수

                    total += signedAmount;
					
                    $('#salesData').append(`
                        <tr>
                            <td>\${month}</td>
                            <td>\${item.TYPE}</td>
                            <td>\${item.NAME}</td>
                            <td>\${formattedAmount}</td>
                            <td>\${item.TRADE_DATE}</td>
                            <td></td>
                        </tr>
                    `);
                    $('#totalAmount').text(total.toLocaleString());
                });
            },
            error: function(err) {
                alert("데이터를 불러오는 중 오류가 발생했습니다.");
            }
        });
    }

    loadData();

    $('#yearSelect, #monthSelect').on('change', function() {
        loadData();
    });

});
</script>
	<h2 class="main-title">매출현황</h2>
	<div class="summary-wrapper">

		<div class="summary-box">
			<h3>월간 결산 내역 요약</h3>

			<div class="filter-box">
				<select id="yearSelect">
					<%
					for (int y = currentYear - 5; y <= currentYear + 1; y++) {
					%>
					<option value="<%=y%>" <%=(y == currentYear ? "selected" : "")%>><%=y%>년
					</option>
					<%
					}
					%>
				</select> <select id="monthSelect">
					<%
					for (int m = 1; m <= 12; m++) {
					%>
					<option value="<%=m%>" <%=(m == currentMonth ? "selected" : "")%>><%=m%>월
					</option>
					<%
					}
					%>
				</select> <span class="sort-label" onclick="">날짜 순 ▼</span>
			</div>

			<table class="sales-table">
				<thead>
					<tr>
						<th>월</th>
						<th>구분</th>
						<th>회원/업체명</th>
						<th>매출액</th>
						<th>거래일</th>
						<th>비고</th>
					</tr>
				</thead>
				<tbody id="salesData">
				</tbody>
				<tfoot>
					<tr>
						<td>합계</td>
						<td>-</td>
						<td>-</td>
						<td id="totalAmount"></td>
						<td>-</td>
						<td>-</td>
					</tr>
				</tfoot>
			</table>
		</div>
	</div>
<style>
.sort-label:hover{
	cursor: pointer;
}
thead {
	color: #5a3e36;
}

tbody {
	background-color: #FCFAF8;
}
body {
	font-family: 'Pretendard', sans-serif;
	background-color: #fcf9f4;
	margin: 0;
	padding: 30px;
	margin-top: 50px;
}

.summary-wrapper {
	max-width: 1000px;
	margin: 0 auto;
}

.main-title {
	text-align: center;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 30px;
}

.summary-box {
	background-color: #fff;
	border-radius: 16px;
	padding: 30px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

.summary-box h3 {
	margin-bottom: 20px;
	font-size: 20px;
	color: #4b2e1e;
}

.filter-box {
	display: flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 20px;
}

.filter-box select {
	padding: 5px 10px;
	font-size: 16px;
	border: 1px solid #ccc;
	border-radius: 6px;
}

.sort-label {
	margin-left: auto;
	font-size: 14px;
	color: #888;
}

.sales-table {
	width: 100%;
	border-collapse: collapse;
	text-align: center;
	font-size: 15px;
	color: #333;
}

.sales-table thead th {
	background-color: #f2f0ec;
	padding: 12px;
	font-weight: 600;
}

.sales-table tbody td, .sales-table tfoot td {
	padding: 10px;
	border-bottom: 1px solid #eee;
	border: 1px solid #eee;
}

.sales-table tfoot td {
	font-weight: bold;
	background-color: #fafafa;
}
</style>