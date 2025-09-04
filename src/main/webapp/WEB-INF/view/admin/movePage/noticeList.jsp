<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%-- JSTL core 태그 라이브러리 선언 --%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%-- JSTL fmt 태그 라이브러리 선언 (날짜/숫자 포맷팅 시 필요) --%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<script>
function loadNoticeList() {
$.ajax({
	url: '/PlanIt/admin/notice/list.do', 
	method: 'POST',
	dataType: 'json',
	success: function (data) {
		const $tbody = $('.noticeListTable');
		$tbody.empty();
		
		if (data.length === 0) {
			$tbody.append('<tr><td colspan="6">공지사항이 없습니다.</td></tr>');
			return;
		}

		data.forEach((notice, idx) => {
			if(notice.noticeCat == 0){
				cate = "시스템";
			}
			if(notice.noticeCat == 1){
				cate = "정산";
			}
			if(notice.noticeCat == 2){
				cate = "일반";
			}
			
			row = `
				<tr>
					<td>\${notice.noticeNo}</td>
					<td>\${cate}</td>
					<td><a href="#" class="notice-link" data-no="\${notice.noticeNo}">\${notice.noticeTitle}</a></td>
					<td>관리자</td>
					<td>\${notice.noticeRegDate}</td>
					<td>\${notice.noticeCnt}</td>
				</tr>
			`;
			$tbody.append(row);
		});
	},
	error: function (xhr, status, error) {
		$('.noticeList').html('<tr><td colspan="6">공지사항을 불러오는 중 오류가 발생했습니다.</td></tr>');
	}
});
}
$(function(){
	loadNoticeList();
	
	// 모달 닫기
	$(document).on("click", ".close-button", function () {
		$("#noticeModal").fadeOut();
	});
});
	$(document).on("click", ".delete-button", function () {
	  const noticeNo = $("#modalTitle").data("no");

	  if (!confirm("정말 이 공지사항을 삭제하시겠습니까?")) return;

	  $.ajax({
	    url: '/PlanIt/admin/notice/delete.do',
	    method: 'POST',
	    data: { noticeNo: noticeNo },
	    success: function () {
	      alert("삭제가 완료되었습니다.");
	      $("#noticeModal").fadeOut();
	      loadNoticeList();
	    },
	    error: function () {
	      alert("삭제에 실패했습니다.");
	    }
	  });
	});
	currentNotice = null;

	$(document).on("click", ".notice-link", function (e) {
	  e.preventDefault();
	  const noticeNo = $(this).data("no");

	  $.ajax({
	    url: '/PlanIt/admin/notice/detail.do',
	    method: "POST",
	    data: { noticeNo: noticeNo },
	    dataType: "json",
	    success: function (notice) {
	      currentNotice = notice; // 전역 변수에 저장
	      $("#modalTitle").text(notice.noticeTitle).data("no", notice.noticeNo);
	      $("#modalCategory").text("분류: " + notice.noticeCat);
	      $("#modalDate").text("작성일: " + notice.noticeRegDate);
	      $("#modalContent").html(notice.noticeContent.replace(/\n/g, "<br>"));

	      $("#modalTitle, #modalCategory, #modalDate, #modalContent").show();
	      $("#editForm, .save-button, .cancel-button").hide();
	      $(".edit-button, .delete-button").show();

	      $("#noticeModal").fadeIn();
	    },
	    error: function () {
	      alert("공지사항 상세를 불러오는 데 실패했습니다.");
	    }
	  });
	});

	$(document).on("click", ".edit-button", function () {
	  if (!currentNotice) return;

	  // 폼에 값 채우기
	  $("#editTitle").val(currentNotice.noticeTitle);
	  $("#editContent").val(currentNotice.noticeContent);

	  // 보기 감추고 수정폼 보이기
	  $("#modalTitle, #modalCategory, #modalDate, #modalContent").hide();
	  $("#editForm, .save-button, .cancel-button").show();
	  $(".edit-button, .delete-button").hide();
	});

	$(document).on("click", ".cancel-button", function () {
	  // 보기 모드로 복귀
	  $("#modalTitle, #modalCategory, #modalDate, #modalContent").show();
	  $("#editForm, .save-button, .cancel-button").hide();
	  $(".edit-button, .delete-button").show();
	});

	$(document).on("click", ".save-button", function () {
	  const updatedTitle = $("#editTitle").val().trim();
	  const updatedContent = $("#editContent").val().trim();
	  const noticeNo = currentNotice.noticeNo;

	  if (!updatedTitle || !updatedContent) {
	    alert("제목과 내용을 모두 입력해주세요.");
	    return;
	  }

	  $.ajax({
	    url: "/PlanIt/admin/notice/update.do",
	    method: "POST",
	    data: {
	      noticeNo: noticeNo,
	      noticeTitle: updatedTitle,
	      noticeContent: updatedContent
	    },
	    success: function () {
	      alert("수정이 완료되었습니다.");
	      $("#noticeModal").fadeOut();
	      loadNoticeList();
	    },
	    error: function () {
	      alert("수정에 실패했습니다.");
	    }
	  });
	});
