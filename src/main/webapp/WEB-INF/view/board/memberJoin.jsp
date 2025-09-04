<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script>
function validateForm() {
	const joinId = $('#joinId').val().trim();
	const firstPw = $('#firstPw').val();
	const joinPw = $('#joinPw').val();
	const joinName = $('#joinName').val().trim();
	const joinMail = $('#joinMail').val().trim();
	const joinPhone = $('#joinPhone').val().trim();
	const birth = $('#birth').val().trim();
	const male = $('#male').val().trim();
	const checkboxes = $('input[type="checkbox"]');
	const allChecked = checkboxes.filter(':checked').length === checkboxes.length;
	const idCheckVisible = $('#idCheckMessage2').is(':visible'); 
	
	if (
		joinId &&
		firstPw &&
		joinPw &&
		firstPw === joinPw &&
		joinName &&
		joinMail &&
		joinPhone &&
		birth &&
		male &&
		allChecked &&
		idCheckVisible
	) {
		$('#next-btn').prop('disabled', false);
	} else {
		$('#next-btn').prop('disabled', true);
	}
}

window.onload = function() {
	document.getElementById('profileImage').addEventListener('change', function(event) {
		const file = event.target.files[0];
		const resfile = document.getElementById('previewBox');
		if (file) {
			const validExtensions = ['png', 'jpg', 'jpeg', 'jfif'];
			const fileExtension = file.name.split('.').pop().toLowerCase();

			if (validExtensions.includes(fileExtension)) {
				const reader = new FileReader();
				reader.onload = function(e) {
					resfile.style.backgroundImage = `url('\${e.target.result}')`;
					resfile.style.backgroundSize = 'contain';
					resfile.style.backgroundPosition = 'center';
					resfile.style.backgroundRepeat = 'no-repeat';
				};
				reader.readAsDataURL(file);
			} else {
				alert("PNG, JPG, JPEG, JFIF 파일만 업로드 가능합니다.");
			}
		}
	});
};

$(function() {
	$('#auto-fill-btn').on('click', function() {
		$('#joinId').val('test13');
		$('#firstPw').val('1234');
		$('#joinPw').val('1234');
		$('#joinName').val('플래닛');
		$('#joinMail').val('asd123@naver.com');
		$('#joinPhone').val('01012345678');
		$('#birth').val('000101');
		$('#male').val('3');

		$('input[type="checkbox"]').prop('checked', true); // 체크박스 모두 체크

		// 강제로 이벤트 트리거해서 유효성 검사와 메시지 출력
		$('#firstPw, #joinPw').trigger('input');
		$('input').trigger('input');
		$('input[type="checkbox"]').trigger('change');

		// 아이디 중복체크 버튼도 자동으로 클릭
		$('.check-btn').click();
	});

	$('input').on('input change', validateForm);
	$('input[type="checkbox"]').on('change', validateForm);

	$('.pw').on('input', function() {
		const firstPw = $('#firstPw').val();
		const joinPw = $('#joinPw').val();

		if (firstPw && joinPw && firstPw !== joinPw) {
			$('#pwCheckMessage').text('비밀번호가 일치하지 않습니다.').show();
			$('#pwCheckMessage2').text('').hide();
		} else if (firstPw && joinPw && firstPw === joinPw) {
			$('#pwCheckMessage').text('').hide();
			$('#pwCheckMessage2').text('비밀번호가 일치합니다.').show();
		} else {
			$('#pwCheckMessage').text('').hide();
			$('#pwCheckMessage2').text('').hide();
		}
		validateForm();
	});


	$('.check-btn').on('click', function() {
		const id = $('#joinId').val();

		$.ajax({
			url: '/PlanIt/idCheck.do',
			method: 'post',
			data: { inputId: id },
			dataType: 'json',
			success: function(res) {
				if (res.flag === "성공") {
					$('#idCheckMessage2').text('사용가능한 아이디입니다.').show();
					$('#idCheckMessage').text('').hide();
				} else if (res.flag === "실패") {
					$('#idCheckMessage').text('아이디가 중복됩니다.').show();
					$('#idCheckMessage2').text('').hide();
				}
				validateForm(); 
			},
			error: function(xhr) {
				alert("오류 발생: " + xhr.status);
			}
		});
	});
	
	$('#next-btn').on('click', function () {
		const joinData = {
			joinId: $('#joinId').val().trim(),
			joinPw: $('#joinPw').val(),
			joinName: $('#joinName').val().trim(),
			joinMail: $('#joinMail').val().trim(),
			joinPhone: $('#joinPhone').val().trim(),
			birth: $('#birth').val().trim(),
			male: $('#male').val().trim()
		};

		const profileImage = $('#profileImage')[0].files[0]; 
		let formData = new FormData();

	
		if (profileImage) {
			formData.append('profileImage', profileImage);
		} else {
			formData.append('profileImage', null); 
		}

		
		for (const key in joinData) {
			formData.append(key, joinData[key]);
		}

		$.ajax({
			url: '/PlanIt/memberJoin.do',
			method: 'POST',
			data: formData,
			processData: false,  
			contentType: false,  
			encType : "multipart/form-data",
			dataType:'json',
			success: function (res) {
				console.log(res.flag);
				if (res.flag == '성공') {
					alert('회원가입이 완료되었습니다!');
					location.href = '/PlanIt/main.do'; 
				} else {
					alert('가입 실패');
				}
			},
			error: function (xhr) {
				alert('에러 발생: ' + xhr.status);
			}
		});
	});
	
});
</script>
<meta charset="UTF-8">
<title>회원가입</title>

