<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<link rel="stylesheet" href="/PlanIt/resource/css/member/mypage/hotel.css">

<div class = "asd">
	<div class="main-container">
	    <div class="panel reservation-panel">
	        <h2>숙소 예약 내역</h2>
	        <div id="reservation-panel" class="panelarea scroll-area">

	        </div> 
	    </div>
	
	    <div class="divider"></div>
	
	    <div class="panel cart-panel">
	        <h2>장바구니</h2>
	        <div id="cart-panel" class="panelarea scroll-area">

	        </div> 
	
	        <div class="total-fixed">
	            <span>합계 : <strong id="total-price">0원</strong></span>
	                <button type="button" id="payBtn" class="btn">결제</button>
	        </div>
	    </div>
	</div>
</div>

<!-- 장바구니 상세 모달 -->
<div id="detailModal" class="modal-overlay">
  <div class="modal-content">
    <span class="modal-close">&times;</span>
    <div class="modal-body">
      <!-- 여기서 상세 정보 표시 -->
			<div class="photo-preview">
				<button type="button" id="prevBtn">&lt;</button>
				<div id="imageContainer"></div>
				<button type="button" id="nextBtn">&gt;</button>
			</div>
			<div class="photo-counter" id="photoCounter">0 / 0</div>
      <div class="modal-info">
        <!-- <h2>호텔 이름</h2>
        <p><strong>체크인:</strong> 2025-04-30</p>
        <p><strong>체크아웃:</strong> 2025-05-02</p>
        <p><strong>객실명:</strong> 펜트하우스 VIP</p>
        <p><strong>1박 요금:</strong> 600,000원</p>
        <p>예약 상태: 결제 완료</p> -->
      </div>
    </div>
  </div>
</div>

<!-- 결제창 모달 -->
<div id="paymentModal" class="modal modal-overlay">
  <div class="modal-content">
    <h2 class="modal-title">결제하기</h2>
    <div class="card-info">
      <!-- JS에서 동적으로 장바구니 정보 삽입 예정 -->
    </div>
    <div class="payment-section">

      <label for="couponSelect"><strong>쿠폰 선택:</strong></label>
      <select id="couponSelect">
        <!-- JS로 옵션 추가 -->
      </select>

      <p id="myPoint"><strong>보유 포인트:</strong> <span id="userPoint">0</span> P</p>
      <p id="totalPay"><strong>최종 결제 금액:</strong> <span id="finalAmount">0</span> 원</p>

      <div class="modal-buttons">
        <button id="confirmPayment">결제하기</button>
        <button id="cancelPayment">취소</button>
      </div>
    </div>
  </div>
</div>