</script>


<style>
/* 기존 스타일 정의 ... */

/* 컨테이너 스타일은 유지하되, body의 flex 관련 속성 제거 고려 */
.notice-container {
	width: 100%;
	max-width: 1200px;
	background-color: #fff;
	border: 1px solid #e0e0e0;
	border-radius: 8px;
	padding: 30px 40px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
	margin: 20px auto; /* 페이지 내에서 중앙 정렬 */
}

.notice-title {
	padding: 20px;
	font-size: 20px;
	font-weight: bold;
	color: black;
}

/* 테이블 스타일 유지 */
.notice-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 14px;
	border: 1px solid #ddd;
	border-spacing: 0;
	table-layout: fixed; /* 고정 레이아웃 사용 */
	word-wrap: break-word; /* 긴 단어 줄바꿈 (필요시) */
}

.notice-table th, .notice-table td {
	border: 1px solid #e0e0e0;
	padding: 4px 8px;
	text-align: center;
	vertical-align: middle;
	color: #333;
	height: 35px;
	overflow: hidden; /* 내용 넘침 방지 */
	text-overflow: ellipsis; /* 넘치는 텍스트 ... 처리 */
	white-space: nowrap; /* 기본적으로 한 줄로 표시 */
}

.notice-table thead th {
	background-color: #f7f7f2;
	font-weight: 600;
	color: #444;
	white-space: normal; /* 헤더는 줄바꿈 가능하도록 */
}

/* 컬럼 너비 및 정렬 재확인 */
.notice-table .col-no {
	width: 8%;
}

.notice-table .col-category {
	width: 12%;
}

.notice-table .col-title {
	width: auto; /* 자동으로 남은 너비 차지 */
	text-align: left;
	padding-left: 15px;
	white-space: normal; /* 제목은 줄바꿈 허용 */
	overflow: visible; /* 넘침 처리 해제 */
	text-overflow: clip;
}

.notice-table .col-author {
	width: 15%;
} /* 작성자 너비 조정 */
.notice-table .col-date {
	width: 15%;
} /* 작성일 너비 조정 */
.notice-table .col-views {
	width: 10%;
}

/* 제목 링크 스타일 */
.notice-table .col-title a {
	color: #333;
	text-decoration: none;
	display: block; /* 셀 전체를 클릭 영역으로 (선택 사항) */
	width: 100%;
	height: 100%;
}

.notice-table .col-title a:hover {
	text-decoration: underline;
	color: #5a4a3a;
}

/* 버튼 영역 스타일 */
.button-area {
	margin-bottom: 15px; /* 테이블과의 간격 */
	text-align: right;
}

.action-button {
	background-color: #5a4a3a;
	color: white;
	border: none;
	padding: 8px 18px;
	border-radius: 4px;
	cursor: pointer;
	font-size: 13px;
	font-weight: 500;
	text-decoration: none;
	display: inline-block;
	transition: background-color 0.2s ease;
}

.action-button:hover {
	background-color: #483b2e;
}

