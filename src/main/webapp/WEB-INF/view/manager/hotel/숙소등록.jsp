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
<link href="<%=path %>/resource/css/manager/숙소등록.css" rel="stylesheet">
<style>

</style>
	<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<style>
body {
  font-family: 'Noto Sans KR', sans-serif;
  background-color: #fcf9f4;
  
}

.main-content {
  padding: 20px;
  width: 1000px;
  background-color: 
}

.page-title {
   font-size: 20px;
  margin-bottom: 20px;
  font-weight: bold;
}

.form-box {
  background-color: #fff;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
  padding: 20px;
  border-radius: 12px;
}

.photo-info-section {
  display: flex;
  gap: 30px;
  margin-bottom: 30px;
}

.photo-box {
  flex: 1;
  text-align: center;
}

.photo-placeholder {
  width: 100%;
  height: 180px;
  background-color: #f0f0f0;
  border: 2px dashed #ccc;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #777;
  font-size: 16px;
  overflow: hidden;
}

.photo-nav {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin: 15px 0;
}

.nav-btn {
  background-color: #e0e0e0;
  border: none;
  border-radius: 50%;
  font-weight: bold;
  cursor: pointer;
  width: 28px;
  height: 28px;
  font-size: 14px;
}

.upload-button {
  background-color: #005bea;
  color: white;
  padding: 6px 10px;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  margin-top: 10px;
}

.info-box {
  flex: 2;
}

.info-box table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0 15px;
}

.info-box td {
  padding: 5px 10px;
}

.info-box input[type="text"],
.address-search input {
  width: 100%;
  padding: 8px 12px;
  border: 1px solid #ccc;
  border-radius: 8px;
  box-sizing: border-box;
}

.zip-btn,
.file-upload-btn {
  margin-top: 5px;
  background-color: #444;
  color: white;
  padding: 7px 14px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}

.zip-btn {
	width: 100px;
}
.textarea-section {
  margin-bottom: 10px;
}

.textarea-section label {
  display: block;
  font-weight: bold;
  margin-bottom: 6px;
  margin-top: 6px;  
}

.textarea-section textarea {
  width: 100%;
  height: 100px;
  padding: 10px 14px;
  border-radius: 8px;
  border: 1px solid #ccc;
  resize: vertical;
  font-size: 14px;
}

.button-box {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
}

.cancel-btn,
.submit-btn {
  padding: 10px 20px;
  border-radius: 8px;
  font-weight: bold;
  border: none;
  cursor: pointer;
}

.cancel-btn {
  background-color: #bbb;
  color: white;
}

.submit-btn {
  background-color: #007bff;
  color: white;
}

/* 모달 스타일 */
.modal {
  display: none;
  position: fixed;
  z-index: 999;
  left: 0;
  top: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.4);
  backdrop-filter: blur(3px);
}

.modal-content {
  background-color: #fff;
  margin: 10% auto;
  padding: 30px;
  border-radius: 12px;
  width: 400px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.25);
  position: relative;
}

.modal-content h3 {
  margin-top: 0;
}

.modal-content .close {
  position: absolute;
  top: 15px;
  right: 20px;
  font-size: 22px;
  cursor: pointer;
}

.modal-content input {
  width: calc(100% - 90px);
  padding: 8px;
  border-radius: 6px;
  border: 1px solid #ccc;
}

.modal-content button {
  margin-left: 10px;
  padding: 8px 12px;
  border: none;
  background-color: #007bff;
  color: white;
  border-radius: 6px;
}

.result-list {
  list-style: none;
  padding: 0;
  margin-top: 15px;
  max-height: 200px;
  overflow-y: auto;
}

.result-list li {
  padding: 10px;
  border-bottom: 1px solid #ddd;
  cursor: pointer;
}

.result-list li:hover {
  background-color: #f5f5f5;
}
.upload-button,
.zip-btn,
.file-upload-btn,
.modal-content button {
  padding: 6px 12px;
  font-size: 14px;
  border-radius: 6px;
}
.info-box input[type="text"],
.address-search input,
.modal-content input {
  padding: 6px 10px;
  font-size: 14px;
  border-radius: 6px;
}

