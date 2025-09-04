<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script>
allCoupons = []; // 전체 쿠폰 리스트 저장용

function getCouponList() {
$.ajax({
  url: '/PlanIt/admin/couponList.do',
  method: 'POST',
  success: function (res) {
    
    allCoupons = res; // 전역 저장
    renderCoupons(allCoupons); // 초기 전체 출력
  },
  error: function (xhr) {
    alert("안돌아옴: " + xhr.status);
  }
});
};

function renderCoupons(coupons) {
  $('.couponList').empty(); // 기존 목록 초기화

  coupons.forEach((item, i) => {
    let type = item.discountType === 0 ? '금액할인(-)' : '비율할인(%)';
    let stat = item.couponStatus === 0 ? '미게시' : item.couponStatus === 1 ? '게시중' : '신청';

    $('.couponList').append(`
      <tr>
        <td>\${i + 1}</td>
        <td>\${item.couponName}</td>
        <td>\${item.createDate.split(" ")[0]}</td>
        <td>\${item.discountAmount}</td>
        <td>\${item.couponCnt}</td>
        <td>\${type}</td>
        <td>\${stat}</td>
      </tr>
    `);
  });
}

// 필터 변경 이벤트
$('#statusFilter').on('change', function () {
  const selected = $(this).val();

  if (selected === 'all') {
    renderCoupons(allCoupons);
  } else {
    const filtered = allCoupons.filter(c => c.couponStatus == selected);
    renderCoupons(filtered);
  }
});

$(function(){
	
	getCouponList();
	
	
     attachBtn = document.getElementById('attachBtn');
     imageInput = document.getElementById('imageInput');
     imageBox = document.getElementById('imageBox');
     registerBtn = document.querySelector('.register');

    let imageUploaded = false; 

    attachBtn.addEventListener('click', function () {
        imageInput.click();
    });

    imageInput.addEventListener('change', function () {
        const file = imageInput.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function (e) {
                imageBox.style.backgroundImage = `url(\${e.target.result})`;
                imageBox.style.backgroundSize = 'cover';
                imageBox.style.backgroundPosition = 'center';
                imageUploaded = true; 
            };
            reader.readAsDataURL(file);
        }
    });
    
    const discountRadios = document.querySelectorAll('input[name="discount"]');
    const amountBox = document.getElementById('amountBox');
    const percentBox = document.getElementById('percentBox');

    discountRadios.forEach(radio => {
        radio.addEventListener('change', function () {
            if (this.value === '1') { // 비율할인
                amountBox.style.display = 'none';
                percentBox.style.display = 'block';
            } else { // 금액할인
                amountBox.style.display = 'block';
                percentBox.style.display = 'none';
            }
        });
    });
    
    
    registerBtn.addEventListener('click', function (e) {
 
        const discountType = document.querySelector('input[name="discount"]:checked').value;
        const couponName = document.querySelector('input[placeholder="쿠폰명을 입력하세요."]').value.trim();
        discountAmount = "";
        if (discountType === '0') {
            discountAmount = document.querySelector('#amountBox input').value.trim();
        } else {
            discountAmount = document.querySelector('#percentBox input').value.trim();
        }
        const minOrderAmount = document.querySelector('input[placeholder="최소주문금액을 입력하세요."]').value.trim();
        const maxDiscount = document.querySelector('input[placeholder="최대할인금액을 입력하세요."]').value.trim();
        const issueCount = document.querySelector('input[type="number"]').value.trim();
        const startDate = document.querySelectorAll('input[type="date"]')[0].value.trim();
        const endDate = document.querySelectorAll('input[type="date"]')[1].value.trim();
        const imageFile = imageInput.files[0];
		
        if (
            !couponName || !discountAmount || !minOrderAmount ||
            !maxDiscount || !issueCount || !startDate || !endDate || !imageUploaded
        ) {
            e.preventDefault();
            alert("모든 항목을 입력하고 이미지를 첨부해주세요.");
            return false;
        }
        const formData = new FormData();
        formData.append('couponName', couponName);
        formData.append('discountAmount', discountAmount);
        formData.append('minOrderAmount', minOrderAmount);
        formData.append('maxDiscountAmount', maxDiscount);
        formData.append('couponCnt', issueCount);
        formData.append('startDate', startDate);
        formData.append('endDate', endDate);
        formData.append('discountType', discountType);
        formData.append('image', imageFile); 
			
        $.ajax({
            url: '/PlanIt/admin/insertCoupon.do',
            method: 'POST',
            processData: false,
            contentType: false,
            data: formData,
            success: function (res) {
                alert("쿠폰 등록 완료");
                getCouponList();
            },
            error: function (xhr) {
                alert("등록 실패: " + xhr.status);
            }
        });
    });
});
</script>
	<div class="container">
		<h1 class="title">쿠폰</h1>
		<div class="coupon-wrap">
			<div class="coupon-list">
				<h2>쿠폰 리스트</h2>
				<div class="filter-bar">
					<select id="statusFilter">
						<option value="all">전체</option>
						<option value="1">게시중</option>
						<option value="0">미게시</option>
						<option value="2">신청</option>
					</select> <span class="sort">이름 순 ▾</span>
				</div>
				<table>
					<thead>
						<tr>
							<th>번</th>
							<th>쿠폰명</th>
							<th>생성일</th>
							<th>쿠폰 금액</th>
							<th>발급 수</th>
							<th>할인구분</th>
							<th>상태</th>
						</tr>
					</thead>
					<tbody class="couponList">

						<!-- 추가 행 삽입 가능 -->
					</tbody>
				</table>

			</div>

			<div class="coupon-register">
				<h2>쿠폰 등록</h2>
				<div class="image-upload">
					<div class="image-box" id="imageBox"></div>
					<input type="file" id="imageInput" accept="image/*"
						style="display: none;">
					<button class="attach" id="attachBtn">사진 첨부</button>
				</div>
				<div class="form">
					<label>쿠폰명 <input type="text" placeholder="쿠폰명을 입력하세요."></label>
					<label id="amountBox" style="display: none;">할인액 <input type="text" placeholder="할인 금액을 입력하세요."></label>
					<label id="percentBox"> 할인율 (%) <input
						type="text" placeholder="할인 비율을 입력하세요.">
					</label>
					<div class="radio-group">
						<span>할인구분</span>
						<label>
							<input type="radio" name="discount" value="1" checked> 비율할인 %
						</label>
						<label>
							<input type="radio" name="discount" value="0"> 금액할인 -
						</label>
					</div>
					<label>최소주문금액 <input type="text"
						placeholder="최소주문금액을 입력하세요."></label> <label>최대할인금액 <input
						type="text" placeholder="최대할인금액을 입력하세요."></label> <label>발급수량
						<input type="number" value="0">
					</label> <label>사용가능일 <input type="date" value="2025-01-01">
						~ <input type="date" value="2025-01-01">
					</label>
					<button class="register">등록</button>
				</div>
			</div>
		</div>
	</div>