<script>
console.log('숙소예약페이지');
	var filePath = '/upload/';
	var cartList = [];
	var reserveList = [];
	var prevBtn = document.getElementById('prevBtn');
	var nextBtn = document.getElementById('nextBtn');
	var photoCounter = document.getElementById('photoCounter');
	var imageContainer = document.getElementById('imageContainer');
	var images = [];
	var currentIndex = 0;
	var totalPrice = 0;

	// 장바구니 정보 불러오기
	$.ajax({
		url : '/PlanIt/mypage/reservationCart.do',
		method : 'GET',
		dataType : 'json',
		success : function(data){
			console.log(data);//테스트
			cartList = data.cartList;
			reserveList = data.reserveList;

			// 장바구니
			if(cartList.length >0){
				
				$.each(cartList,function(i, cart){
					var date = new Date(cart.reserveChkin.slice(0,10));
					var endDate = new Date(date);
					endDate.setDate(endDate.getDate() + cart.reserveQty);
					var peopleCount = cart.reservePerson;
					var peopleMax = cart.roomVo.roomStandard;
					var overpeople = peopleCount-peopleMax;
					var days = cart.reserveQty;

					var roomPrice = cart.roomVo.roomPrice;
					
					var payment = roomPrice*days;
					var roomOvercharge = cart.roomVo.roomOvercharge;
					if(overpeople>0){
						payment = payment + roomOvercharge*overpeople; 
					}
					totalPrice += payment;

					var cartCard = `<div class="card cart" data-cartIdx="\${i}" data-price="\${payment}" data-reserveChkin="\${cart.reserveChkin}" data-reserveNo="\${cart.reserveNo}" data-room-no="\${cart.roomNo}">
														<img src="\${filePath}\${cart.hotelVo.picUrl.fileSaveName}" alt="숙소 이미지" class="card-img">
														<div class="card-info">
																<div class="card-date">\${date.toLocaleDateString()} ~ \${endDate.toLocaleDateString()}</div>
																<div class="card-title">숙소 : \${cart.hotelVo.hotelName}</div>
																<div class="card-room">객실 : \${cart.roomVo.roomName}</div>
																<div class="card-price">1박 \${cart.roomVo.roomPrice.toLocaleString()}원</div>
														</div>
														<button type="button" class="btn" onclick="removeCart(this)">취소</button>
												</div>`;
					$('#cart-panel').append(cartCard);
					$('#total-price').text(totalPrice.toLocaleString());
				})
			}
			// 결제완료 예약내역
			if(reserveList.length >0){
				$.each(reserveList,function(i, cart){
					var date = new Date(cart.reserveChkin.slice(0,10));
					var endDate = new Date(date);
					endDate.setDate(endDate.getDate() + cart.reserveQty);
					var peopleCount = cart.reservePerson;
					var peopleMax = cart.roomVo.roomStandard;
					var overpeople = peopleCount-peopleMax;
					var days = cart.reserveQty;

					var roomPrice = cart.roomVo.roomPrice;
					
					var payment = roomPrice*days;
					var roomOvercharge = cart.roomVo.roomOvercharge;
					if(overpeople>0){
						payment = payment + roomOvercharge*overpeople; 
					}
					

					var reserveCard = `<div class="card reserve" data-cartIdx="\${i}" data-price="\${payment}" data-reserveChkin="\${cart.reserveChkin}" data-reserveNo="\${cart.reserveNo}" data-room-no="\${cart.roomNo}">
														<img src="\${filePath}\${cart.hotelVo.picUrl.fileSaveName}" alt="숙소 이미지" class="card-img">
														<div class="card-info">
																<div class="card-date">\${date.toLocaleDateString()} ~ \${endDate.toLocaleDateString()}</div>
																<div class="card-title">숙소 : \${cart.hotelVo.hotelName}</div>
																<div class="card-room">객실 : \${cart.roomVo.roomName}</div>
																<div class="card-price">1박 \${cart.roomVo.roomPrice.toLocaleString()}원</div>
														</div>
												</div>`;
					
					$('#reservation-panel').append(reserveCard);
				})
			}
		},
		error : function(xhr){
			console.log(xhr.status);
		}
	})	// end of ajax;

	function removeCart(btn){
		event.stopPropagation();
		var reallyCancel = confirm('정말로 삭제하시겠습니까');
		if(!reallyCancel) return;
		var cart = $(btn).parents('.cart') // remove예정
		var reserveChkin = cart.data('reservechkin');
		var reserveNo = cart.data('reserveno');
		var roomNo = cart.data('room-no');
		console.log(reserveChkin);
		console.log(reserveNo);
		console.log(roomNo);
		$.ajax({
			url : '/PlanIt/mypage/removeCart.do',
			method : 'POST',
			data : {reserveChkin : reserveChkin, reserveNo : reserveNo, roomNo : roomNo},
			dataType : 'json',
			success : function(res){
				if(res.flag == '성공'){
					cart.remove();
					totalPrice -= cart.data('price');

					$('#total-price').text(totalPrice.toLocaleString());
					alert('삭제되었습니다.')
				}else{
					alert('삭제 실패! 다시 확인해주세요.')
				}
			},
			error : function(xhr){
				alert('삭제 실패! 다시 확인해주세요.')
				console.log(xhr.status);
			}
		})
		
	}
	

