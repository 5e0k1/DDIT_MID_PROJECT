<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<link rel="stylesheet"
	href="/PlanIt/resource/css/public/slick.css" />
<link rel="stylesheet"
	href="/PlanIt/resource/css/public/slick-theme.css" />
<script src="/PlanIt/resource/js/jquery-3.7.1.js"></script>
<script src="/PlanIt/resource/slick/slick.min.js"></script>
<script>
function getHotelReviewsList() {
  $.ajax({
    url: '/PlanIt/admin/HotelReviewsList.do',
    method: 'POST',
    success: function (res) {
      

      $tbody = $('.addTbody');
      $tbody.empty(); // 기존 내용 비우기

       reviewList = res.hotelReviewList;

      if (Array.isArray(reviewList)) {
        reviewList.forEach((review, i) => {
           userId = res["userId" + i];
           userName = res["userName" + i];
           hotelName = res["hotelName" + i];
           chkInDate = res["chkInDate" + i] || res["chkInDate"];
           paymentNo = review.paymentNo;
           reviewRate = review.reviewRate;
           reviewDate = review.reviewDate?.substring(0, 10);
           reviewStatus = review.reviewStatus === 1 ? "정상" : "삭제";
           statusClass = reviewStatus === "정상" ? "status-normal" : "status-request";

           tr = `
            <tr>
              <td>\${i + 1}</td>
              <td>\${hotelName}</td>
              <td>\${userName}</td>
              <td>\${userId}</td>
              <td>\${chkInDate?.substring(0, 10)}</td>
              <td>\${paymentNo}</td>
              <td>\${reviewRate}</td>
              <td>\${reviewDate}</td>
              <td class="\${statusClass}">\${reviewStatus}</td>
              <td><button class="detail-btn" data-review-id="\${review.reviewNo}">상세보기</button></td>
            </tr>
          `;
          $tbody.append(tr);
        });
      }

     
    },
    error: function (xhr) {
      alert("불러오기 실패: " + xhr.status);
    }
  });
}



$(function() {
	  getHotelReviewsList();

	  // "상세보기" 버튼 클릭 시 모달 열기
	  $(document).on('click','.detail-btn', function() {
	     reviewId = $(this).data('review-id');
	    fetchReviewDetails(reviewId);
	  });

	  // 모달 닫기 버튼 클릭 시 모달 닫기
	  $('.close-btn').on('click', function() {
	    $('#reviewModal').hide();
	  });

	  // 모달 외부 클릭 시 모달 닫기
	  $(window).on('click', function(event) {
	    if ($(event.target).is('#reviewModal')) {
	      $('#reviewModal').hide();
	    }
	  });
	});

	// 리뷰 상세 정보 가져오기
	function fetchReviewDetails(reviewId) {
  $.ajax({
    url: '/PlanIt/admin/HotelReviewDetails.do',
    method: 'POST',
    data: { reviewId: reviewId },
    dataType: 'json',
    success: function(res) {
       review = res.reviewList?.[0];
       room = res.roomDetail?.[0];
		imgPath = "/upload/"+res.fileSaveName0;
      	
		 $('#reviewModal').data('review-id', reviewId);
		
		$('.slider-track').append(`<img class="roomImg" alt="" src="\${imgPath}">`);
      
      if (review && room) {
        // 텍스트 정보 채우기
        $('#roomName').text(room.roomName);
        $('#bedCount').text(room.roomBed || '-');
        $('#roomStatus').text(review.reviewStatus === 1 ? '게시' : '삭제');
        $('#roomStandard').text(room.roomStandard);
        $('#roomMax').text(room.roomMaxnum);
        $('#roomExtraPrice').text(room.roomOvercharge?.toLocaleString() + '원');
        $('#reviewRate').text(review.reviewRate);

        $('#useDate').text(review.reviewDate?.substring(0, 10));
        $('#userId').text(res.userId || '-');
        $('#userName').text(res.userName || '-');
        $('#personnel').text(room.roomStandard || '-');
        $('#paymentNo').text(review.paymentNo);
        $('#star').text(review.reviewRate);
        $('#reviewContent').text(review.reviewContent);

        

        // 모달 열기
        $('#reviewModal').show();
      } else {
        alert("리뷰 정보를 불러오지 못했습니다.");
      }
    },
    error: function(xhr) {
      alert('상세 정보를 불러오는데 실패했습니다: ' + xhr.status);
    }
  });
}
	
	
	
	$('.btn-delete').on('click', function() {
		   reviewId = $('#reviewModal').data('review-id');  // 모달에서 리뷰 ID 가져오기
		  
		  $.ajax({
		    url: '/PlanIt/admin/DeleteReview.do',  // 삭제 요청 URL
		    method: 'POST',
		    data: { reviewId: reviewId },
		    success: function(res) {
		      if (res.success) {
		        alert("삭제가 완료되었습니다.");
		        $('#reviewModal').hide();  // 모달 닫기
		        getHotelReviewsList();  // 리뷰 목록 다시 불러오기
		      } else {
		        alert("삭제 실패: " + res.message);
		      }
		    },
		    error: function(xhr) {
		      alert("삭제 중 오류가 발생했습니다: " + xhr.status);
		    }
		  });
		});
	$('.btn-update').on('click', function() {
		   reviewId = $('#reviewModal').data('review-id');  // 모달에서 리뷰 ID 가져오기
		  
		  $.ajax({
		    url: '/PlanIt/admin/UpdateReview.do',  // 삭제 요청 URL
		    method: 'POST',
		    data: { reviewId: reviewId },
		    success: function(res) {
		      if (res.success) {
		        alert("게시가 완료되었습니다.");
		        $('#reviewModal').hide();  // 모달 닫기
		        getHotelReviewsList();  // 리뷰 목록 다시 불러오기
		      } else {
		        alert("게시 실패: " + res.message);
		      }
		    },
		    error: function(xhr) {
		      alert("게시 중 오류가 발생했습니다: " + xhr.status);
		    }
		  });
		});
	