.noticeList {
	padding: 20px;
	margin-left: 100px;
}

.notice-link {
	color: black;
	text-decoration: none;
}

.modal {
	display: none;
	position: fixed;
	z-index: 9999;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	overflow: auto;
	background-color: rgba(0, 0, 0, 0.5);
}

.modal-content {
	background-color: #fff;
	margin: 6% auto;
	padding: 30px 35px;
	border-radius: 12px;
	width: 50%;
	max-height: 80%;
	overflow-y: auto;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
	font-family: 'Noto Sans KR', sans-serif;
}

.close-button {
	float: right;
	font-size: 24px;
	font-weight: bold;
	cursor: pointer;
	color: #999;
	transition: color 0.2s ease;
}

.close-button:hover {
	color: #000;
}

.modal-content h2 {
	margin-bottom: 10px;
	font-size: 22px;
	font-weight: bold;
	color: #222;
}

.modal-actions {
	text-align: right;
	margin-top: 25px;
}

.modal-button {
	background-color: #5a4a3a;
	color: white;
	border: none;
	padding: 9px 18px;
	margin-left: 8px;
	border-radius: 6px;
	cursor: pointer;
	font-weight: 500;
	font-size: 14px;
	transition: background-color 0.2s ease;
}

.modal-button:hover {
	background-color: #3f352b;
}

.edit-input {
	width: 100%;
	font-size: 16px;
	padding: 10px 12px;
	margin-bottom: 12px;
	border: 1px solid #ccc;
	border-radius: 6px;
}

#modalCategory, #modalDate {
	font-size: 14px;
	color: #777;
	margin-bottom: 5px;
}

#modalContent {
	margin-top: 20px;
	font-size: 15px;
	color: #333;
	line-height: 1.6;
	white-space: pre-line;
	border: 1px solid #eee;
	padding: 15px;
	border-radius: 6px;
	background-color: #fafafa;
}

#editForm {
	margin-top: 15px;
}

.edit-textarea {
	width: 100%;
	height: 180px;
	font-size: 15px;
	padding: 12px;
	resize: vertical;
	border: 1px solid #ccc;
	border-radius: 6px;
}
.공지사항{
	text-align: center;
	font-size: 22px;
	color: black;
	font-weight: bold;
	margin-top: 20px;
}
</style>


<div class="noticeList">
<div class="공지사항">공지사항</div>
	<div class="main-content-area">
		<div class="notice-container">
			<div class="notice-title">공지사항리스트</div>

			<div class="button-area">
				<button type="button" class="action-button"
					onclick="document.getElementById('cb').click();">글쓰기</button>
			</div>

			<table class="notice-table">
				<thead>
					<tr>
						<th class="col-no">No</th>
						<th class="col-category">분류</th>
						<th class="col-title">공지사항 제목</th>
						<th class="col-author">작성자</th>
						<th class="col-date">작성일</th>
						<th class="col-views">조회수</th>
					</tr>
				</thead>
				<tbody class="noticeListTable">

				</tbody>
			</table>



		</div>
	</div>
</div>
<div id="noticeModal" class="modal">
	<div class="modal-content">
		<span class="close-button">&times;</span>

		<!-- 보기용 -->
		<h2 id="modalTitle">제목</h2>
		<p id="modalCategory">분류</p>
		<p id="modalDate">작성일:</p>
		<div id="modalContent" style="margin: 20px 0;">내용</div>

		<!-- 수정용 (처음엔 숨김) -->
		<div id="editForm" style="display: none;">
			제목<input type="text" id="editTitle" class="edit-input"
				placeholder="제목 입력"><br>
			<br> 내용
			<textarea id="editContent" class="edit-textarea" placeholder="내용 입력"></textarea>
		</div>

		<div class="modal-actions">
			<button class="modal-button edit-button">수정</button>
			<button class="modal-button delete-button">삭제</button>
			<button class="modal-button save-button" style="display: none;">저장</button>
			<button class="modal-button cancel-button" style="display: none;">취소</button>
		</div>
	</div>
</div>