<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	String path = request.getContextPath();
%>  
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
	<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<link rel="stylesheet" href="<%= path%>/resource/css/manager/roomManage.css">
</head>
<body style="overflow-x: hidden">
	
	<main class="main-content">
		<div class="boxIn">
		<div class="객실관리">나의 객실리스트</div>
	 	<div class="content-header">
		  <div class="select-wrap">
		  <div class="숙소선택"></div>
		    <select id="accommodationSelect">
		    	
		      <option value="" style="color:gray;">나의 숙소 선택</option>
		      <!-- 서버에서 옵션 추가 예정 -->
		    </select>
		  </div>
		  <div class="sort-wrap">
		    <select id="sortSelect">
		      <option value="ROOM_NO">등록일 순</option>
		      <option value="ROOM_NAME">호실명 순</option>
		      <option value="ROOM_PRICE">가격 순</option>
		    </select>
		  </div>
		</div>
		
		<div id="room-list" class="room-list">
		  <!-- 객실 카드 예시 (서버 데이터로 반복 렌더링 예정) -->
		 <!-- 
		 <div class="room-card">
		    <div class="room-image">
		      <img src="https://via.placeholder.com/150" alt="객실 사진">
		    </div>
		    <div class="room-info">
		      <div class="room-title">□□□ 호텔 201호</div>
		      <div class="room-detail">기준인원: 4명 / 최대인원: 8명</div>
		      <div class="room-detail">침대: 2개 / 초과 인원 당 금액: 20,000원</div>
		      <div class="room-detail">평점: 5.0 ★★★★★</div>
		      <div class="room-status">상태: 정상운영</div>
		    </div>
		    <div class="room-buttons">
		      <button class="btn-view">상세보기</button>
		      <button class="btn-delete">삭제</button>
		    </div>
		  </div>
		 -->
		  <!-- 반복 카드 추가 -->
    	</div>
    	</div>
	</main>
	
		<!-- 모달 배경 -->
	<div class="modal-overlay" id="roomDetailModal" style="display: none;">
	  <div class="modal-content">
	    <h2 class="modal-title">객실 상세</h2>
	
	    <div class="modal-body">
			<form id="roomDetailForm" enctype="multipart/form-data">
				<input type="hidden" name="roomNo" id="roomNo" value="" />
	      <div class="room-detail-top">
					<!-- 사진 여러장 보기 작성된 코드에서 따옵시다 -->
	        <!-- <div class="room-image-preview" id="roomImagePreview">
	          <img src="" alt="객실사진">
						<input type="file" id="roomImage" accept="image/*" style="display: none;">
	          <button id="btn-upload-photo" class="btn-upload-photo">사진 변경</button>
	        </div> -->
					<div class="room-image-preview" id="roomImagePreview">
						<div class="photo-preview">
							<button type="button" id="prevBtn">〈</button>
							<div id="imageContainer"></div>
							<button type="button" id="nextBtn">〉</button>
						</div>
						<div class="photo-counter" id="photoCounter">0 / 0</div>
						<button type="button" id="uploadBtn" class="upload-btn">사진 첨부</button>
						<input type="file" id="photoInput" name="roomImgs" multiple hidden>
					</div>
	
	        <div class="room-detail-info">
	          <div class="info-row">
	            <label>객실명</label>
	            <input type="text" id="roomName" name="roomName" />
	          </div>
	
	          <div class="info-row">
	            <label>침대 수</label>
	            <input type="number" id="bedCount" name="roomBed" min="0" />
	          </div>
	
	          <div class="info-row">
	            <label>객실 가격</label>
	            <input type="number" id="roomPrice" name="roomPrice" min="0" step="5000"/>
	          </div>
	
						<div class="info-row">
							<label>초과 인원당 금액</label>
							<input type="number" id="extraCharge" name="roomOvercharge" min="0" step="5000"/>
						</div>

	          <div class="info-row">
	            <label>기준인원</label>
	            <input type="number" id="standardCapacity" name="roomStandard" min="1" />
	          </div>
	
	          <div class="info-row">
	            <label>최대인원</label>
	            <input type="number" id="maxCapacity" name="roomMaxnum" min="1" />
	          </div>
	
	
	        </div>
	      </div>
			</form>
	
	      <h3 class="section-title">객실 후기</h3>
	      <div class="review-table">
	        <table>
	          <thead>
	            <tr>
	              <th>번호</th>
	              <th>이용날짜</th>
	              <th>고객아이디</th>
	              <th>고객명</th>
	              <th>예약번호</th>
	              <th>인원</th>
	              <th>별점</th>
	              <th>후기내용</th>
	              <th>삭제</th>
	            </tr>
	          </thead>
	          <tbody>
	            <!-- 후기 데이터 들어갈 자리 -->
	          </tbody>
	        </table>
	      </div>
	    </div>
	
	    <div class="modal-footer">
	      <button class="btn-back">뒤로가기</button>
	      <button class="btn-save">정보수정</button>
	    </div>
	  </div>
	</div>
