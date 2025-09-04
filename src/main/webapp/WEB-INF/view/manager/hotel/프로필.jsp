<%@page import="kr.or.ddit.planit.vo.CompanyVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
<meta charset="UTF-8">
<title>마이페이지</title>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<style>
  body {
  	background-color: #fcf9f4;
  	padding: 150px 0 0 0;
  	margin: 0;
  }
  .mypage-container {
    background-color: #f9f9f9;
    border: 1px solid #ddd;
    border-radius: 6px;
    width: 70%;
  }

  .mypage-title {
    font-size: 1.5em;
    font-weight: bold;
    color: #555;
    text-align: center;
    margin-bottom: 20px;
  }

  .form-layout {
    display: flex;
    gap: 30px;
  }

  .image-section {
    flex: 1;
  }

  .image-title {
    font-size: 1.1em;
    font-weight: bold;
    color: #777;
    margin-top: 0;
    margin-bottom: 10px;
  }

  #imagePreview {
    width: 220px;
    height: 220px;
    background-color: #eee;
    border-radius: 4px;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #999;
    font-size: 0.9em;
    margin-bottom: 10px;
  }

  #imageUploadButton {
    background-color: #ddd;
    color: #333;
    border: none;
    padding: 8px 15px;
    border-radius: 4px;
    cursor: pointer;
    font-size: 0.9em;
  }

  .info-section {
    flex: 2;
  }

  .info-title {
    font-size: 1.1em;
    font-weight: bold;
    color: #777;
    margin-top: 0;
    margin-bottom: 15px;
  }

  .grid-layout {
    display: grid;
    grid-template-columns: auto 1fr;
    gap: 10px;
    margin-bottom: 15px;
  }

  .form-label {
    font-weight: bold;
    color: #555;
  }

  .form-input {
    padding: 4px;
    border: 1px solid #ccc;
    border-radius: 4px;
  }

  .phone-container {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .button-group {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 20px;
  }

  .delete-button {
    background-color: #f44336;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1em;
  }

  #updateBtn {
    background-color: #008CBA;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1em;
  }

  .cancel-button {
    background-color: #4CAF50;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1em;
  }
  .custom-select-wrapper {
    position: relative;
    width: 250px;
  }

  .custom-select {
    background: #fff;
    border: 1px solid #ccc;
    padding: 10px;
    border-radius: 6px;
    cursor: pointer;
  }

  .custom-options {
    position: absolute;
    top: 100%;
    left: 0;
    right: 0;
    background: white;
    border: 1px solid #ccc;
    border-top: none;
    max-height: 200px;
    overflow-y: auto;
    z-index: 1000;
    display: none;
  }

  .custom-options.open {
    display: block;
  }

  .custom-option {
    padding: 10px;
    cursor: pointer;
  }

  .custom-option:hover {
    background-color: #f2f2f2;
  }

  .form-label {
    display: block;
    margin-bottom: 8px;
  }

  .form-input2 {
    display: none;
  }
.mypage-container {
  max-width: 900px;
  margin: 40px auto;
  padding: 40px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.mypage-title {
  font-size: 2rem;
  font-weight: 700;
  text-align: center;
  color: #222;
  margin-bottom: 30px;
}

.form-layout {
  display: flex;
  flex-wrap: wrap;
  gap: 40px;
}

.image-section {
  flex: 1;
  text-align: center;
}

#imagePreview {
  width: 200px;
  height: 200px;
  background-color: #f0f0f0;
  border: 2px dashed #ccc;
  border-radius: 10px;
  margin: 0 auto 15px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #aaa;
}

#imageUploadButton {
  background-color: #007bff;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  font-size: 0.95rem;
  cursor: pointer;
}

#imageUploadButton:hover {
  background-color: #0056b3;
}

.info-section {
  flex: 2;
}

.grid-layout {
  display: grid;
  grid-template-columns: 120px 1fr;
  gap: 15px;
  align-items: center;
  margin-bottom: 15px;
  font-size: 15px;
}

.form-label {
  font-weight: 600;
}

.form-input,
input[type="tel"],
input[type="email"],
input[type="text"],
input[type="password"] {
  width: 100%;
  padding: 5px 12px;
  border: 1px solid #ccc;
  border-radius: 6px;
  font-size: 0.95rem;
}

.button-group {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  margin-top: 30px;
}

.button-group button {
  padding: 10px 20px;
  font-size: 1rem;
  border-radius: 6px;
  border: none;
  cursor: pointer;
}