<!-- 외부 CSS들 -->
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/member/memberJoin.css" />
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/public/slick.css" />
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/public/slick-theme.css" />

</head>

<body>
	<h1 class="title">PLANIT과 함께하세요!</h1>
	<div class="signup-container">

		<!-- 왼쪽 입력 영역 -->
		<div class="signup-left">
			<p class="profile-title">내 프로필 사진</p>
			<div class="profile-upload">
				<div class="profile-box" id="previewBox"></div>
				<input type="file" id="profileImage"
					accept=".png, .jpg, .jpeg, .jfif"> <label
					for="profileImage" class="file-label">파일 선택</label>
				<p>
					png, jpg, jgeg, jfif <br>파일만 가능합니다.
				</p>
			</div>

			<div class="id-check-group">
				<input type="text" placeholder="* 아이디를 입력하세요" id="joinId">
				<div class="check-btn">중복확인</div>
				<!-- 				 .css('display') 가 블록이 아니면 가입가능 -->
			</div>
			<span id="idCheckMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <span
				id="idCheckMessage2"
				style="color: #009157; display: none; font-size: 0.9em;"></span> <input
				type="password" placeholder="* 비밀번호를 입력하세요" id="firstPw" class="pw">
			<input type="password" placeholder="* 비밀번호 확인" id="joinPw" class="pw"><span
				id="pwCheckMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <span
				id="pwCheckMessage2"
				style="color: #009157; display: none; font-size: 0.9em;"></span> <input
				type="text" placeholder="* 이름" id="joinName"> <input
				type="email" placeholder="* 이메일" id="joinMail"> <input
				type="text" placeholder="* 휴대폰번호" id="joinPhone">

			<div class="jumin-group">
				<input type="text" class="jumin-front" maxlength="6"
					placeholder="생년월일 6자리" id="birth"> <span class="dash">-</span>
				<input type="text" class="jumin-back" maxlength="1" id="male">
				<span class="masked">••••••</span>
			</div>
		</div>

		<!-- 오른쪽 약관 동의 영역 -->
		<div class="signup-right">
			<div class="terms-box">
				<p>
					<strong>[필수] 만 19세 이상입니다.</strong>
				</p>
				<p>이 서비스는 만 19세 이상만 가입이 가능합니다. 본인은 만 19세 이상임을 확인하며 이에 동의합니다.</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<div class="terms-box">
				<p>
					<strong>[필수] PLANULL 서비스 이용 약관 동의</strong>
				</p>
				<p>PLANULL 서비스는 회원에게 다양한 편의 기능과 혜택을 제공하는 서비스입니다. 본인은 PLANULL의
					이용약관, 운영정책 및 서비스 규정에 따라 서비스를 이용하며, 이에 동의합니다.</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<div class="terms-box">
				<p>
					<strong>[필수] 개인정보 수집 및 이용 동의</strong>
				</p>
				<p>
					PLANULL은 회원 가입 및 서비스 제공을 위해 아래와 같은 개인정보를 수집하며, 수집된 정보는 안전하게 보호됩니다.<br>
					<br> - 수집 항목: 아이디, 비밀번호, 이름, 이메일, 휴대폰번호, 주민등록번호(앞자리)<br>
					- 수집 목적: 회원 식별 및 관리, 본인 인증, 서비스 제공 및 문의 대응<br> - 보유 기간: 회원 탈퇴
					시 즉시 파기
				</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<button class="next-btn" id="next-btn" disabled>다음</button>
		</div>
	</div>
	<button id="auto-fill-btn"
	style="position: fixed; bottom: 10px; right: 10px; opacity: 0.2; font-size: 10px; padding: 4px 8px; z-index: 999;">
	자동완성
</button>
</body>
</html>
