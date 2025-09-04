<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script>

$.ajax({
 	url : '/PlanIt/admin/adminQA.do',
 	method : 'get',
 	dataType : 'json',
 	success : function(data) {
 		$('.tableAppend').empty();
 		
 		var list = "";
 			console.log(data);
 			console.log(data.name0);
 		data.inVo.forEach((item, i) => {
 			
 			if(item.userType == 'USER'){
 				userType = '고객';
 			}
 			if(item.userType == 'HOTEL'){
 				userType = '업체'; 
 			}	
 			if(item.catNo == 1){
 				cate = '이용문의';
 			}
 			if(item.catNo == 2){
 				cate = '계정문의';
 			}
 			if(item.catNo == 3){
 				cate = '숙소/객실문의';
 			}
 			if(item.catNo == 4){
 				cate = '쿠폰문의';
 			}
 			if(item.catNo == 5){
 				cate = '예약문의';
 			}
 			if(item.catNo == 6){
 				cate = '정산문의';
 			}
 			if(item.catNo == 7){
 				cate = '기타문의';
 			}
 			if(item.aDate == null){
 				state = '미답변';
 			}
 			if(item.aDate != null){
 				state = '답변완료';
 			}
 			let date = null;
 			if(item.aDate == null){
 				date = '-';
 			}
 			if(item.aDate != null){
 				date = item.aDate;
 			}
 			
 			
 			list += `<tr>
 		            <td>\${item.inquiryNo}</td>
 		            <td>\${userType}</td>
 		            <td>\${cate}</td>
 		            <td>\${data["name" + i]}</td>
 		            <td>\${item.qTitle}</td>
 		            <td>\${item.qDate}</td>
 		            <td>\${date}</td>
 		            <td>\${state}</td>
 		        </tr>`;
 		        
 			
 		});
 		
 		$('.tableAppend').html(list);
 		
 			
 			
 			
 			
 			
 			
 			
 			
 			
 			
 	},
 	error : function(xhr){
 		console.log(xhr.status);
 	}
 })

</script>


<body style="overflow-x: hidden">
	
	
		<h1 class="title">문의관리</h1>
	<div class="container">
		<div class="table-wrapper">
			<table class="inquiry-table">
				<thead>
					<tr>
						<th>No.</th>
						<th>유형</th>
						<th>카테고리</th>
						<th>문의자</th>
						<th>문의 제목</th>
						<th>작성일</th>
						<th>답변일</th>
						<th>상태</th>
					</tr>
				</thead>
				<tbody class="tableAppend">
					<tr>
						<td colspan="8" class="no-data">등록된 문의가 없습니다.</td>
					</tr>

				</tbody>
			</table>
		</div>
	</div>
</body>
<style>
body {
	font-family: "Noto Sans KR", sans-serif;
	background-color: #f8f6f2;
	margin: 0;
	padding: 0;
	padding-top: 150px;
}

.container {
	max-width: 1200px;
	margin: 40px auto;
	background-color: #fffdf9;
	padding: 40px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.title {
	text-align: center;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 30px;
}

.table-wrapper {
	overflow-x: auto;
}

.inquiry-table {
	width: 100%;
	border-collapse: collapse;
	background-color: #fff;
	font-size: 15px;
}

.inquiry-table th, .inquiry-table td {
	border: 1px solid #e0e0e0;
	padding: 12px;
	text-align: center;
}

.inquiry-table thead {
	background-color: #f0ede8;
	font-weight: bold;
	color: #3c3c3c;
}

.inquiry-table tbody tr:hover {
	background-color: #f9f7f3;
}

.no-data {
	text-align: center;
	padding: 20px;
	color: #888;
}
</style>