#updateBtn {
  background-color: #007bff;
  color: white;
}

.cancel-button {
  background-color: #6c757d;
  color: white;
}

.delete-button {
  background-color: #dc3545;
  color: white;
}

#error-message {
  margin-right: auto;
  font-size: 0.9rem;
}

.custom-select-wrapper {
  position: relative;
  width: 100%;
}

.custom-select {
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 6px;
  background-color: white;
  cursor: pointer;
}

.custom-options {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  border: 1px solid #ccc;
  background-color: white;
  border-top: none;
  max-height: 250px;
  overflow-y: auto;
  z-index: 999;
  display: none;
}

.custom-options.open {
  display: block;
}

.custom-option {
  padding: 10px;
  cursor: pointer;
}

.custom-option:hover {
  background-color: #f1f1f1;
}
  
</style>
<script>

</script>
</head>
<body style="overflow-x: hidden">
	<main class="main-content">
	  <div class="mypage-container">
	    <h2 class="mypage-title">마이페이지</h2>
	
	    <form id="comUpdateForm" role="form" method="post" enctype="multipart/form-data">
	      <input type="hidden" name="comNo" value="${company.comNo}">
	      <div class="form-layout">
	        <div class="image-section">
	          <h3 class="image-title">사진</h3>
	          <div id="imagePreview">
	            
	          </div>
	          <input type="file" name="profileImg" id="imageInput" accept="image/png, image/jpeg" style="display: none;">
	          <button type="button" id="imageUploadButton">파일 첨부</button>
	        </div>
	
	        <div class="info-section">
	          <h3 class="info-title">관리자 정보</h3>
	
	          <div class="grid-layout">
	            <label for="adminId" class="form-label">아이디</label>
	            <input type="text" id="companyId" name="comId" value="${company.comId}" class="form-input" readonly>
	
	            <label for="newPassword" class="form-label">변경 비밀번호</label>
	            <input type="password" id="newPassword" name="comPw" placeholder="변경할 비밀번호를 입력하세요" autoComplete="off" class="form-input">
	            <label for="confirmPassword" class="form-label">변경 비밀번호 확인</label>
	            <input type="password" id="confirmPassword" placeholder="변경할 비밀번호 확인" autoComplete="off" class="form-input" disabled>
							
	            <label for="name" class="form-label">이름</label>
	            <input type="text" id="name" name="comName" value="${company.comName}" class="form-input" readonly>
	
	            <label for="email" class="form-label">이메일</label>
	            <input type="email" id="email" name="comMail" value="${company.comMail}" class="form-input">
	
	            <label for="phone" class="form-label">전화번호</label>
	            <div class="phone-container">
	              <input type="tel" id="phone" name="comPhone" value="${company.comPhone}" class="form-input">
	            </div>
	
							<label for="bank" class="form-label">입금 은행</label>
							<div class="custom-select-wrapper">
								<div class="custom-select" id="selected-option">은행 선택</div>
								<div class="custom-options" id="custom-options">
									<!-- 전국 시중은행 -->
									<div class="custom-option" data-value="kb">국민은행</div>
									<div class="custom-option" data-value="shinhan">신한은행</div>
									<div class="custom-option" data-value="woori">우리은행</div>
									<div class="custom-option" data-value="hana">하나은행</div>
									<div class="custom-option" data-value="ibk">IBK기업은행</div>
									<div class="custom-option" data-value="nh">농협은행</div>
									<div class="custom-option" data-value="keb">외환은행</div>
									
									<!-- 인터넷 전문은행 -->
									<div class="custom-option" data-value="kakaobank">카카오뱅크</div>
									<div class="custom-option" data-value="toss">토스뱅크</div>
									
									<!-- 지방은행 -->
									<div class="custom-option" data-value="busan">부산은행</div>
									<div class="custom-option" data-value="daegu">대구은행</div>
									<div class="custom-option" data-value="jeonbuk">전북은행</div>
									<div class="custom-option" data-value="kwangju">광주은행</div>
									<div class="custom-option" data-value="jeju">제주은행</div>
									<div class="custom-option" data-value="kdb">산업은행</div>
							
									<!-- 외국계/기타 -->
									<div class="custom-option" data-value="citi">씨티은행</div>
									<div class="custom-option" data-value="sc">SC제일은행</div>
									<div class="custom-option" data-value="post">우체국</div>
									
									<!-- 증권사 -->
									<div class="custom-option" data-value="samsung">삼성증권</div>
									<div class="custom-option" data-value="kiwoom">키움증권</div>
									<div class="custom-option" data-value="kbsec">KB증권</div>
									<div class="custom-option" data-value="nhsec">NH투자증권</div>
									<div class="custom-option" data-value="shinhansec">신한투자증권</div>
									<div class="custom-option" data-value="daishin">대신증권</div>
									<div class="custom-option" data-value="ebest">이베스트증권</div>
									<div class="custom-option" data-value="hankyung">한국투자증권</div>
								</div>
							
								<!-- 실제 form 제출용 -->
								<select id="bank" name="comBank" class="form-input" style="display: none;">
									<option value="">은행 선택</option>
									<!-- 같은 항목들을 여기에 그대로 복제해야 합니다 -->
									<option value="kb">국민은행</option>
									<option value="shinhan">신한은행</option>
									<option value="woori">우리은행</option>
									<option value="hana">하나은행</option>
									<option value="ibk">IBK기업은행</option>
									<option value="nh">농협은행</option>
									<option value="keb">외환은행</option>
									<option value="kakaobank">카카오뱅크</option>
									<option value="toss">토스뱅크</option>
									<option value="busan">부산은행</option>
									<option value="daegu">대구은행</option>
									<option value="jeonbuk">전북은행</option>
									<option value="kwangju">광주은행</option>
									<option value="jeju">제주은행</option>
									<option value="kdb">산업은행</option>
									<option value="citi">씨티은행</option>
									<option value="sc">SC제일은행</option>
									<option value="post">우체국</option>
									<option value="samsung">삼성증권</option>
									<option value="kiwoom">키움증권</option>
									<option value="kbsec">KB증권</option>
									<option value="nhsec">NH투자증권</option>
									<option value="shinhansec">신한투자증권</option>
									<option value="daishin">대신증권</option>
									<option value="ebest">이베스트증권</option>
									<option value="hankyung">한국투자증권</option>
								</select>
							</div>
							
							
	
	            <label for="accountNumber" class="form-label">계좌 번호</label>
	            <input type="text" id="accountNumber" name="comAccNum" value="${company.comAccNum}" placeholder="계좌번호를 입력하세요" class="form-input">
	
	            <label for="identification" class="form-label">통장 사본</label>
	            <input type="file" name="accImg" id="identification" accept="image/png, image/jpeg" class="form-input">
	          </div>
	        </div>
	      </div>
	      <div class="button-group">
	 			<div id="error-message" style="color: red; display: none;">비밀번호가 일치하지 않습니다.</div>
	        <button type="button" class="delete-button">탈퇴</button>
	        <button type="button" id="updateBtn" class="update-button">정보 수정</button>
	        <button type="reset" class="cancel-button">취소</button>
	      </div>
	    </form>
	    
	  </div>
	</main>
