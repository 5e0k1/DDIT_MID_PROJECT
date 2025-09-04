<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
inquiryData = [];

function fetchInquiryList() {
	$.ajax({
		url : '/PlanIt/admin/adminQA.do',
		method : 'get',
		dataType : 'json',
		success : function(data) {
			inquiryData = data.inVo;
			let list = "";

			if (inquiryData.length === 0) {
				list = `<tr><td colspan="8" class="no-data">등록된 문의가 없습니다.</td></tr>`;
			} else {
				data.inVo.forEach((item, i) => {
					let userType = '';
					let cate = '';
					let state = '';
					let date = item.aDate ? item.aDate : '-';

					if(item.userType == 'USER'){
						userType = '고객';
					}
					if(item.userType == 'HOTEL'){
						userType = '업체'; 
					}	
					if(item.catNo == 1){ cate = '이용문의'; }
					if(item.catNo == 2){ cate = '계정문의'; }
					if(item.catNo == 3){ cate = '숙소/객실문의'; }
					if(item.catNo == 4){ cate = '쿠폰문의'; }
					if(item.catNo == 5){ cate = '예약문의'; }
					if(item.catNo == 6){ cate = '정산문의'; }
					if(item.catNo == 7){ cate = '기타문의'; }

					state = item.aDate 
						? '<span style="color: black;">답변완료</span>' 
						: '<span style="color: red; font-weight: bold;">미답변</span>';

					list += `<tr>
						<td>\${item.inquiryNo}</td>
						<td>\${userType}</td>
						<td>\${cate}</td>
						<td>\${data["name" + i]}</td>
						<td class="inquiry-title" style="cursor:pointer;" data-index="\${i}">\${item.qTitle}</td>
						<td>\${item.qDate}</td>
						<td>\${date}</td>
						<td>\${state}</td>
					</tr>`;
				});
			}

			\$('.tableAppend').html(list);
		},
		error : function(xhr){
			
			
		}
	});
}

// 초기 리스트 로딩
$(document).ready(function () {
	fetchInquiryList();
});

// 제목 클릭 시 모달 표시
$(document).on('click', '.inquiry-title', function () {
	 index = $(this).data('index');
	 item = inquiryData[index];

	$('#modal-title').text(item.qTitle);
	$('#modal-qdate').text(item.qDate);
	$('#modal-qcontent').text(item.qContent || "내용 없음");
	$('#modal-atitle').val(item.aTitle || '');
	$('#modal-answer').val(item.aContent || '');
	$('#submit-answer').data('inquiry-no', item.inquiryNo);

	$('.modal-overlay').fadeIn();
});

// 모달 닫기
$('.close, .modal-overlay').on('click', function (e) {
	if ($(e.target).hasClass('close') || $(e.target).hasClass('modal-overlay')) {
		$('.modal-overlay').fadeOut();
	}
});

// 답변 제출
$('#submit-answer').on('click', function () {
	 answerTitle = $('#modal-atitle').val();
	 answerText = $('#modal-answer').val();
	 inquiryNo = $(this).data('inquiry-no');

	$.ajax({
		url: '/PlanIt/admin/QAsubmitAnswer.do',
		method: 'post',
		data: {
			inquiryNo: inquiryNo,
			aTitle : answerTitle,
			aContent: answerText
		},
		success: function () {
			alert('답변이 등록되었습니다.');
			$('.modal-overlay').fadeOut();
			fetchInquiryList(); // 비동기로 리스트 다시 가져오기
		},
		error: function () {
			alert('답변 등록에 실패했습니다.');
		}
	});
});
</script>

<body style="overflow-x: hidden">
	<h1 class="title">문의관리</h1>
	<div class="container">
		<p class="qaList">문의 리스트</p>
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

	<!-- 모달 -->
	<div class="modal-overlay" style="display: none;">
		<div class="modal">
			<span class="close">&times;</span>
			<h2>문의 상세 내용</h2>
			<div class="modal-content">
				<p><strong>문의 제목:</strong> <span id="modal-title"></span></p>
				<p><strong>작성일:</strong> <span id="modal-qdate"></span></p>
				<p><strong>문의 내용:</strong></p>
				<p id="modal-qcontent" style="white-space: pre-wrap;"></p>
				<hr>
				<h3>답변</h3>
				<p><strong>답변 제목:</strong></p>
				<input type="text" id="modal-atitle"
					style="width: 96.5%; padding: 10px; border-radius: 8px; border: 1px solid #ccc; margin-bottom: 10px;">
				<textarea id="modal-answer" rows="6" style="width: 100%;"></textarea>
				<button id="submit-answer" style="margin-top: 10px;">답변 등록</button>
			</div>
		</div>
	</div>
</body>

<style>
body {
	font-family: 'Pretendard', sans-serif;
	background-color: #fcf9f4;
	margin: 0;
	padding: 130px;
}
.container {
	max-width: 1200px;
	margin: 40px auto;
	background-color: white;
	padding: 40px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}
.title {
	padding : 0 500px 0 600px;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 30px;
}
.qaList {
	font-weight: bold;
	margin-bottom: 20px;
	color: black;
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

/* 모달 */
.modal-overlay {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: rgba(0, 0, 0, 0.5);
	display: flex;
	align-items: center;
	justify-content: center;
	z-index: 999;
	backdrop-filter: blur(2px);
}
.modal {
	background: #ffffff;
	padding: 30px 40px;
	width: 600px;
	max-width: 90%;
	border-radius: 16px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
	position: relative;
	animation: fadeIn 0.3s ease-in-out;
}
.close {
	position: absolute;
	top: 18px;
	right: 22px;
	font-size: 24px;
	font-weight: bold;
	color: #888;
	cursor: pointer;
	transition: color 0.2s ease;
}
.close:hover {
	color: #333;
}
.modal-content {
	margin-top: 20px;
}
.modal-content h3 {
	margin-top: 25px;
	font-size: 17px;
	font-weight: bold;
}
.modal-content p {
	margin-bottom: 10px;
}
#modal-answer {
	width: 100%;
	border: 1px solid #ccc;
	border-radius: 8px;
	padding: 12px;
	font-size: 14px;
	resize: vertical;
	box-sizing: border-box;
	background-color: #fdfdfd;
	transition: border-color 0.2s;
}
#modal-answer:focus {
	border-color: #999;
	outline: none;
}
#submit-answer {
	background-color: #4CAF50;
	color: white;
	border: none;
	padding: 10px 16px;
	font-size: 14px;
	border-radius: 8px;
	cursor: pointer;
	transition: background-color 0.2s;
}
#submit-answer:hover {
	background-color: #45a049;
}
@keyframes fadeIn {
	from { opacity:0; transform: scale(0.95); }
	to { opacity: 1; transform: scale(1); }
}
body {
	padding: 50px 300px 0 300px;
}
</style>