function updateImagePreview() {
  imageContainer.innerHTML = '';
	if(images.length > 0){
		var img = document.createElement('img');
		img.src = filePath + images[currentIndex].fileSaveName;
		img.classList.add('preview-img');
		imageContainer.appendChild(img);
		photoCounter.textContent = `\${currentIndex + 1} / \${images.length}`;
	} else {
		photoCounter.textContent = `0 / 0`;
	}
}

	// 이전 버튼
prevBtn.addEventListener('click', () => {
  if (images.length > 0) {
    currentIndex = (currentIndex - 1 + images.length) % images.length;
    updateImagePreview();
  }
});

// 다음 버튼
nextBtn.addEventListener('click', () => {
  if (images.length > 0) {
    currentIndex = (currentIndex + 1) % images.length;
    updateImagePreview();
  }
});

	// 상세 모달 열기
	$(document).on('click', '.card', function(){
		$.ajax({
			url : '/PlanIt/mypage/selectRoomDetail.do',
			method : 'GET',
			data : {"roomNo" : $(this).closest('.card').data('room-no')},
			dataType : 'json',
			success : function(data){
				console.log(data);
				images = data.roomFiles;
				updateImagePreview();
			},
			error : function(xhr){
				console.log(xhr.status);
			}
		})

		// 모달 내용 설정
		//console.log(cartList);
		console.log(reserveList);
		var card = $(this).closest('.card');
		var idx = card.data('cartidx');
		console.log(idx);
		if(card.hasClass('reserve')){
			var item = reserveList[idx];
			var info = `
				  <h2 class="modal-title">\${item.hotelVo.hotelName}</h2>
					<p><strong>주소:</strong> \${item.hotelVo.hotelAddr1}</p>
					<p><strong>연락처:</strong> \${item.hotelVo.hotelPhone}</p>
					<p><a href="https://place.map.kakao.com/\${item.hotelVo.placeNo}" target="_blank">상세보기</a></p>
					<hr />
					<h4>객실 정보</h4>
					<p><strong>객실명:</strong> \${item.roomVo.roomName}</p>
					<p><strong>가격:</strong> \${item.roomVo.roomPrice.toLocaleString()}원</p>
					<p><strong>기준인원/최대인원:</strong> \${item.roomVo.roomStandard} / \${item.roomVo.roomMaxnum}</p>
					<hr />
					<h4>예약 정보</h4>
					<p><strong>체크인 날짜:</strong> \${item.reserveChkin.slice(0,10)}</p>
					<p><strong>숙박일 수:</strong> \${item.reserveQty}박</p>
					<p><strong>예약 인원:</strong> \${item.reservePerson}명</p>
			`;
			$('.modal-info').html(info);


		}else if(card.hasClass('cart')){
			var item = cartList[idx];
			var info = `
				  <h2 class="modal-title">\${item.hotelVo.hotelName}</h2>
					<p><strong>주소:</strong> \${item.hotelVo.hotelAddr1}</p>
					<p><strong>연락처:</strong> \${item.hotelVo.hotelPhone}</p>
					<p><a href="https://place.map.kakao.com/\${item.hotelVo.placeNo}" target="_blank">상세보기</a></p>
					<hr />
					<h4>객실 정보</h4>
					<p><strong>객실명:</strong> \${item.roomVo.roomName}</p>
					<p><strong>가격:</strong> \${item.roomVo.roomPrice.toLocaleString()}원</p>
					<p><strong>기준인원/최대인원:</strong> \${item.roomVo.roomStandard} / \${item.roomVo.roomMaxnum}</p>
					<hr />
					<h4>예약 정보</h4>
					<p><strong>체크인 날짜:</strong> \${item.reserveChkin.slice(0,10)}</p>
					<p><strong>숙박일 수:</strong> \${item.reserveQty}박</p>
					<p><strong>예약 인원:</strong> \${item.reservePerson}명</p>
			`;
			$('.modal-info').html(info);
		}

		// 모달 열기
		$('#detailModal').show().css('display', 'flex');
	})

	// 상세 모달 내용 비우기
	function clearModalContent() {
		images = [];
		currentIndex = 0;
		updateImagePreview();
		$('.modal-info').empty();
		photoCounter.textContent = '0 / 0';
	}

	$(document).on('click', '.modal-close', function(){
		$('.modal-overlay').hide();
		clearModalContent();
	})

	// ESC 키로 모달 닫기
	$(document).on('keydown', function(e) {
		if (e.key === 'Escape') {
			$('.modal-overlay').hide();
			clearModalContent();
			$('#paymentModal').hide();
			clearPaymentModalContent();
		}
	})
	// 바깥 영역 클릭 시 모달 닫기
	$(document).on('click', '.modal-overlay', function(e) {
		if ($(e.target).is('.modal-overlay')) {
			$('.modal-overlay').hide();
			clearModalContent();
			$('#paymentModal').hide();
			clearPaymentModalContent();
		}
	})

	// 결제 모달 열기
	$(document).on('click', '#payBtn', function(){
		// 결제 모달 내용 채우기

			// 쿠폰 불러오기
		$.ajax({
			url : '/PlanIt/mypage/getMyCoupon.do',
			method : 'GET',
			dataType : 'json',
			success : function(data){
				//console.log(data);
				$('#couponSelect').append(`<option value="">쿠폰을 선택하세요</option>`);
				$.each(data, function(i, item){
					var optionTag = `<option value="\${item.userCouponId}" data-discount-type="\${item.couponVo.discountType}"
																 data-discount-amt="\${item.couponVo.discountAmount}" data-discount-max="\${item.couponVo.discountMax}" data-order-min="couponOrderMin" >
																 \${item.couponVo.couponName}</option>`;
					$('#couponSelect').append(optionTag);
				})
			},
			error : function(xhr){
				console.log(xhr.status);
			}
		})// end of ajax
		// 보유 포인트 세션에서 꺼내기
		var userPoint = `<strong>보유 포인트:</strong> <span id="userPoint">${userVo.userPoint}</span> P`;
		$('#myPoint').html(userPoint);
		// 결제할 금액
		$('#finalAmount').text(totalPrice.toLocaleString());
		// 결제 내용 요약
			//장바구니카드에 있는 요소에서 값 꺼내오기
		var cartCard = $('#cart-panel .cart');
		//console.log(cartCard);
		//console.log(cartList);
		$.each(cartCard, function(i, cart){
			var idx= $(cart).data('cartidx');
			//console.log(idx);
			var item = cartList[idx];

			var reserveNo = `<h4><strong>예약번호:</strong> <span id="reserveNo">\${item.reserveNo}</span></h4>`;
			$('#paymentModal .card-info').append(reserveNo);
			var summary = `
      <div class="summary-box">
        <p><strong>숙소:</strong> \${item.hotelVo.hotelName}</p>
        <p><strong>주소:</strong> \${item.hotelVo.hotelAddr1}</p>
				<p><strong>연락처:</strong> \${item.hotelVo.hotelPhone}</p>
        <hr />
				<p><strong>객실명:</strong> \${item.roomVo.roomName}</p>
        <p><strong>객실 가격:</strong> \${item.roomVo.roomPrice}원</p>
        <hr />
        <p><strong>체크인:</strong> \${item.reserveChkin}</p>
        <p><strong>숙박일 수:</strong> \${item.reserveQty}박</p>
        <p><strong>예약 인원:</strong> \${item.reservePerson}명</p>
      </div>
    `;
			$('#paymentModal .card-info').append(summary);
		})
		
		// 쿠폰 선택 시 finalAmount 변경
		$(document).on('change', '#couponSelect', function(){
			var selectedOption = $(this).find('option:selected');
			// 선택된 쿠폰이 없을 때
			if(selectedOption.val() == ""){
				$('#finalAmount').text(totalPrice.toLocaleString());
				return;
			}
			var discountType = selectedOption.data('discount-type');
			console.log(discountType);
			var discountAmt = selectedOption.data('discount-amt');
			var discountMax = selectedOption.data('discount-max');
			var orderMin = selectedOption.data('order-min');
			var finalAmount = totalPrice;
			var discountRateAmount = 0;

			// 쿠폰 선택 후 최소금액 충족이 안되었을 경우
			if(totalPrice < orderMin){
				alert('최소 결제 금액이 충족되지 않았습니다.');
				$('#couponSelect').first().prop('selected', true);
				$('#finalAmount').text(totalPrice.toLocaleString());
			return;
			}

			if(discountType == 1){
				// 쿠폰 종류가 비율 할인 일 경우 (discountType == 1)
				discountRateAmount = Math.floor(totalPrice * (discountAmt / 100));
			}else if(discountType == 0){
				// 쿠폰 종류가 금액 할인 일 경우 (discountType == 0)
				finalAmount -= discountAmt;
			}

			// 쿠폰선택 후 결제 금액이 0원 이하일 경우
			if(finalAmount < 0) finalAmount = 0;

			if(discountRateAmount > discountMax){
				finalAmount -= discountMax;
			} else{
				finalAmount -= discountRateAmount;
			}

			$('#finalAmount').text(finalAmount.toLocaleString());
		})


		$('#paymentModal').show().css('display', 'flex');
	})
	function clearPaymentModalContent(){
		$('#paymentModal .card-info').empty();
		$('#couponSelect').empty();
		$('#finalAmount').text('0원');
	}

	// 결제 모달 닫기
	$(document).on('click', '#cancelPayment', function(){
		// 결제 모달 비우기
		clearPaymentModalContent();
		$('#paymentModal').hide();
	})

	$(document).on('click', '#confirmPayment', function(){
		var reserveNo = $('#reserveNo').text();
		var couponId = $('#couponSelect').val();
		var finalAmount = $('#finalAmount').text().replace(/,/g, '');
		var totalPrice = $('#total-price').text().replace(/,/g, '');
		var userPoint = $('#userPoint').text().replace(/,/g, '');
		// 결제금액이 userPoint보다 클 경우 결제 불가
		if(parseInt(finalAmount) > parseInt(userPoint)){
			alert('보유 포인트가 부족합니다.');
			return;
		}

		var data = {
			reserveNo : reserveNo,
		 	payAmount : totalPrice,
		 	payDiscount : finalAmount
		};
		if (couponId != '' && couponId != null){
			data.userCouponId = couponId;
		}
		console.log(data);
		

		$.ajax({
			url : '/PlanIt/mypage/insertPayment.do',
			method : 'POST',
			data : data,
			dataType : 'json',
			success : function(res){
				if(res.flag == '성공'){
					alert('결제 완료');
					// 결제 완료 후 장바구니 비우기
					//$('#cart-panel').empty();
					$('#total-price').text('0원');
					$('.cart').appendTo('#reservation-panel').removeClass('cart').addClass('reserve');
					// 결제 완료 후 예약내역 불러오기
					//$('#reservation-panel').empty();

					
					/* $.each(cartList, function(i, item){
						var date = new Date(item.reserveChkin.slice(0,10));
						var endDate = new Date(date);
						endDate.setDate(endDate.getDate() + item.reserveQty);
						var reserveCard = `<div class="card reserve" data-cartIdx="\${i}" data-price="\${item.roomVo.roomPrice}" data-reserveChkin="\${item.reserveChkin}" data-reserveNo="\${item.reserveNo}" data-room-no="\${item.roomNo}">
														<img src="\${filePath}\${item.hotelVo.picUrl.fileSaveName}" alt="숙소 이미지" class="card-img">
														<div class="card-info">
																<div class="card-date">\${date.toLocaleDateString()} ~ \${endDate.toLocaleDateString()}</div>
																<div class="card-title">숙소 : \${item.hotelVo.hotelName}</div>
																<div class="card-room">객실 : \${item.roomVo.roomName}</div>

																<div class="card-price">가격 : \${item.roomVo.roomPrice.toLocaleString()}원</div>
																</div>
															</div>
														</div>
														`;
					$('#reservation-panel').append(reserveCard);
				})// end of each */

				$('#paymentModal .card-info').empty();
				$('#couponSelect').empty();
				$('#paymentModal').hide();
			}else{
					alert('결제 실패');
				}
			},
			error : function(xhr){
				alert('결제 실패');
				console.log(xhr.status);
			}
		});


	})
</script>