.textarea-section textarea {
  height: 80px;
  padding: 8px 10px;
  font-size: 13px;
}
.button-box .cancel-btn,
.button-box .submit-btn {
  padding: 8px 16px;
  font-size: 14px;
}
</style>
</head>
<body style="overflow-x: hidden">
	
	<div class="main-content">
	    <h2 class="page-title">숙소 등록</h2>

  <form class="form-box" id="accommodationForm">
    <input type="hidden" name="comNo" value="${company.comNo}"/> <!-- 관리자 번호 -->
    <input type="hidden" name="placeNo" id="placeNo"> <!-- 장소 번호-->

    <div class="photo-info-section">
	      <div class="photo-box">
	        <div class="photo-placeholder" id="photoPreviewContainer">
	          숙소 사진
	        </div>
	        <div class="photo-nav">
	          <button type="button" class="nav-btn" id="prevBtn">&lt;</button>
            <span id="imgCnt">첨부사진 0장</span>
	          <button type="button" class="nav-btn" id="nextBtn">&gt;</button>
	        </div>
	        <button type="button" class="upload-button" onclick="document.getElementById('photoUpload').click()">사진 첨부</button>
	        <input type="file" id="photoUpload" name="photos" accept="image/*" multiple style="display:none" />
	      </div>
	
	      <div class="info-box">
	        <table>
	          <tr>
	            <td>숙소명</td>
	            <td><input type="text" id="hotelName" name="hotelName" placeholder="숙소명 입력" /></td>
	          </tr>
            <tr>
              <td>관리자</td>
	            <td><input type="text" readonly value="${company.comName}"/></td>
            </tr>
	          <tr>
	            <td>주소</td>
	            <td colspan="3">
	              <div class="address-search">
	                <input type="text" id="locationSearchInput" name="hotelAddr1" readonly placeholder="주소를 선택하세요" />
	                <button type="button" class="zip-btn" onclick="openLocationModal()">장소검색</button>
	              </div>
	            </td>
	          </tr>
	          <tr>
	            <td>연락처</td>
	            <td colspan="3"><input type="text" id="hotelContact" name="hotelPhone" placeholder="연락처 입력" /></td>
	          </tr>
            <tr>
              <td>사업자번호</td>
              <td colspan="3"><input type="text" name="hotelBrNo" id="hotelBrNo" placeholder="사업자번호 입력"></td>
            </tr>
	          <tr>
	            <td>파일 첨부</td>
	            <td colspan="3">
	              <button type="button" class="file-upload-btn" onclick="document.getElementById('businessFile').click()">사업자 등록증 첨부</button>
	              <input type="file" id="businessFile" name="businessFile" accept=".pdf,.jpg,.png" style="display:none"/>
	            </td>
	          </tr>
	        </table>
	      </div>
	    </div>
	
	    <div class="textarea-section">
	      <label>설명</label>
	      <textarea name="hotelContent" id= "hotelContent"placeholder="호텔에 대한 설명을 적어주세요."></textarea>
	    </div>

	    <div class="textarea-section">
	      <label>이용 안내</label>
	      <textarea name="hotelNotice" id="hotelNotice" placeholder="이용 안내를 적어주세요."></textarea>
	    </div>
	
	    <div class="textarea-section">
	      <label>예약 공지</label>
	      <textarea name="hotelReserveNotice" id="hotelReserveNotice" placeholder="예약 공지 내용을 적어주세요."></textarea>
	    </div>
	
	    <div class="button-box">
	      <button type="reset" class="cancel-btn">취소하기</button>
	      <button type="button" class="submit-btn">등록 신청</button>
	    </div>
	  </form>
	</div>
	<button id="auto-fill-btn"
	style="position: fixed; bottom: 10px; right: 10px; opacity: 0.2; font-size: 10px; padding: 4px 8px; z-index: 999;">
	자동완성