</body>
<script>
	let images = [];
	let currentIndex = 0;
	const prevBtn = document.getElementById('prevBtn');
	const nextBtn = document.getElementById('nextBtn');
	const photoCounter = document.getElementById('photoCounter');
	const imageContainer = document.getElementById('imageContainer');
	const photoInput = document.getElementById('photoInput');
	const filePath = "/upload/"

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

// 파일 선택 시 미리보기 표시
photoInput.addEventListener('change', (e) => {
  const files = Array.from(e.target.files);
	console.log(files);
  images = files;
	console.log(images);
  currentIndex = 0;
  updateImagePreview();
});

//**** 사진 슬라이드 ****/
function updateImagePreview() {
  imageContainer.innerHTML = '';
  if (images.length > 0) {
		if(images[0] instanceof File){

    var img = document.createElement('img');
    img.src = URL.createObjectURL(images[currentIndex]);
    img.classList.add('preview-img');
    imageContainer.appendChild(img);
		photoCounter.textContent = `\${currentIndex + 1} / \${images.length}`;
  }else{
		var img = document.createElement('img');
		img.src = filePath + images[currentIndex].fileSaveName;
		img.classList.add('preview-img');
		imageContainer.appendChild(img);
		photoCounter.textContent = `\${currentIndex + 1} / \${images.length}`;
	}
	}else{
		photoCounter.textContent = `0 / 0`;
	}
}


	// 숙소 정보 불러와서 select에 옵션태그 넣어주기
$.ajax({
	url : '<%= path%>/manager/findMyHotel.do',
	method : 'GET',
	dataType : 'json',
	success : function(data){
		//console.log(data);
		$.each(data,function(i,hotel){
			var optionTag = `<option value="\${hotel.hotelNo}" data->\${hotel.hotelName}</option>`;
			$('#accommodationSelect').append(optionTag);
		})
	},
	error : function(xhr){
		console.log(xhr.status);
	}
	
})

// 정렬 버튼에 change 이벤트 주고 객실 정보 찍어내는 함수 호출하기
$('#sortSelect').on('click', function(){
	changeHotel();
})


// select태그에 change 이벤트 주고 객실 정보 찍어내는 함수 호출하기
$('#accommodationSelect').on('click', function(){
	changeHotel();
})

