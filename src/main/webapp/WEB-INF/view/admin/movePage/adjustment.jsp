<%@ page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
LocalDate now = LocalDate.now();
int currentYear = now.getYear();
int currentMonth = now.getMonthValue();
%>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
let currentSalesList = [];
	$('#settlementConfirm').on('click', function () {
		
		  const salesNo = $('#modalSalesNo').val();
			
		  $.ajax({
		    url: '/PlanIt/admin/settleNow.do',
		    method: 'POST',
		    data: { salesNo: salesNo },
		    success: function () {
		      alert("정산이 완료되었습니다.");
		      $('#settlementModal').fadeOut();
		      getFilteredAdjustmentList(); // 리스트 새로고침
		    },
		    error: function (xhr) {
		      alert("정산 실패: " + xhr.status);
		    }
		  });
		});
		$('#settlementCancel').on('click', function () {
		  $('#settlementModal').fadeOut();
		});
	function handleSettlement(salesNo) {
		  // salesList에서 해당 salesNo 정보 가져오기
		  const item = currentSalesList.find(x => x.SALES_NO == salesNo);
		  
		  if (!item) {
		    alert("정산 정보가 없습니다.");
		    return;
		  }

		  const amount = item.SALES_AMOUNT;
		  const rate = item.CHARGE_RATE;
		  const fee = Math.floor(amount * rate / 100);
		  const finalAmount = amount - fee;

		  $('#modalSalesNo').val(item.SALES_NO);
		  $('#modalComName').text(item.COM_NAME);
		  $('#modalAmount').text(amount.toLocaleString() + "원");
		  $('#modalFee').text(fee.toLocaleString() + "원");
		  $('#modalFinal').text(finalAmount.toLocaleString() + "원");

		  $('#settlementModal').fadeIn();
		  getFilteredAdjustmentList();
		}
$(function() {

  getFilteredAdjustmentList();

  // 연도 또는 월 변경 시 리스트 다시 로딩
  $('#yearSelect, #monthSelect').on('change', function () {
    getFilteredAdjustmentList();
  });

  // 수수료 변경 모달 열기
  $('.chargeChange').on('click', function() {
    $('#feeModal').fadeIn();
  });

  // 모달 닫기
  $('#feeCancel').on('click', function() {
    $('#feeModal').fadeOut();
  });

  // 수수료 변경 확인
  $('#feeConfirm').on('click', function () {
    const newFee = $('#newFee').val();

    if (newFee === "" || isNaN(newFee) || newFee < 0 || newFee > 100) {
      alert("0~100 사이의 숫자를 입력해주세요.");
      return;
    }

    $.ajax({
      url: '/PlanIt/admin/UpdateFee.do',
      method: 'POST',
      data: { fee: newFee },
      success: function () {
    	
        alert("수수료가 변경되었습니다.");
        $('.charge').text("현재 수수료 : " + newFee + "%");
        $('#feeModal').fadeOut();
      },
      error: function (xhr) {
        alert("수수료 변경 실패: " + xhr.status);
      }
    });
  });
});

function getFilteredAdjustmentList() {
  const selectedYear = $('#yearSelect').val();
  const selectedMonth = $('#monthSelect').val();

  $.ajax({
    url: '/PlanIt/admin/adjustmentList.do',
    method: 'POST',
    data: {
      year: selectedYear,
      month: selectedMonth
    },
    success: function (res) {
      console.log(res);
      currentSalesList = res.salesList;
      $('.charge').text('현재 수수료 : ' + res.nowFee + '%');

      const $tbody = $('.addTbody');
      $tbody.empty();

      res.salesList.forEach(item => {
        let status = '';
        let bigo = '';
        if (item.SALES_STATUS == '0') status = "미신청";
        if (item.SALES_STATUS == '1') status = "정산완료";
        if (item.SALES_STATUS == '2') {
        	status = `<span style="color:red; font-weight:bold;">정산신청</span>`;
        	bigo = `<button onclick="handleSettlement('\${item.SALES_NO}')" 
                style="background-color:#5a3e2b; color:white; padding:3px 5px; border:none; border-radius:4px; cursor:pointer;">
                정산하기</button>`;
        }
		
        const amount = item.SALES_AMOUNT;
        const rate = item.CHARGE_RATE;
        const fee = Math.floor(amount * rate / 100);
        const finalAmount = amount - fee;

        const row = `
          <tr>
            <td>\${item.SALES_NO}</td>
            <td>\${item.COM_NAME}</td>
            <td>\${amount.toLocaleString()}</td>
            <td>\${fee.toLocaleString()}</td>
            <td>\${finalAmount.toLocaleString()}</td>
            <td>\${item.SALES_REG}</td>
            <td>\${status}</td>
            <td>\${bigo}</td>
          </tr>
        `;
        $tbody.append(row);
      });
    },
    error: function (xhr) {
      alert("리스트 불러오기 실패: " + xhr.status);
    }
  });
}
</script>
<h2 class="title">정산현황</h2>
<div class="container">
	<div class="toolbar">
		<div class="filters">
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
			</select>
			<div class="charge"></div>
			<div class="chargeChange">수수료 변경</div>
		</div>
		<div class="sort">날짜 순 ▼</div>
	</div>

	<table class="settlement-table">
		<thead>
			<tr>
				<th>정산번호</th>
				<th>상호명</th>
				<th>정산 신청금액 (A)</th>
				<th>수수료 (B)</th>
				<th>최종 정산 금액 (A-B)</th>
				<th>신청일</th>
				<th>상태</th>
				<th>비고</th>
			</tr>
		</thead>
		<tbody class="addTbody">
			<!-- 동적 데이터 -->
		</tbody>
		<tfoot>
			<tr>
				<td colspan="2">합계</td>
				<td>${totals.requestAmount}</td>
				<td>${totals.fee}</td>
				<td>${totals.finalAmount}</td>
				<td colspan="3"></td>
			</tr>
		</tfoot>
	</table>
