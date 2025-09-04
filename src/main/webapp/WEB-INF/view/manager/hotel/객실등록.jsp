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
	<link href="<%=path %>/resource/css/manager/객실등록.css" rel="stylesheet">
</head>
<body style="overflow-x: hidden">
	
	<main class="main-content">
	  <form id="roomRegisterForm" enctype="multipart/form-data">
			<h2 class="객실등록">객실 등록</h2>
			<div class="form-container">
	
	      <div class="photo-upload-section">
	        <div class="photo-preview">
	          <button type="button" id="prevBtn">〈</button>
	          <div id="imageContainer"></div>
	          <button type="button" id="nextBtn">〉</button>
	        </div>
	        <div class="photo-counter" id="photoCounter">0 / 0</div>
	        <button type="button" id="uploadBtn" class="upload-btn">사진 첨부</button>
	        <input type="file" id="photoInput" name="photos" multiple hidden>
	      </div>
	
	      <div class="room-info-section">
	        <div class="form-group">
	          <label for="accommodation">숙소</label>
	          <select id="hotelNo" name="hotelNo">
	            <option value="">숙소 선택</option>
	          </select>
	        </div>
	
	        <div class="form-group">
	          <label for="roomName">객실명</label>
	          <input type="text" id="roomName" name="roomName" placeholder="객실명을 입력하세요.">
	        </div>
	
	        <div class="form-group">
	          <label for="standardPeople">기준인원</label>
	          <input type="number" id="standardPeople" name="roomStandard" min="0">
	        </div>
	
	        <div class="form-group">
	          <label for="maxPeople">최대인원</label>
	          <input type="number" id="maxPeople" name="roomMaxnum" min="0">
	        </div>
	
	        <div class="form-group">
	          <label for="bedCount">침대</label>
	          <input type="number" id="bedCount" name="roomBed" min="0">
	        </div>
	
					<div class="form-group">
						<label for="roomPrice">객실 가격</label>
						<input type="number" id="roomPrice" name="roomPrice" min="0">
					</div>
	        <div class="form-group">
	          <label for="extraCharge">1인당 초과금액</label>
	          <input type="number" id="extraCharge" name="roomOvercharge" min="0" step="5000">
	        </div>
	
	        <button type="button" id="submitBtn" class="submit-btn">객실 등록</button>
	      </div>
	      
	    </div>
	  </form>
	</main>
	<button id="auto300">300번대 자동완성</button>
	<button id="auto400">400번대 자동완성</button>
	<button id="auto500">500번대 자동완성</button>
</body>
<script>
const rootPath = "${pageContext.request.contextPath}";
const photoInput = document.getElementById('photoInput');
const uploadBtn = document.getElementById('uploadBtn');
const imageContainer = document.getElementById('imageContainer');
const photoCounter = document.getElementById('photoCounter');
const prevBtn = document.getElementById('prevBtn');
const nextBtn = document.getElementById('nextBtn');
const submitBtn = document.getElementById('submitBtn');

let images = [];
let currentIndex = 0;

// 파일 첨부 버튼 클릭 시 input 클릭
uploadBtn.addEventListener('click', () => {
  photoInput.click();
});

// 파일 선택 시 미리보기 표시
photoInput.addEventListener('change', (e) => {
  const files = Array.from(e.target.files);
  images = files.map(file => URL.createObjectURL(file));
  currentIndex = 0;
  updateImagePreview();
});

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

// 이미지 미리보기 업데이트
function updateImagePreview() {
  imageContainer.innerHTML = '';
  if (images.length > 0) {
    const img = document.createElement('img');
    img.src = images[currentIndex];
    img.classList.add('preview-img');
    imageContainer.appendChild(img);
  }
  photoCounter.textContent = `\${currentIndex + 1} / \${images.length}`;
}

// 입력값 검증
function validateForm() {
  const hotelNo = document.getElementById('hotelNo').value.trim();
  const roomName = document.getElementById('roomName').value.trim();
  const standardPeople = document.getElementById('standardPeople').value.trim();
  const maxPeople = document.getElementById('maxPeople').value.trim();
  const bedCount = document.getElementById('bedCount').value.trim();
	const roomPrice = document.getElementById('roomPrice').value.trim();
  const extraCharge = document.getElementById('extraCharge').value.trim();


  if (!hotelNo || !roomName || !standardPeople || !maxPeople || !bedCount || !roomPrice || !extraCharge || images.length === 0) {
    alert('모든 항목을 입력하고 사진을 첨부해주세요.');
    return false;
  }
  return true;
}

// 숙소정보 서버에서 가져오기
// option요소 만들어서 select 박스안에 append
$.ajax({
	url : `\${rootPath}/manager/findMyHotel.do`,
	method : 'GET',
	success : function(data) {
		console.log(data);	// 테스트
		$.each(data, function(index, item) {
			var option = $(`<option value="\${item.hotelNo}">\${item.hotelName} <br> \${item.hotelAddr1}</option>`);
			$('#hotelNo').append(option);
		});
	},
})

// 등록 버튼 클릭
submitBtn.addEventListener('click', () => {
	if (validateForm()) {
		const roomForm = document.getElementById('roomRegisterForm');
		const formData = new FormData(roomForm);
		/* var hotel = document.getElementById('accommodation');
		console.log(hotel.value); */
		$.ajax({
			url : `\${rootPath}/manager/insertRoom.do`,
			method : 'POST',
			data : formData,
			contentType: false,
			processData: false,
			dataType : 'json',
			success : function(res) {
				if (res.flag == '성공') {
					alert('객실 등록이 완료되었습니다.');
					location.href = `\${rootPath}/manager/mainContent.do?target=객실관리`;
				} else{
					alert('객실 등록에 실패했습니다. 다시 시도해주세요.');
				}
			},
			error : function(xhr, status, error) {
				console.error(xhr.status);
				alert('서버와의 통신에 실패했습니다. 다시 시도해주세요.');
			}
		});// end of ajax

	}
});


$('#auto300').on('click', function(){
	$('#roomName').val('300호 스탠다드');
	$('#standardPeople').val(2);
	$('#maxPeople').val(4);
	$('#bedCount').val(2);
	$('#roomPrice').val(70000);
	$('#extraCharge').val(10000);
})
$('#auto400').on('click', function(){
	$('#roomName').val('400호 디럭스');
	$('#standardPeople').val(2);
	$('#maxPeople').val(4);
	$('#bedCount').val(2);
	$('#roomPrice').val(100000);
	$('#extraCharge').val(10000);
})
$('#auto500').on('click', function(){
	$('#roomName').val('500호 슈페리어');
	$('#standardPeople').val(4);
	$('#maxPeople').val(6);
	$('#bedCount').val(2);
	$('#roomPrice').val(150000);
	$('#extraCharge').val(15000);
})

</script>
</html>