// 선택된 숙소에 맞게 메인영역에 객실 정보 찍어내기
function changeHotel(){
	var hotelNo = document.getElementById('accommodationSelect').value;
	var sortValue = document.getElementById('sortSelect').value;
	if(hotelNo != null && hotelNo !=''){
		$.ajax({
			url : '<%= path%>/manager/selectRoom.do',
			data : {hotelNo : hotelNo, sortValue : sortValue},
			method : 'GET',
			dataType : 'json',
			success : function(data){
				//console.log(data);
				$('#room-list').empty();
				if(data.length >0){
					$.each(data, function(i, room){
						console.log(room);
						var roomCard = `<div class="room-card" data-room-no="\${room.roomNo}">
															<div class="room-image">
																<img src="/upload/\${room.roomFiles[0].fileSaveName}" alt="객실 사진">
															</div>
															<div class="room-info">
																<div class="room-title">\${room.roomName}</div>
																<div class="room-detail">가격 : \${room.roomPrice.toLocaleString()}원</div>
																<div class="room-detail">기준인원: \${room.roomStandard}명 / 최대인원: \${room.roomMaxnum}명</div>
																<div class="room-detail">침대: \${room.roomBed}개 / 초과 인원 당 금액: \${room.roomOvercharge.toLocaleString()}원</div>
																<div class="room-detail">평점: 5.0 ★★★★★</div>
															</div>
															<div class="room-buttons">
																<button class="btn-view">상세보기</button>
																<button class="btn-delete">삭제</button>
															</div>
														</div>`;
						$('#room-list').append(roomCard);
					})
				}else{
					$('#room-list').append('<p>객실 정보가 없습니다. 객실을 추가해주세요.</p>');
				}
			},
			error : function(xhr){
				console.log(xhr.status);
			}
		})
	}
}

// 삭제 버튼 클릭 시 객실 삭제
$(document).on('click', '.btn-delete', function(){
	var check = confirm('정말 삭제하시겠습니까?');
	if(!check){
		return false;
	}
	var roomNo = $(this).parents('.room-card').data('room-no');
	$.ajax({
		url : '<%= path%>/manager/deleteRoom.do',
		data : {"roomNo" : roomNo},
		method : 'POST',
		dataType : 'json',
		success : function(res){
			if(res.flag == '성공'){
				alert('객실 삭제 완료!');
				changeHotel();
			}else{
				alert('객실 삭제 실패!');
			}
		},
		error : function(xhr){
			console.log(xhr.status);
			alert('객실 삭제 실패!');
		}
	})
})

// 상세보기 버튼 클릭 시 모달 띄우기
$(document).on('click', '.btn-view', function(){
	$.ajax({
		url : '<%= path%>/manager/selectRoomDetail.do',
		data : {roomNo : $(this).parents('.room-card').data('room-no')},
		method : 'GET',
		dataType : 'json',
		success : function(data){
			console.log(data);
			// 모달에 데이터 넣기
			$('#roomName').val(data.roomName);
			$('#bedCount').val(data.roomBed);
			$('#roomPrice').val(data.roomPrice);
			$('#standardCapacity').val(data.roomStandard);
			$('#maxCapacity').val(data.roomMaxnum);
			$('#extraCharge').val(data.roomOvercharge);
			$('#roomNo').val(data.roomNo);
			// 사진 데이터 넣기
			images = data.roomFiles;
			currentIndex = 0;
  		updateImagePreview();
			// 모달 오픈
			openModal();
		},
		error : function(xhr){
			console.log(xhr.status);
		}
	})
	// openModal();
})

// 사진 변경 버튼 클릭 시 사진 업로드
$('#uploadBtn').on('click', function(){
		$('#photoInput').click();
	})


	// 모달 닫기 버튼 클릭 시 내용 비우고 모달 닫기
	$('.btn-back').on('click', function(){
		var formTag = document.getElementById('roomDetailForm');
		formTag.reset();
		$('#roomDetailModal').hide();
	})

	// 객실 정보 수정 버튼 클릭 시 처리
	$('.btn-save').on('click', function(){
		var check = confirm('객실 정보를 수정하시겠습니까?');
		if(!check){
			return false;
		}
		var formTag = document.getElementById('roomDetailForm');
		$.ajax({
			url : '<%= path%>/manager/updateRoom.do',
			data : new FormData(formTag),
			processData : false,
			contentType : false,
			method : 'POST',
			dataType : 'json',
			success : function(res){
				if(res.flag == '성공'){
					alert('객실 정보 수정 완료!');
					closeModal();
					changeHotel();
				}else{
					alert('객실 정보 수정 실패!');
				}
			},
			error : function(xhr){
				console.log(xhr.status);
				alert('객실 정보 수정 실패!');
			}
		})
	})

	// 모달 열고 닫는 함수
	function openModal() {
		$('#roomDetailModal').show();
	}
	function closeModal() {
		$('#roomDetailModal').hide();
	}

	
</script>
</html>