<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<link rel="stylesheet" href="/PlanIt/resource/css/member/mypage/reviewDetails.css">
<div class="pagetitle">
  <h2>내가 작성한 후기</h2>
  <hr />
</div>
    
<div class="review-list-container">

  <!-- 후기가 없을 때 -->
  <div id="noReviewsMessage" class="no-reviews" style="display: none;">
    <p>작성한 후기가 없습니다.</p>
    <button id="goWriteBtn">리뷰 작성하러 가기</button>
  </div>

  <!-- 후기 목록 -->
  <div id="reviewCardList" class="review-card-list">
    <!-- 후기 카드들 (JS로 동적 생성 가능) -->
    <!-- <div class="review-card" onclick="openReviewModal()">
      <img src="/PlanIt/resource/images/member/mypage/review1.jpg" alt="후기 이미지" class="review-image">
      <div class="review-info">
        <h3 class="trip-title">제주도 힐링 여행</h3>
        <p class="trip-location">여행지: 제주</p>
        <p class="review-title">너무 좋았던 제주도 여행 후기</p>
      </div>
    </div> -->


  </div>

  
  <!-- 후기 상세 모달 -->
<div class="modal-overlay" id="reviewModal" style="display: none;">
  <div class="review-modal">
    <button class="close-btn" onclick="closeReviewModal()">&times;</button>

    <div class="review-header-modal">
      <h2 class="review-title-modal">제주도 힐링 여행 후기</h2>
    </div>
    
    <div class="review-meta">
      <span class="trip-location-modal">여행지: 제주</span>
      <span class="rating">⭐ 4.5</span>
      <span class="view-count-modal">조회수 123</span>
    </div>

    <div class="review-images">
      <img src="" alt="후기 이미지 1" onerror="this.src='resource/img/no-picture.jpg'" id="reviewImg1"/>
      <img src="" alt="후기 이미지 2" onerror="this.src='resource/img/no-picture.jpg'" id="reviewImg2"/>
      <img src="" alt="후기 이미지 3" onerror="this.src='resource/img/no-picture.jpg'" id="reviewImg3"/>
    </div>

    <div class="review-plan-modal">
      <a href="planDetail.html" target="_blank">제주도 힐링 여행 플랜</a>
    </div>

    <div class="review-content-modal">
      <p>
        제주도에서 맛있는 것도 많이 먹고 힐링하고 왔어요! 다음에 또 가고 싶네요.
      </p>
    </div>

    <!-- <div class="review-comments">
      <h4>댓글</h4>
      <ul class="comment-list">
        <li>좋은 후기 감사합니다!</li>
        <li>저도 다음에 가봐야겠어요~</li>
      </ul>
    </div> -->
  </div>
</div>
<!-- 후기 상세 모달 끝 -->

<script>
  var hasReviews = false; // false면 후기 없음 메시지 표시
  var reviewList = []; // 후기 목록을 저장할 배열

  // 페이지 로드 시 후기 목록 불러오기
  $.ajax({
    url: '/PlanIt/mypage/getReviews', // 후기 목록을 가져오는 API URL
    type: 'GET',
    dataType: 'json',
    success: function(data){
      console.log(data); // 서버에서 받은 데이터 확인
      reviewList = data; // 받은 데이터를 reviewList에 저장
      if(reviewList.length == 0){
        hasReviews = false; // 후기 없음
      } else {
        hasReviews = true; // 후기 있음
      }
      // 후기 없을 때 처리용
      document.getElementById('noReviewsMessage').style.display = hasReviews ? 'none' : 'block';
      document.getElementById('reviewCardList').style.display = hasReviews ? 'flex' : 'none';
      // 후기 카드 생성
      $.each(reviewList, function(i, review){
        var planTitle = review.planVo.planName;
        if(planTitle=='' || planTitle ==null){
          planTitle = '일정 제목 없음'; // 제목이 없을 경우 기본값 설정
        }
        var reviewCard = `
          <div class="review-card" onclick="openReviewModal(\${i})">
            <img src="/upload/\${review.reviewImgs[0].fileSaveName}" alt="후기 이미지" class="reviewcardimg">
            <div class="review-info">
              <h3 class="trip-title">\${planTitle}</h3>
              <p class="trip-location">여행지: \${review.planVo.regionName}</p>
              <p class="review-title">\${review.reviewTitle}</p>
            </div>
          </div>
        `;
        $('#reviewCardList').append(reviewCard); // 후기 카드 추가
      });
    },
    error: function(xhr){
      console.log(xhr.status);
    }
  })


  

  // 모달 열기
  function openReviewModal(idx) {
    // 내용 만들기
    var review = reviewList[idx]; // 선택한 후기 정보
    var reviewTitle = review.reviewTitle; // 후기 제목
    if(reviewTitle == null || reviewTitle == '') {
      reviewTitle = '제목 없음'; // 제목이 없을 경우 기본값 설정
    }

    var reviewRegion = review.planVo.regionName; // 여행지
    var planNo = review.planVo.planNo; // 여행 플랜 번호
    var reviewContent = review.reviewContent; // 후기 내용
    var reviewPlan = review.planVo.planName; // 여행 플랜 제목
    var reviewImages = review.reviewImgs; // 후기 이미지 배열
    var reviewScore = review.reviewScore; // 별점
    var reviewCnt = review.reviewCnt;// 조회수

    // 모달에 내용 채우기
    $('.review-title-modal').text(reviewTitle); // 후기 제목
    $('.trip-location-modal').text('여행지: ' + reviewRegion); // 여행지
    $('.review-plan-modal a').attr('href', '/PlanIt/itinerary.do?planNo=' + planNo); // 여행 플랜 링크
    $('.review-plan-modal a').text(reviewPlan); // 여행 플랜 제목
    $('.review-content-modal p').text(reviewContent); // 후기 내용
    $('.rating').text('⭐ ' + reviewScore); // 별점
    $('.view-count-modal').text('조회수 ' + reviewCnt); // 조회수
    // 후기 이미지 비우기
    for(var i= 1; i <=3 ; i++){
      $('#reviewImg' + i).attr('src', ''); // 이미지 비우기
    }

    // 후기 이미지 변경
    for (var i = 0; i < reviewImages.length; i++) {
      $('#reviewImg' + (i + 1)).attr('src', '/upload/' + reviewImages[i].fileSaveName); // 이미지 경로 설정
    }

    // 모달 열기
    document.getElementById('reviewModal').style.display = 'flex';
  }

  // 모달 닫기
  function closeReviewModal() {
    document.getElementById('reviewModal').style.display = 'none';
  }

  // 리뷰 작성하러 가기 버튼 → 기존 사이드바 버튼 클릭 유도
  document.getElementById('goWriteBtn').addEventListener('click', () => {
    document.querySelector('[data-tab="writeReview"]').click(); // 예: 사이드바 버튼에 data-tab 속성 부여해둔 경우
  });
</script>