</button>
	<div class="modal" id="locationModal">
	  <div class="modal-content">
	    <span class="close" onclick="closeLocationModal()">&times;</span>
	    <h3>장소 검색</h3>
	    <input type="text" id="locationKeyword" placeholder="장소명을 입력하세요" />
	    <button onclick="searchLocation()">검색</button>
	    <ul id="locationResults" class="result-list">
	      <!-- 결과가 여기에 출력됨 -->
	    </ul>
	  </div>
	  
	</div>
	
	<script>
  let currentImageIndex = 0;
  let images = [];

  // 사진 미리보기 및 네비게이션
  document.getElementById('photoUpload').addEventListener('change', function (event) {
    const files = Array.from(event.target.files);
    
    // console.log(files); // 테스트용
    images = files;
    console.log(images);
    // / 사진 개수 표시
    $('#imgCnt').text(`첨부사진 \${files.length}장`);

    if (files.length > 0) {
      previewImage(0);
    } else {
      document.getElementById('photoPreviewContainer').innerHTML = '숙소 사진';
    }
  });

  

  // 이미지를 읽어와서 미리보기를 출력
  function previewImage(index) {
    const reader = new FileReader();
    reader.onload = function (e) {
      const container = document.getElementById('photoPreviewContainer');
      //console.log(e.target.result); //테스트용
      
      container.innerHTML = `<img src="\${e.target.result}" style="width:100%; height:100%; object-fit:cover;" />`;
      currentImageIndex = index;
    };
    //console.log('previewImage called with index:', index); // 테스트용
    //console.log(images[index]); // 테스트용
    reader.readAsDataURL(images[index]);
  }

  document.getElementById('prevBtn').addEventListener('click', function () {
    if (images.length > 0) {
      currentImageIndex = (currentImageIndex - 1 + images.length) % images.length;
      previewImage(currentImageIndex);
    }
  });

  document.getElementById('nextBtn').addEventListener('click', function () {
    if (images.length > 0) {
      currentImageIndex = (currentImageIndex + 1) % images.length;
      previewImage(currentImageIndex);
    }
  });

  function openLocationModal() {
    document.getElementById('locationModal').style.display = 'block';
  }

  function closeLocationModal() {
    document.getElementById('locationModal').style.display = 'none';
  }

  function selectLocation(element){
    
    const placeNo = element.getAttribute('data-place-no');
    const placeName = element.getAttribute('data-place-name');
    const placeAddr = element.getAttribute('data-place-addr');
    const placeHp = element.getAttribute('data-place-hp');
    //console.log(placeNo, placeName, placeAddr, placeHp); // 테스트용

    document.getElementById('locationSearchInput').value = placeAddr;
    document.getElementById('hotelName').value = placeName;
    document.getElementById('placeNo').value = placeNo;
    if( placeHp != null && placeHp != ''){
      document.getElementById('hotelContact').value = placeHp;
    }else{
      $('#hotelContact').attr('placeholder', '장소에 등록된 연락처가 없습니다');
    }
    closeLocationModal();
  }

  function searchLocation() {
    const keyword = document.getElementById('locationKeyword').value;
    const resultList = document.getElementById('locationResults');
    resultList.innerHTML = ''; // 초기화

    $.ajax({
      url: '<%=path %>/manager/locationSearch.do',
      type: 'GET',
      data: { keyword: keyword },
      dataType: 'json',
      success: function (data) {
        console.log(data); // 테스트용
        data.forEach(function(place){
          $('#locationResults').append(
            `<li data-place-hp='\${place.placeHp}' data-place-no='\${place.placeNo}' data-place-name='\${place.placeName}'
            data-place-addr='\${place.placeAddr1}' onclick="selectLocation(this)">\${place.placeName}<br>\${place.placeAddr1}</li>`
          );
        })
      },
      error: function (error) {
        console.error(error);
      }
    });// end of ajax
  }


  
  // validation 예시
  $('.submit-btn').on('click', function (e) {
    e.preventDefault(); // 기본 동작 방지

    // 모든사항 전부 체크
    if ($('#hotelName').val() === '') {
      alert('숙소명을 입력하세요.');
      $('#hotelName').focus();
      return;
    }
    if ($('#locationSearchInput').val() === '') {
      alert('주소를 입력하세요.');
      $('#locationSearchInput').focus();
      return;
    } 
    if ($('#hotelContact').val() === '') {
      alert('연락처를 입력하세요.');
      $('#hotelContact').focus();
      return;
    }
    if ($('#businessFile').val() === '') {
      alert('사업자 등록증을 첨부하세요.');
      $('#businessFile').focus();
      return;
    }
    if ($('textarea[name="usageInfo"]').val() === '') {
      alert('이용 안내를 입력하세요.');
      $('textarea[name="usageInfo"]').focus();
      return;
    }
    if ($('textarea[name="reservationNotice"]').val() === '') {
      alert('예약 공지를 입력하세요.');
      $('textarea[name="reservationNotice"]').focus();
      return;
    }
    if( images.length === 0) {
      alert('숙소 사진을 첨부하세요.');
      return;
    }

    // 체크 완료후 제출
    var insertForm = document.getElementById('accommodationForm');
    $.ajax({
      url: '<%=path %>/manager/hotelInsert.do',
      type: 'POST',
      data: new FormData(insertForm),
      processData: false,
      contentType: false,
      encoding: 'multipart/form-data',
      dataType : 'json',
      success: function (res) {
        if(res.flag == '성공'){
          alert('숙소 등록이 완료되었습니다.');
          location.href = '<%=path %>/manager/mainContent.do?target=숙소관리';
        }else{
          alert('숙소 등록에 실패했습니다. 다시 시도해주세요.');
        }
      },
      error: function (error) {
        console.error(error);
        alert('숙소 등록에 실패했습니다. 다시 시도해주세요.');
      }
    });
    
   
  });
  $(function(){
	  $('#auto-fill-btn').on('click', function() {
		  console.log("작동");
			$('#hotelContact').val('010-1234-5678');
			$('#hotelBrNo').val('201-86-40254');
			$('#hotelContent').val('대한민국의 아름다운 역사. 문화. 비즈니스의 중심 광화문에 호텔신라의 프리미엄 비즈니스 호텔 신라스테이를 선보입니다.');
			$('#hotelNotice').val(`분실 및 파손된 비품에 대해서는 변상 조치됩니다. 객실 내에서 무분별한 오락 및 음주로 인한 고성방가 및 폭력행위, 층간 소음 발생 등 다른 고객 투숙에 방해가 될 때에는 강제 퇴실 조치됩니다. 휴대용 가스렌지 및 전기그릴 등 각종 화기는 반입을 금지시킵니다. 반려동물 동반 시 다른 회원님들께 불편 및 각종 알러지 질환을 초래하게 되어 부득이 입실이 금지되니 양지하시기 바라며, 객실 내에서 발견되면 즉시 강제 퇴실 조치합니다. 고객 여러분께 보다 쾌적한 객실 환경을 제공하고 자 객실에서 직화구이 방식의 조리(삼겹살, 생선구이)는 삼가하여 주시기 바랍니다. 객실 냉난방은 중앙통제시스템으로 되어 있고 냉방과 난방 동시에 가동이 불가능합니다. 이용시 참고해주시기바랍니다
	`);
			$('#hotelReserveNotice').val(`이용요금 전액을 선결제해주셔야 합니다. 결제 시 예약자 이름과 이름이 동일해야 확인 가능하며, 다를 경우 결제 전, 후로 반드시 전화로 연락주시기 바라며, 미확인시 미결제로 분류, 객실이 취소되어 투숙에 차질이 생길 수 있습니다. 카드 결제를 원하시면 전화를 주시기 바랍니다.`);
			
		});
	 });
</script>
</body>
</html>