<script>
	// 정보수정 제출할 때 체크하기 위함
function checkValidity() {
    const newPasswordField = document.getElementById('newPassword');
    const confirmPasswordField = document.getElementById('confirmPassword');
    const errorMessage = document.getElementById('error-message');

    if (newPasswordField.value !== confirmPasswordField.value) {
        errorMessage.style.display = 'block'; // 에러 메시지 표시
        return false; // 유효성 검사 실패
    } else {
        errorMessage.style.display = 'none'; // 에러 메시지 숨김
        return true; // 유효성 검사 성공
    }
}

	
	
	// 서버에 보관중인 이미지를 미리보기로 보여주기 위한 코드(회원 프로필사진)
var fileRoot = "/upload/";
$.ajax({
	url: "${pageContext.request.contextPath}//manager/companyUpdate.do",
	type: "GET",
	dataType: "json",
	success: function(data){
        console.log("확인");
        // 서버에서 가져온 이미지 경로를 사용하여 미리보기 설정
        var imagePreview = document.getElementById('imagePreview');
        console.log(data.imgPath); // 서버에서 가져온 이미지 경로 확인
		if(data.imgPath != null){
			$('#imagePreview').css('background-image', "url('" + fileRoot + data.imgPath + "')");
            imagePreview.style.backgroundSize = 'contain';
            imagePreview.style.backgroundPosition = 'center';
            imagePreview.style.backgroundRepeat = 'no-repeat';
		}	else{
			$('#imagePreview').text('이미지 없음');
		}
	},
    error : function(xhr, status, error){
        console.log("에러 발생");
        console.log(xhr.status);
    }
})


	// 회원 은행 정보 출력하기 위함
