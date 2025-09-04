<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- <link rel="stylesheet" href="/PlanIt/resource/css/member/mypage/coupon.css">     -->
<div class="coupon-container">
  <h2 class="coupon-title">내 쿠폰</h2>

  <div class="coupon-tabs">
    <button class="tab-button active" data-target="available">보유 쿠폰</button>
    <button class="tab-button" data-target="used">사용 완료 쿠폰</button>
  </div>

  <div class="coupon-list" id="available">
    <!-- 예시 쿠폰 -->
  </div>

  <div class="coupon-list hidden" id="used">
    <!-- 예시 사용 완료 쿠폰 -->
  </div>



<script>
  $(function () {
    $('.tab-button').on('click', function () {
      const target = $(this).data('target');

      $('.tab-button').removeClass('active');
      $(this).addClass('active');

      $('.coupon-list').addClass('hidden');
      $('#' + target).removeClass('hidden');
    });
  });

  $.ajax({
    url: '/PlanIt/mypage/getCouponList.do',
    type: 'GET',
    dataType: 'json',
    success: function (data) {
      console.log(data);
      if(data.length == 0){
        $('#available').html('<p>쿠폰이 없습니다.</p>');
        $('#used').html('<p>쿠폰이 없습니다.</p>');
        return;
      }else{
        $('#available').empty();
        $('#used').empty();
      }

      $.each(data, function (index, coupon) {
        // 사용가능한 쿠폰인지 아닌지 비교해서 append할 곳을 결정
        // 0: 사용가능, 1: 사용완료
        if(coupon.couponUseStatus == 0){
          var couponCard = `
            <div class="coupon-card available">
              <div class="coupon-image-wrapper">
                <img src="/upload/\${coupon.couponVo.fileSaveName}" alt="\${coupon.couponVo.couponName}" class="coupon-image">
              </div>
              <div class="coupon-info">
                <h3 class="coupon-name">\${coupon.couponVo.couponName}</h3>
                <p class="coupon-desc">할인종류 : 정액할인</p>
                <p class="coupon-desc">최소주문금액 \${coupon.couponVo.couponOrderMin.toLocaleString()} 원</p>
                <p class="coupon-date">유효기간: \${coupon.couponVo.endDate}</p>
              </div>
            </div>`;
          $('#available').append(couponCard);
        }else{
          var couponCard = `
            <div class="coupon-card used">
              <div class="coupon-image-wrapper">
                <img src="/upload/\${coupon.couponVo.fileSaveName}" alt="\${coupon.couponVo.couponName}" class="coupon-image">
              </div>
              <div class="coupon-info">
                <h3 class="coupon-name">\${coupon.couponVo.couponName}</h3>
                <p class="coupon-desc">할인종류 : 정액할인</p>
                <p class="coupon-desc">최소주문금액 \${coupon.couponVo.couponOrderMin.toLocaleString()} 원</p>
                <p class="coupon-date">유효기간: \${coupon.couponVo.endDate}</p>
              </div>
            </div>`;
          $('#used').append(couponCard);
        }

      });
		},
		error : function(xhr) {
			console.log('Error: ' + xhr.status + ' ' + xhr.statusText);
		}
	});
</script>
<style>
body {
  background-color: #F3F6FB;
  font-family: 'Noto Sans KR', sans-serif;
}

.coupon-container {
  background-color: #ffffff;
  border-radius: 16px;
  padding: 40px;
  max-width: 900px;
  margin: 40px auto;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
}

.coupon-title {
  font-size: 24px;
  font-weight: 700;
  margin-bottom: 30px;
  color: #153D8A;
  border-left: 4px solid #4A66FF;
  padding-left: 12px;
}

.coupon-tabs {
  display: flex;
  gap: 14px;
  margin-bottom: 25px;
}

.tab-button {
  padding: 10px 20px;
  background-color: #E6ECF5;
  border: none;
  font-weight: 600;
  font-size: 15px;
  border-radius: 20px;
  cursor: pointer;
  color: #153D8A;
  transition: all 0.2s ease;
}

.tab-button.active {
  background-color: #153D8A;
  color: white;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.coupon-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.coupon-card {
  display: flex;
  gap: 20px;
  padding: 20px;
  border-radius: 12px;
  border: 2px solid #DCE3F0;
  background-color: #FAFAFA;
  align-items: center;
  transition: all 0.3s ease;
}

.coupon-card:hover {
  background-color: #f0f7ff;
  border-color: #153D8A;
}

.coupon-card.available {
  border-left: 6px solid #4A66FF;
}

.coupon-card.used {
  border-left: 6px solid #AAB3C8;
  background-color: #f2f4f7;
  opacity: 0.8;
}

.coupon-image-wrapper {
  flex-shrink: 0;
  width: 180px;
  aspect-ratio: 3 / 1;
  overflow: hidden;
  border-radius: 8px;
  background-color: #F0F0F0;
  border: 1px solid #C4C4C4;
}

.coupon-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.coupon-info {
  flex-grow: 1;
}

.coupon-info h3 {
  margin: 0 0 6px;
  font-size: 18px;
  font-weight: 700;
  color: #153D8A;
}

.coupon-desc,
.coupon-date {
  margin: 3px 0;
  color: #555;
  font-size: 14px;
}

.hidden {
  display: none;
}


</style>