</script>
	<h1 class="title">숙소 후기 관리</h1>
	<div class="review-wrapper">
<!-- 		<div class="container"> -->
			<p class="숙소후기리스트">숙소 후기 리스트</p>
			<table>
				<thead>
					<tr>
						<th>번</th>
						<th>숙소명</th>
						<th>작성자</th>
						<th>회원 아이디</th>
						<th>이용 날짜</th>
						<th>결제번호</th>
						<th>별점</th>
						<th>작성일</th>
						<th>상태</th>
						<th>상세보기</th>
					</tr>
				</thead>
				<tbody class="addTbody">
					<!-- 동적으로 채워짐 -->
				</tbody>
			</table>
		</div>
<!-- 	</div> -->

	<div id="reviewModal" class="modal">
		<div class="modal-content">
			<span class="close-btn">&times;</span>
<!-- 			<div class="container"> -->
				<h2 class="title">후기 상세</h2>

				<div class="room-info-box">
					<div class="room-slider">
						<div class="slider-track" id="sliderTrack">
							<!-- JS에서 img 태그 삽입 예정 -->

						</div>

					</div>
					<div class="room-info">
						<div class="info-grid">
							<div class="bold">객실명</div>
							<div id="roomName">-</div>
							<div class="bold">침대</div>
							<div id="bedCount">-</div>
							<div class="bold">상태</div>
							<div id="roomStatus">-</div>
							<div class="bold">기준인원</div>
							<div id="roomStandard">-</div>
							<div class="bold">최대인원</div>
							<div id="roomMax">-</div>
							<div class="bold">초과금액</div>
							<div id="roomExtraPrice">-</div>
							<div class="bold">평점</div>
							<div id="reviewRate">-</div>
						</div>
					</div>
				</div>

				<div class="review-section">
					<h3>객실 후기</h3>
					<table class="review-table">
						<tr>
							<th>이용 날짜</th>
							<td id="useDate">-</td>
							<th>고객 아이디</th>
							<td id="userId">-</td>
							<th>인원</th>
							<td id="personnel">-</td>
						</tr>
						<tr>
							<th>예약번호</th>
							<td id="paymentNo">-</td>
							<th>고객명</th>
							<td id="userName">-</td>
							<th>별점</th>
							<td id="star">-</td>
						</tr>
					</table>
					<div class="review-content" id="reviewContent">-</div>
				</div>

				<div class="button-wrap">
					<button class="btn-delete">삭제</button>
					<button class="btn-update">게시</button>
				</div>
			</div>
		</div>