<% CompanyVo company = (CompanyVo) request.getSession().getAttribute("company"); %>
comBank = "<%= company.getComBank() %>"; // 서버에서 가져온 comBank 값
console.log(comBank); // comBank 값 확인
$('.custom-option').each(function(i,option){
	console.log(option.getAttribute('data-value'));
	if(option.getAttribute('data-value') == comBank){
	    $('#selected-option').text(option.textContent);
	}
})
$('#bank').children('option').each(function(){
	if($(this).val() == comBank){
	    $(this).attr('selected', 'selected');
	}
})

	// select 박스 커스텀
  const selectBox = document.getElementById('selected-option');
  const optionsBox = document.getElementById('custom-options');
  const hiddenSelect = document.getElementById('bank');

  selectBox.addEventListener('click', () => {
    optionsBox.classList.toggle('open');
  });

  document.querySelectorAll('.custom-option').forEach(option => {
    option.addEventListener('click', () => {
      const value = option.getAttribute('data-value');
      const text = option.textContent;

      selectBox.textContent = text;
      hiddenSelect.value = value;
      optionsBox.classList.remove('open');
    });
  });

  								// 외부 클릭 시 닫기
  document.addEventListener('click', function (e) {
    if (!e.target.closest('.custom-select-wrapper')) {
      optionsBox.classList.remove('open');
    }
  });
	
  								
  		// 프로필사진 변경시 미리보기를 띄우기 위함
	const imageInput = document.getElementById('imageInput');
    const imagePreview = document.getElementById('imagePreview');
    const imageUploadButton = document.getElementById('imageUploadButton');
    
    imageUploadButton.addEventListener('click', function() {
        imageInput.click(); // 파일 선택 대화상자 열기
    });
    
    imageInput.addEventListener('change', function() {
        const file = this.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                imagePreview.style.backgroundImage = 'url(' + e.target.result + ')';
                imagePreview.style.backgroundSize = 'contain';
                imagePreview.style.backgroundPosition = 'center';
                imagePreview.style.backgroundRepeat = 'no-repeat';
                imagePreview.textContent = ''; // 텍스트 제거
            }
            reader.readAsDataURL(file);
        }
    });
    
    
    // 비밀번호가 입력되면 비밀번호 확인 필드 활성화 시키기
	document.getElementById('newPassword').addEventListener('input', function() {
		const confirmPasswordField = document.getElementById('confirmPassword');
		if (this.value) {
			confirmPasswordField.removeAttribute('disabled');
		} else {
            confirmPasswordField.value = ''; // 비밀번호확인 필드 초기화
			confirmPasswordField.setAttribute('disabled', 'disabled');
		}
	});
    // 비밀번호 필드 값이 변경될 때마다 확인
    var newPassword = $('#newPassword');
    var confirmPassword = $('#confirmPassword');
    $('#newPassword, #confirmPassword').on('input', function() {
        if($(newPassword).val() !== $(confirmPassword).val()){
            $(confirmPassword).css('border', '1px solid red');
            $('#error-message').show(); // 에러 메시지 표시
        } else {
            $(confirmPassword).css('border', '1px solid #ccc');
            $('#error-message').hide(); // 에러 메시지 숨김
        }
    });
    
    
 	// 정보 수정 버튼 클릭 이벤트
	document.getElementById('updateBtn').addEventListener('click', function() {
        // 폼 데이터 직렬화
        var checkForm = checkValidity(event); // 비밀번호 확인 함수 호출
        if (checkForm){
            const formData = new FormData(document.getElementById('comUpdateForm'));
            $.ajax({
                // AJAX 요청
                // 파일 전송가능
                // enctype="multipart/form-data" 설정
                // contentType: false, processData: false 설정

                type: 'POST',
                url: '<%=request.getContextPath()%>/manager/companyUpdate.do',
                data: formData, 
                contentType: false,
                cache: false,
                processData: false,
                enctype: 'multipart/form-data',
                dataType : 'json',
                success: function(res) {
                	console.log(res.flag);
                	if(res.flag == "성공"){
	                    alert('정보가 수정되었습니다.');
                	}else{
                		alert('정보 수정에 실패했습니다. 다시 시도해주세요.');
                	}
                },
                error: function(xhr, status, error) {
                	console.log(xhr.status);
                    alert('정보 수정에 실패했습니다. 다시 시도해주세요.');
                }
            })
        } else{
            alert('비밀번호가 일치하지 않습니다.');
        }
	});
</script>
</body>
</html>