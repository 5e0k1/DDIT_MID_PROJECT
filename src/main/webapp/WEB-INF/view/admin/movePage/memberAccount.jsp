<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script>
$(function(){
  $.ajax({
    url: '/PlanIt/admin/userAll.do',
    method: 'POST',
    success: function (res) {
      

      let tbody = $(".addTbody");
      tbody.empty(); // 기존 내용 비우기

      res.forEach((user, idx) => {
         statusText = user.userStatus === 1 ? "정상" : "탈퇴";
         birDate = user.userBirdate ? user.userBirdate.substring(0, 10) : '-';
         rowClass = user.userStatus !== 1 ? "inactive-user" : "";
         statusClass = statusText === "정상" ? "status-normal" : "status-request";
        let row = `
          <tr class="${rowClass}">
            <td>\${idx + 1}</td>
            <td>\${user.userNo}</td>
            <td>\${user.userId}</td>
            <td>\${user.userName}</td>
            <td>\${birDate}</td>
            <td>\${user.userPhone || '-'}</td>
            <td>\${user.userMail || '-'}</td>
            <td class="\${statusClass}">\${statusText}</td>
            <td>\${user.userPoint}</td>
          </tr>
        `;
        tbody.append(row);
      });
    },
    error: function (xhr) {
      alert("불러오기 실패: " + xhr.status);
    }
  });
});
</script>



<div class=memberAccount>
	<h1 class="mAct-title">회원 계정 관리</h1>
	<div class="review-wrapper">
		<p class="mActText">회원 계정 리스트</p>
		<table>
			<thead>
				<tr>
					<th>번</th>
					<th>회원번호</th>
					<th>아이디</th>
					<th>이름</th>
					<th>생년월일</th>
					<th>연락처</th>
					<th>이메일</th>
					<th>상태</th>
					<th>보유포인트</th>
				</tr>
			</thead>
			<tbody class="addTbody">
			</tbody>
		</table>
	</div>
</div>



<style>
.inactive-user {
  border: 2px solid red !important;
}
.mActText {
	font-size: 15px;
	font-weight: bold;
}

.review-wrapper {
	margin-top: 150px;
	font-size: 14px;
	font-family: 'Noto Sans KR', sans-serif;
	background-color: white;
	width: 80%;
	margin: 30px auto;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 0 6px rgba(0, 0, 0, 0.1);
}

.review-wrapper table {
	width: 100%;
	border-collapse: collapse;
	background-color: white;
	font-size: 13px;
}

.review-wrapper th, .review-wrapper td {
	border: 1px solid #e4e0dc;
	padding: 8px;
	text-align: center;
}

.memberAccount {
	margin: 120px;
}

.mAct-title {
	font-size: 22px;
	font-weight: bold;
	margin-bottom: 25px;
	padding: 20px;
}
.status-request {
	font-weight: bold;
	color: red;
}
</style>