<!-- 	</div> -->
<style>

.status-request {
	font-weight: bold;
	color: red;
}
.bold {
	font-weight: bold;
}

.roomImg {
	margin-top: 30px; position : absolute;
	width: 300px;
	height: auto;
	position: absolute;
	border-radius: 3px;
}

.modal {
	display: none;
	position: fixed;
	z-index: 9999;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.6);
	padding-top: 80px;
	overflow: auto;
}

.modal-content {
	margin: auto;
	background-color: #fff;
	border-radius: 12px;
	width: 90%;
	max-width: 1000px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
	position: relative;
	padding: 30px;
}

.close-btn {
	position: absolute;
	top: 20px;
	right: 30px;
	font-size: 28px;
	font-weight: bold;
	color: #aaa;
	cursor: pointer;
}

.close-btn:hover {
	color: black;
}

.container {
	font-family: 'Noto Sans KR', sans-serif;
}

.title {
	text-align: center;
	font-size: 24px;
	margin-bottom: 30px;
	color: black;
}

.room-info-box {
	display: flex;
	gap: 20px;
	border: 1px solid #ccc;
	border-radius: 10px;
	padding: 20px;
	margin-bottom: 30px;
}

.room-photo img {
	width: 250px;
	height: 170px;
	object-fit: cover;
	border-radius: 8px;
}

.room-info {
	flex-grow: 1;
	margin-left: 350px;
}

.info-grid {
	display: grid;
	grid-template-columns: 100px 1fr;
	row-gap: 10px;
	column-gap: 20px;
	font-size: 16px;
}

.review-section h3 {
	font-size: 18px;
	margin-bottom: 10px;
}

.review-table {
	width: 100%;
	border-collapse: collapse;
	background: #f4f4f4;
	margin-bottom: 10px;
	font-size: 15px;
}

.review-table th, .review-table td {
	border: 1px solid #d2d2d2;
	padding: 10px;
	text-align: left;
}

.review-content {
	width: 95%;
	min-height: 120px;
	padding: 15px;
	background: #fdf9f4;
	border: 1px solid #ccc;
	font-size: 15px;
	border-radius: 6px;
	white-space: pre-wrap;
}

.button-wrap {
	display: flex;
	justify-content: space-between;
	margin-top: 20px;
}

.btn-back, .btn-delete, .btn-update{
	padding: 8px 16px;
	border-radius: 6px;
	border: none;
	cursor: pointer;
	font-size: 15px;
}

.btn-update{
	font-weight: bold;
	background-color: #5c3d32;
	color: white;
}
.btn-back {
	background-color: #a6a6a6;
	color: white;
}

.btn-delete {
	background-color: #ef9a9a;
	color: white;
}

/* 기존 스타일 */
tbody {
	background-color: #FCFAF8;
}

.숙소후기리스트 {
	font-weight: bold;
	font-size: 20px;
}

.container {
	background-color: white;
}

body {
	background: #fffaf5;
	padding-top: 20px;
}


.review-wrapper {
	font-size: 14px;
	font-family: 'Noto Sans KR', sans-serif;
	background-color: white;
	width: 80%;
	margin: 30px auto;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 0 6px rgba(0, 0, 0, 0.1);
}

.title {
	text-align: center;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 30px;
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

.review-wrapper th {
	background-color: #f2eeeb;
	color: #5c4a42;
}

.review-wrapper .status-normal {
	color: #444;
}

.review-wrapper .status-request {
	color: #e17272;
	font-weight: bold;
	border: 2px solid #e17272;
	border-radius: 4px;
	padding: 4px;
	background-color: #fff0f0;
}

.review-wrapper .detail-btn {
	background-color: #5c3d32;
	color: #fff;
	border: none;
	padding: 5px 10px;
	font-size: 12px;
	border-radius: 4px;
	cursor: pointer;
	transition: background-color 0.2s;
}

.review-wrapper .detail-btn:hover {
	background-color: #7a5040;
}
</style>