<style>
.sort:hover {
	cursor: pointer;
}

thead {
	background-color: #F5F2EF;
}

tbody {
	background-color: #FCFAF8;
}

body {
	font-family: 'Pretendard', sans-serif;
	background: #f8f4ef;
	margin: 0;
	padding: 40px;
}

.container {
	width: 1200px;
	margin: 0 auto;
}

.title {
	text-align: center;
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 30px;
}

.coupon-wrap {
	display: flex;
	gap: 20px;
}

.coupon-list, .coupon-register {
	background: white;
	padding: 24px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

.coupon-list {
	flex: 2;
}

.coupon-register {
	flex: 1;
}

.filter-bar {
	display: flex;
	justify-content: space-between;
	margin-bottom: 10px;
}

table {
	width: 100%;
	border-collapse: collapse;
	font-size: 14px;
}

table th, table td {
	border: 1px solid #ddd;
	padding: 8px;
	text-align: center;
}

button {
	padding: 8px 16px;
	background: #888;
	color: white;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

.image-upload {
	display: flex;
	flex-direction: column;
	align-items: center;
}

.image-box {
	width: 100%;
	height: 120px;
	background: #F5F2EF;
	margin-bottom: 10px;
}

.attach {
	background: #5e3b36;
}

.form {
	display: flex;
	flex-direction: column;
	gap: 10px;
}

.form input[type="text"], .form input[type="number"], .form input[type="date"]
	{
	width: 100%;
	padding: 6px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

.radio-group {
	display: flex;
	align-items: center;
	gap: 12px;
}

.register {
	background: #5e3b36;
	color: white;
	padding: 10px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	margin-top: 10px;
}
</style>