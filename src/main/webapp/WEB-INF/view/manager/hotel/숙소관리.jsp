<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
String path = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet"
	href="<%=path%>/resource/css/manager/AccManage.css">
</head>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<style>
.숙소정보수정 {
	font-weight: bold;
	font-size: 20px;
	color: black;
}

#imgCnt2 {
	color: black;
	font-weight: bold;
}

body {
	font-family: 'Noto Sans KR', sans-serif;
	background-color: #fcf9f4;
}

.main-content {
	padding: 30px;
}

/* 숙소 리스트 컨테이너 */
.accommodation-container {
	display: flex;
	flex-direction: column;
	gap: 20px;
}

/* 숙소 카드 스타일 */
.accommodation-card {
	margin-left: 300px; display : flex;
	justify-content: space-between;
	align-items: center;
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
	padding: 16px 24px;
	transition: transform 0.2s ease;
	height: 150px;
	width: 50%;
	display: flex;
}

.accommodation-card:hover {
	transform: translateY(-4px);
}

.accommodation-image {
	width: 120px;
	height: 80px;
	object-fit: cover;
	border-radius: 8px;
	margin-right: 20px;
}

.accommodation-info {
	flex-grow: 1;
}

.accommodation-name {
	font-size: 20px;
	font-weight: bold;
	margin: 0;
	color: #333;
	cursor: pointer;
}

.accommodation-location, .accommodation-phone {
	font-size: 14px;
	color: #666;
	margin-top: 6px;
}

/* 버튼 영역 */
.accommodation-actions button {
	padding: 8px 12px;
	margin-left: 8px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 14px;
}

.accommodation-actions .detail2 {
	background-color: #a4704e; color : white;
	font-weight: bold;
	color: white;
}

.accommodation-actions .delete2 {
	background-color: #f56c6c;
	color: white;
	font-weight: bold;
}

/* 공통 모달 스타일 */
.modal {
	position: fixed;
	display: none;
	z-index: 1000;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	overflow: auto;
	align-items: center;
	justify-content: center;
	background-color: rgba(0, 0, 0, 0.4);
}

.modal-content {
	background-color: #fff;
	padding: 30px;
	border-radius: 12px;
	width: 50%;
	max-height: 90%;
	overflow-y: auto;
	position: relative;
}

.modal-content.scrollable {
	overflow-y: auto;
}

.modal-header {
	justify-content: space-between;
	align-items: center;
}

.modal-header h2 {
	margin: 0;
}

.modal .close {
	font-size: 24px;
	cursor: pointer;
}

/* 삭제 모달 전용 */
#deleteModal .modal-content {
	width: 400px;
	text-align: center;
}

#deleteModal textarea {
	width: 100%;
	padding: 10px;
	margin-top: 10px;
	resize: none;
	border-radius: 6px;
	border: 1px solid #ccc;
}

#deleteModal button {
	margin-top: 16px;
	padding: 10px 20px;
	background-color: #f56c6c;
	border: none;
	color: white;
	border-radius: 6px;
	cursor: pointer;
}

/* 상세 및 수정 모달 */
.form-grid {
	display: flex;
	gap: 20px;
}

.left-section, .right-section {
	flex: 1;
}

.photo-box {
	position: relative;
	width: 400px;
	height: 300px;
	border: 1px dashed #ccc;
	border-radius: 8px;
	justify-content: center;
	align-items: center;
}

.upload-button {
	margin-top: 5px;
	background-color: #5b8def;
	color: white;
	font-size: 14px; padding : 10px 20px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-weight: bold;
	padding: 10px 20px;
}

.photo-placeholder {
	width: 600px;
	height: 450px;
	justify-content: center;
	align-items: center;
	overflow: hidden;
}

