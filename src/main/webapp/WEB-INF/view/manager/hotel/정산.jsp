<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>정산 페이지</title>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp" />
<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp" />
<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp" />
<style>
.정산하기{
  color: black;
  font-weight: bold;
  font-size: 20px;
}
body {
  background-color: #f9f7f2;
  font-family: 'Segoe UI', sans-serif;
}

.wrapper {
  max-width: 980px;
  margin: 30px auto;
  padding: 25px 30px;
  background-color: #fff;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.06);
}

.settlement-container h2,
.settlement-container h3 {
  color: #3b3b3b;
  font-size: 20px;
  margin-bottom: 16px;
}

.settlement-info {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  font-size: 14px;
  margin-bottom: 20px;
  padding: 12px 16px;
  background: #fdfdfd;
  border: 1px solid #e2e2e2;
  border-radius: 8px;
}

.settlement-form {
  margin-top: 10px;
  margin-bottom: 30px;
}

.settlement-form label {
  display: block;
  margin-top: 12px;
  font-weight: 600;
  font-size: 14px;
  color: #333;
}

.settlement-form input {
  width: 240px;
  padding: 7px 10px;
  font-size: 14px;
  border: 1px solid #ccc;
  border-radius: 6px;
  margin-bottom: 10px;
  transition: 0.3s border;
}

.settlement-form input:focus {
  border-color: #a98c6d;
  outline: none;
}

.settlement-form button {
  margin-top: 10px;
  padding: 9px 18px;
  background-color: #a98c6d;
  color: #fff;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.settlement-form button:hover {
  background-color: #8c7055;
}

#settlment-error {
  color: red;
  margin-top: 6px;
}

.settlement-history {
  width: 100%;
  border-collapse: collapse;
  font-size: 14px;
  margin-top: 10px;
}

.settlement-history th,
.settlement-history td {
  border: 1px solid #ddd;
  padding: 8px;
  text-align: center;
  color: black;
}

.settlement-history th {
  background-color: #f4f4f4;
  font-weight: 600;
}

.settlement-history tr:nth-child(even) {
  background-color: #fafafa;
}
</style>
</head>
<body style="overflow-x: hidden">
  <main class="main-content">
    <div class="wrapper">
      <div class="settlement-container">
        <div class="정산하기">정산하기</div>
        <hr />

        <div class="settlement-info">
          <div><strong class="black">정산 가능 포인트:</strong> <span id="availablePoint">${sessionScope.company.comPoint}</span> P</div>
          <div><strong class="black">현재 수수료율:</strong> <span id="commissionRate">${commission.chargeRate}</span>%</div>
        </div>

        <div class="settlement-form">
          <label for="settleAmount">정산할 금액 (P)</label>
          <input type="number" id="settleAmount" placeholder="정산 금액 입력" onchange="calculateExpected()">
          <button type="button" onclick="requestSettlement()">정산 요청</button>
          <div id="error-msg"></div>

          <label for="expectedAmount">예상 정산 금액</label>
          <input type="text" id="expectedAmount" readonly>
        </div>

        <h3>정산 내역</h3>
        <hr />
        <table class="settlement-history">
          <thead>
            <tr>
              <th>정산번호</th>
              <th>신청일</th>
              <th>신청금액</th>
              <th>수수료율</th>
              <th>수수료</th>
              <th>실지급액</th>
              <th>상태</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="record" items="${settlementList}">
              <tr>
                <td>${record.salesNo}</td>
                <td>${record.salesReg}</td>
                <td>${record.salesAmount} P</td>
                <td>${record.commissionRate} %</td>
                <td>${record.fee} P</td>
                <td>${record.paid} P</td>
                <td>
                  <c:choose>
                    <c:when test="${record.salesStatus == 1}">정산 완료</c:when>
                    <c:when test="${record.salesStatus == 2}">신청 중</c:when>
                    <c:otherwise>미신청</c:otherwise>
                  </c:choose>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</body>

<script>
function calculateExpected() {
  const amount = parseFloat(document.getElementById("settleAmount").value);
  const rate = parseFloat(document.getElementById("commissionRate").innerText);
  if (!isNaN(amount) && !isNaN(rate)) {
    const expected = Math.floor(amount * (1 - rate / 100));
    document.getElementById("expectedAmount").value = expected + " P";
  } else {
    document.getElementById("expectedAmount").value = "";
  }
}

function requestSettlement() {
  const amountInput = document.getElementById("settleAmount");
  const errorMsg = document.getElementById("error-msg");
  const amount = parseInt(amountInput.value);
  const available = parseInt(document.getElementById("availablePoint").innerText);

  if (isNaN(amount) || amount <= 0) {
    errorMsg.innerText = "정산할 금액을 올바르게 입력하세요.";
    return;
  }
  if (amount > available) {
    errorMsg.innerText = "정산 금액이 보유 포인트보다 많습니다.";
    return;
  }

  $.ajax({
    type: "POST",
    url: "/PlanIt/manager/settlement.do",
    data: { amount: amount },
    dataType: "json",
    success: function(res) {
      if(res.flag === '성공') {
        alert("정산 요청이 완료되었습니다.");
        location.reload();
      } else {
        alert("정산 요청에 실패했습니다. 관리자에게 문의하세요.");
        errorMsg.innerText = "";
        amountInput.value = "";
        document.getElementById("expectedAmount").value = "";
        document.getElementById("availablePoint").innerText = res.availablePoint;
      }
    },
    error: function(xhr) {
      errorMsg.innerText = "정산 요청 중 오류가 발생했습니다. 다시 시도해주세요.";
      console.error(xhr);
    }
  });
}
</script>
</html>