</div>

<!-- 수수료 변경 모달 -->
<div id="feeModal" class="modal-overlay" style="display: none;">
	<div class="modal-content">
		<h3>수수료 변경</h3>
		<input type="number" id="newFee" placeholder="새 수수료 입력 (예: 10)"
			min="0" max="100" /> %
		<div class="modal-buttons">
			<button id="feeConfirm">확인</button>
			<button id="feeCancel">취소</button>
		</div>
	</div>
</div>
<!-- 정산 모달 -->
<div id="settlementModal" class="modal-overlay" style="display: none;">
	<div class="modal-content">
		<h3>정산 확인</h3>
		<p>
			<strong>상호명:</strong> <span id="modalComName"></span>
		</p>
		<p>
			<strong>신청 금액:</strong> <span id="modalAmount"></span>
		</p>
		<p>
			<strong>수수료:</strong> <span id="modalFee"></span>
		</p>
		<p>
			<strong>최종 금액:</strong> <span id="modalFinal"></span>
		</p>
		<input type="hidden" id="modalSalesNo" />
		<div class="modal-buttons">
			<button id="settlementConfirm">정산 처리</button>
			<button id="settlementCancel">취소</button>
		</div>
	</div>
</div>
<style>
body {
	font-family: 'Pretendard', sans-serif;
	background-color: #fcf9f4;
	margin: 0;
	padding: 30px;
	margin-top: 50px;
}

.container {
	max-width: 1200px;
	margin: 40px auto;
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
	padding: 24px;
}

.title {
	text-align: center;
	font-size: 24px;
	color: #333;
	margin-bottom: 24px;
}

.toolbar {
	display: flex;
	align-items: center;
	margin-bottom: 16px;
}

.filters {
	display: flex;
	gap: 8px;
}

.filters select {
	padding: 6px 12px;
	font-size: 14px;
	border: 1px solid #ddd;
	border-radius: 4px;
	background: #fafafa;
}

.charge {
	margin-top: 5px;
	font-size: 14px;
	margin-left: 40px;
}

.chargeChange {
	font-size: 14px;
	background-color: #D6BAA3;
	border-radius: 3px;
	padding: 5px;
	cursor: pointer;
}

.chargeChange:hover {
	background-color: #D9AB84;
}

.sort {
	margin-left: auto;
	font-size: 14px;
	color: #5a3e36;
	cursor: pointer;
}

.settlement-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 14px;
}

.settlement-table th, .settlement-table td {
	border: 1px solid #eee;
	padding: 12px;
	text-align: center;
}

.settlement-table thead th {
	background: #f5f2ef;
	color: #5a3e36;
}

.settlement-table tbody tr:nth-child(odd) {
	background: #fcfaf8;
}

.settlement-table tfoot td {
	font-weight: bold;
	background: #fafafa;
}

.modal-overlay {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	z-index: 999;
	display: flex;
	justify-content: center;
	align-items: center;
}

.modal-content {
	background-color: white;
	padding: 24px;
	border-radius: 8px;
	width: 300px;
	text-align: center;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
}

.modal-content input {
	width: 80%;
	padding: 8px;
	margin: 10px 0;
}

.modal-buttons button {
	margin: 5px;
	padding: 6px 12px;
	background: #5a3e36;
	color: white;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}
.modal-content {
	background-color: #fffaf5;
	padding: 32px;
	border-radius: 12px;
	width: 380px;
	text-align: left;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
	font-family: 'Pretendard', sans-serif;
	position: relative;
	animation: fadeInUp 0.3s ease-out;
}

.modal-content h3 {
	margin-top: 0;
	font-size: 20px;
	color: #5a3e36;
	margin-bottom: 16px;
}

.modal-content p {
	font-size: 15px;
	margin: 8px 0;
	color: #333;
}

.modal-content strong {
	color: #5a3e36;
	display: inline-block;
	width: 100px;
}

.modal-buttons {
	text-align: center;
	margin-top: 20px;
}

.modal-buttons button {
	margin: 5px;
	padding: 10px 20px;
	background: #5a3e36;
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 14px;
	transition: background 0.2s ease;
}

.modal-buttons button:hover {
	background: #7a5a42;
}

/* Fade in animation */
@keyframes fadeInUp {
	from {
		opacity: 0;
		transform: translateY(20px);
	}
	to {
		opacity: 1;
		transform: translateY(0);
	}
}

</style>