.photo-placeholder img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.photo-nav {
	margin-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.nav-btn {
	padding: 5px 12px;
	background-color: black;
	border: none;
	border-radius: 6px;
	cursor: pointer;
}

.nav-btn:hover {
	background-color: gray;
}

/* read-only 텍스트 */
.read-text {
	padding: 8px 12px;
	background-color: #f5f5f5;
	border-radius: 6px;
	border: 1px solid #ccc;
}

/* 폼 스타일 */
.form-group {
	margin-top: 16px;
}

.form-group label {
	font-weight: bold;
	display: block;
	margin-bottom: 6px;
}

textarea, input[type="text"] {
	width: 100%;
	padding: 10px;
	border: 1px solid #ccc;
	border-radius: 6px;
}

/* 버튼 영역 */
.form-actions {
	display: flex;
	justify-content: flex-end;
	margin-top: 20px;
	gap: 10px;
}

.cancel-btn, .save-btn {
	padding: 10px 20px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-weight: bold;
}

.cancel-btn {
	background-color: #ccc;
}

.save-btn {
	background-color: #5b8def;
	color: white;
}

.hotelMan {
	color: black;
	font-weight: bold;
	padding: 0 680px;
	padding-top: 100px;
	font-size: 20px;
}

</style>
<body style="overflow-x: hidden">
		<div class="hotelMan">나의 숙소리스트</div>
		<main class="main-content">
			<div class="accommodation-container">
				<div id="accList" class="accommodation-list">
					<!-- 숙소 카드들 들어갈 자리 class="accommodation-card"-->
					<!-- 서버 데이터 만큼 반복 -->
				</div>
			</div>

			<!-- 삭제 시 삭제사유를 작성할 모달 -->
			<div class="modal" id="deleteModal">
				<div class="modal-content">
					<input type="hidden" id="delHotelNo" value=""> <span
						id="modalCancel" class="close">&times;</span>
					<h2>숙소 삭제 사유</h2>
					<textarea id="deleteReason" rows="4" cols="50"
						placeholder="삭제사유를 입력해주세요"></textarea>
					<br>
					<h3>유의 사항</h3>
					<p>
						삭제 이전에 예약내역을 다시 확인해주세요.<br> 삭제 사유를 입력하지 않으면 삭제가 불가능합니다.<br>
						삭제하신 숙소는 홈페이지 관리자 측에서 확인 후 영업일 2~3일 이내에 삭제됩니다.
					</p>
					<button id="confirmDelete">삭제</button>
				</div>
			</div>

			<!-- 상세정보 모달 -->
			<div class="modal" id="detailModal">
				<div class="modal-overlay"></div>
				<div class="modal-content scrollable" style="width: 70%;">
					<div class="modal-header">
						<h2>숙소 상세정보</h2>
						<button class="close">&times;</button>
					</div>
					<div class="modal-body">

						<div class="form-grid">
							<div class="left-section">
								<div class="photo-box">
									<div class="photo-placeholder" id="photoPreview">
										<!-- 숙소 사진 미리보기 (여러장일 경우 좌우 이동) -->
									</div>
									<div class="photo-nav">
										<button type="button" class="nav-btn prevBtn" id="prevBtn">&lt;</button>
										<span id="imgCnt">첨부사진 0장</span>
										<button type="button" class="nav-btn nextBtn" id="nextBtn">&gt;</button>
									</div>
								</div>
							</div>

							<div class="right-section">
								<div class="form-group">
									<label>숙소명</label>
									<div class="read-text" id="accName">숙소명 표시</div>
								</div>
								<div class="form-group">
									<label>관리자</label>
									<div class="read-text" id="managerName">관리자명 표시</div>
								</div>
								<div class="form-group">
									<label>주소</label>
									<div class="read-text" id="address">주소 표시</div>
								</div>
								<div class="form-group">
									<label>연락처</label>
									<div class="read-text" id="contact">연락처 표시</div>
								</div>
								<div class="form-group">
									<label>사업자번호</label>
									<div class="read-text" id="businessNumber">사업자번호 표시</div>
								</div>
								<div class="form-group">
									<label>사업자등록증</label> <a href="#" id="bizFile" target="_blank"
										class="file-link">파일 보기</a>
								</div>
							</div>
						</div>

						<div class="form-group">
							<label>설명</label>
							<div class="read-text" id="description">설명 표시</div>
						</div>

						<div class="form-group">
							<label>이용 안내</label>
							<div class="read-text" id="guide">이용 안내 표시</div>
						</div>

						<div class="form-group">
							<label>예약 공지</label>
							<div class="read-text" id="notice">예약 공지 표시</div>
						</div>

					</div>
				</div>
			</div>

			<!-- 정보수정 모달 -->
			<div class="modal" id="editModal">
				<div class="modal-overlay"></div>
				<div class="modal-content scrollable" style="width: 70%;">
					<div class="modal-header">
						<div class="숙소정보수정">숙소 정보 수정</div>
						<button class="close">&times;</button>
					</div>
					<div class="modal-body">
						<form id="editForm" enctype="multipart/form-data">
							<input type="hidden" name="hotelNo">
							<div class="form-grid">
								<div class="left-section">
									<div class="photo-box">
										<div class="photo-placeholder" id="editPhotoPreview">
											<span>숙소 사진</span>
										</div>
										<input id="photoUpload" type="file" name="images"
											style="display: none;" accept="image/*" multiple>
										<button type="button" class="upload-button"
											onclick="document.getElementById('photoUpload').click()">사진
											첨부</button>
										<div class="photo-nav">
											<button type="button" class="nav-btn prevBtn" id="prevBtn2">&lt;</button>
											<span id="imgCnt2">첨부사진 0장</span>
											<button type="button" class="nav-btn nextBtn" id="nextBtn2">&gt;</button>
										</div>
									</div>
								</div>

								<div class="right-section">
									<div class="form-group">
										<label>숙소명</label> <input type="text" name="accName" disabled>
									</div>
									<div class="form-group">
										<label>관리자</label> <input type="text" name="managerName"
											disabled>
									</div>
									<div class="form-group">
										<label>주소</label> <input type="text" name="address" disabled>
									</div>
									<div class="form-group">
										<label>연락처</label> <input type="text" name="contact" disabled>
									</div>
									<div class="form-group">
										<label>사업자번호</label> <input type="text" name="businessNumber"
											disabled>
									</div>
									<div class="form-group">
										<label>사업자등록증 파일</label> <input type="file" name="bizFile"
											accept=".pdf,.jpg,.png">
									</div>
								</div>
							</div>

							<div class="form-group">
								<label>설명</label>
								<textarea name="hotelContent" rows="3"></textarea>
							</div>

							<div class="form-group">
								<label>이용 안내</label>
								<textarea name="hotelNotice" rows="3"></textarea>
							</div>

							<div class="form-group">
								<label>예약 공지</label>
								<textarea name="hotelReserveNotice" rows="3"></textarea>
							</div>

							<div class="form-actions">
								<button type="button" class="cancel-btn">취소하기</button>
								<button id="submit" type="button" class="save-btn">수정
									저장</button>
							</div>

						</form>
					</div>
				</div>
			</div>


		</main>
</body>
<script>
	const filePath = "/upload/";
	var accListBox = document.getElementById('accList');
	
	// 숙소 삭제 모달창 내용 비우고 닫기
	function deleteModalClose(){
		$('#delHotelNo').val('');
		$('#deleteReason').val('');
		$('#deleteModal').hide();
	}

	$.ajax({
		url : `<%=path%>/manager/findMyHotel.do`,
		method : 'GET',
		dataType : 'json',
		success : function(res){
			console.log(res);
			$.each(res, function(i,data){
				var accCard = `<div class="accommodation-card" data-id="\${data.hotelNo}" data-status="\${data.hotelStatus}">
					  <img src="\${filePath}\${data.picUrl.fileSaveName}" alt="숙소 이미지" class="accommodation-image">
					  <div class="accommodation-info">
					    <h2 class="accommodation-name">\${data.hotelName}</h2>
					    <p class="accommodation-location">\${data.hotelAddr1}</p>
					    <p class="accommodation-phone">\${data.hotelPhone}</p>
					  </div>
					  <div class="accommodation-actions">
					    <button class="detail2">수정하기</button>
					    <button class="delete2">삭제</button>
					  </div>
					</div>`;


				$('#accList').append(accCard);
			})// end of forEach
			
		},
		error : function(xhr){
			console.log(xhr.status)
		}
	}); // end of ajax


	// 숙소 삭제 모달창 닫기 버튼 클릭시 창 닫기
	$('#modalCancel').on('click',function(){
		deleteModalClose();
	})


	// 숙소 삭제 버튼 클릭 시 모달 띄우기
	$(document).on('click','.delete2',function(){
		var check = confirm("정말 삭제하시겠습니까");
		if(check){
			
			$('#deleteModal').show().css('display', 'flex');
			var hotelNo = $(this).parents('.accommodation-card').data('id');
			$('#delHotelNo').val(hotelNo);
		}else{
			return false;
		}
	})
	
	var fileRoot = "/upload/";
	// 상세정보 보기 이미지 띄우기
	let currentImageIndex = 0;
  let images = [];
  // 사진 미리보기 및 네비게이션
  // document.getElementById('photoUpload').addEventListener('change', function (event) {
  //   const files = Array.from(event.target.files);
    
  //   // console.log(files); // 테스트용
  //   images = files;
  //   // / 사진 개수 표시
  //   $('#imgCnt').text(`첨부사진 \${files.length}장`);

  //   if (files.length > 0) {
  //     previewImage(0);
  //   } else {
  //     document.getElementById('photoPreviewContainer').innerHTML = '숙소 사진';
  //   }
  // });
  //이미지를 읽어와서 미리보기를 출력 - 상세보기
  function previewImage(index) {
		var file = images[index];
		var imgPath = fileRoot + file.fileSaveName;
		var imgdiv =	`<img src="\${imgPath}" style="width:100%; height:100%; object-fit:cover;" />`;
		$('#photoPreview').html(imgdiv);
    //console.log('previewImage called with index:', index); // 테스트용
    //console.log(images[index]); // 테스트용
  }
  function previewImageEdit(index) {
		console.log(typeof images[0]);
		if(images[0] instanceof File){
			console.log('파일배열 입력됨')
			var reader = new FileReader();
			reader.onload = function(e){
				var imgdiv =	`<img src="\${e.target.result}" style="width:100%; height:100%; object-fit:cover;" />`;
				$('#editPhotoPreview').html(imgdiv);
				currentImageIndex = index;
			}
			reader.readAsDataURL(images[index]);

		} else{
			var file = images[index];
			var imgPath = fileRoot + file.fileSaveName;
			var imgdiv =	`<img src="\${imgPath}" style="width:100%; height:100%; object-fit:cover;" />`;
			$('#editPhotoPreview').html(imgdiv);
		}
    //console.log('previewImage called with index:', index); // 테스트용
    //console.log(images[index]); // 테스트용
  }

  $('.prevBtn').on('click', function () {
    if (images.length > 0) {
      currentImageIndex = (currentImageIndex - 1 + images.length) % images.length;
			//console.log(this.id);
			if(this.id =='prevBtn2'){
				previewImageEdit(currentImageIndex);
			}
			if(this.id =='prevBtn'){
				previewImage(currentImageIndex);
			}
    }
  });

  $('.nextBtn').on('click', function () {
    if (images.length > 0) {
      currentImageIndex = (currentImageIndex + 1) % images.length;
      if(this.id =='nextBtn2'){
				previewImageEdit(currentImageIndex);
			}
			if(this.id =='nextBtn'){
				previewImage(currentImageIndex);
			}
    }
  });



	// 숙소 이름 클릭시 상세정보 모달 띄우기
	$(document).on('click','h2.accommodation-name',function(){
		//console.log($(this));
		// 숙소 상세정보 서버에서 가져오기
		var hotelNo = $(this).parents('.accommodation-card').data('id');
		$.ajax({
			url : '<%=path%>/manager/hotelDetail.do',
			method : 'GET',
			data : {'hotelNo' : hotelNo},
			dataType : 'json',
			success : function(data){
				console.log(data);
				// 가져온 상세정보 띄우기
				$('#accName').text(data.hotelName);
				$('#managerName').text("${company.comName}");
				$('#address').text(data.hotelAddr1); 
				$('#hotelContent').text(data.hotelContent); 
				$('#businessNumber').text(data.hotelBrNo);
				$('#contact').text(data.hotelPhone);
				$('#description').text(data.hotelContent);
				$('#guide').text(data.hotelNotice);
				$('#notice').text(data.hotelReserveNotice);
				$('#imgCnt').text(`첨부사진 \${data.hotelfiles.length}장`);
				// 서버에서 사진 불러와서 배열에 넣기
				images = data.hotelfiles;
				// 첫 사진 띄우기
				previewImage(currentImageIndex);
			},
			error : function(xhr){
				console.log(xhr.status);
			}
		});

		openDetailModal();
	});
	// 숙소 수정버튼 클릭시 수정하기 모달 띄우기
	$(document).on('click','.detail2',function(){
		//console.log($(this));
		// 숙소 상세정보 서버에서 가져오기
		var hotelNo = $(this).parents('.accommodation-card').data('id');
		$.ajax({
			url : '<%=path%>/manager/hotelDetail.do',
			method : 'GET',
			data : {'hotelNo' : hotelNo},
			dataType : 'json',
			success : function(data){
				console.log(data);
				// 가져온 상세정보 띄우기
				$('input:hidden[name=hotelNo]').val(data.hotelNo);
				$('input:text[name="accName"]').val(data.hotelName);
				$('input:text[name="managerName"]').val("${company.comName}");
				$('input:text[name="address"]').val(data.hotelAddr1);
				$('input:text[name="contact"]').val(data.hotelPhone);
				$('input:text[name="businessNumber"]').val(data.hotelBrNo);
				$('textarea[name="hotelContent"]').val(data.hotelContent);
				$('textarea[name="hotelNotice"]').val(data.hotelNotice);
				$('textarea[name="hotelReserveNotice"]').val(data.hotelReserveNotice);

				$('#imgCnt2').text(`첨부사진 \${data.hotelfiles.length}장`);
				// 서버에서 사진 불러와서 배열에 넣기
				images = data.hotelfiles;
				// 첫 사진 띄우기
				previewImageEdit(currentImageIndex);
			},
			error : function(xhr){
				console.log(xhr.status);
			}
		});

		openEditModal();
	});
	
	$(document).on('click','#confirmDelete',function(){
		var hotelNo = $('#delHotelNo').val();
		var reason = $('#deleteReason').val();
		console.log(reason); // 테스트
		if(reason == ""){
			alert("삭제 사유를 입력해주세요.");
			return false;
		}
		$.ajax({
			url : `<%=path%>/manager/deleteHotel.do`,
			method : 'POST',
			data : {
				'hotelNo' : hotelNo,
				'reason' : reason
			},
			dataType : 'json',
			success : function(res){
				console.log(res);
				if(res.flag == "성공"){
					alert('삭제 신청 완료되었습니다');
					deleteModalClose();
				} else{
					alert('삭제 신청 실패하였습니다. 다시 시도해주세요');
				}
				
			},
			error : function(xhr){
				alert('삭제 신청 실패하였습니다. 다시 시도해주세요');
				console.log(xhr.status)
			}
		})// end of ajax
	})
	
	// 수정 닫기 버튼 클릭시 내용 비우고 모달창 닫기
	$('#editModal .close').on('click',function(){
		var form = document.getElementById('editForm');
		form.reset();
		images = [];
		currentImageIndex = 0;
		$('#editModal').hide();
	})
	// 상세 닫기 버튼 클릭시 내용 비우고 모달창 닫기
	$('#detailModal .close').on('click',function(){
		images = [];
		currentImageIndex = 0;
		$('#detailModal').hide();
	})


// 상세정보 모달 열기
function openDetailModal() {
	$('#detailModal').show().css('display', 'flex');
}

// 수정 모달 열기
function openEditModal() {
	$('#editModal').show().css('display', 'flex');
}

// 숙소 수정에서 사진 첨부 시 미리보기
$('#photoUpload').on('change',function(e){
	var preview = document.getElementById('editPhotoPreview');
	var newImgs = Array.from(e.target.files);
	// 이미지 리딩
	images = newImgs;
	
	var file = images[0];
	$('#imgCnt2').text(`첨부사진 \${newImgs.length}장`);

    if (newImgs.length > 0) {
      previewImageEdit(0);
    } else {
      document.getElementById('editPhotoPreview').innerHTML = '숙소 사진';
    }
});

// 수정 취소하기 버튼 클릭시
$('.cancel-btn').on('click', function(){
	var form = document.getElementById('editForm');
	form.reset();
	images = [];
	currentImageIndex = 0;
	$('#editModal').hide();
})

$('#submit').on('click', function(){
	var check = confirm('수정하시겠습니까');
	if(!check) return false;

	var form = document.getElementById('editForm');
	var formData = new FormData(form);

	$.ajax({
		url : '<%=path%>/manager/updateHotel.do',
		method : 'POST',
		data : formData,
		contentType : false,
		processData : false,
		dataType : 'json',
		success : function(res){
			if(res.flag=='성공'){
				alert('수정이 완료되었습니다');
				location.href = '<%=path%>/manager/mainContent.do?target=숙소관리'
			}else{
				alert('수정 실패했습니다. 다시 확인해주세요.');
			}
		},
		error : function(xhr){
			console.log(xhr.status);
			alert('수정 실패했습니다. 다시 확인해주세요.');
		}
	})

})
</script>
</html>