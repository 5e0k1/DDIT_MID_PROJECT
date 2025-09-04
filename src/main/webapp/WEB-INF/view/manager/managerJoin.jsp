<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>회원가입</title>

<!-- jQuery -->
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>

<!-- Choices.js -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css" />
<script
	src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>

<!-- Custom CSS -->
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/manager/managerJoin.css" />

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

      if (joinId && firstPw && joinPw && firstPw === joinPw && joinName &&
          joinMail && joinPhone && birth && male && allChecked && idCheckVisible) {
        $('#next-btn').prop('disabled', false);
      } else {
        $('#next-btn').prop('disabled', true);
      }
    }

    $(function() {
      // Select 박스 Choices.js 적용
      const bankSelect = document.querySelector('#bank');
      new Choices(bankSelect, {
        searchEnabled: false,
        itemSelectText: '',
        shouldSort: false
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
            } else {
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

      $('#next-btn').on('click', function() {
        const joinData = {
          joinId: $('#joinId').val().trim(),
          joinPw: $('#joinPw').val(),
          joinName: $('#joinName').val().trim(),
          joinMail: $('#joinMail').val().trim(),
          joinPhone: $('#joinPhone').val().trim(),
          birth: $('#birth').val().trim(),
          male: $('#male').val().trim()
        };

        const profileImage = $('#profileImage')[0]?.files[0];
        let formData = new FormData();

        formData.append('profileImage', profileImage || null);

        for (const key in joinData) {
          formData.append(key, joinData[key]);
        }

        $.ajax({
          url: '/PlanIt/managerJoin.do',
          method: 'POST',
          data: formData,
          processData: false,
          contentType: false,
          dataType: 'json',
          success: function(res) {
            if (res.flag === '성공') {
              alert('회원가입이 완료되었습니다!');
              location.href = '/PlanIt/managerLogin.do';
            } else {
              alert('가입 실패');
            }
          },
          error: function(xhr) {
            alert('에러 발생: ' + xhr.status);
          }
        });
      });
    });
  </script>
</head>
<body>
	<h1 class="title">PLANIT과 함께하세요!</h1>
	<div class="signup-container">
		<div class="signup-left">
			<p>회원 아이디</p>
			<div class="id-check-group">
				<input type="text" placeholder="* 아이디를 입력하세요" id="joinId">
				<div class="check-btn">중복확인</div>
			</div>
			<span id="idCheckMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <span
				id="idCheckMessage2"
				style="color: #009157; display: none; font-size: 0.9em;"></span>

			<p>회원 비밀번호</p>
			<input type="password" placeholder="* 비밀번호를 입력하세요" id="firstPw"
				class="pw"> <input type="password" placeholder="* 비밀번호 확인"
				id="joinPw" class="pw"> <span id="pwCheckMessage"
				style="color: red; display: none; font-size: 0.9em;"></span> <span
				id="pwCheckMessage2"
				style="color: #009157; display: none; font-size: 0.9em;"></span>

			<p>회원 정보</p>
			<input type="text" placeholder="* 이름" id="joinName"> <input
				type="email" placeholder="* 이메일" id="joinMail"> <input
				type="text" placeholder="* 휴대폰번호" id="joinPhone">

			<div class="jumin-group">
				<input type="text" class="jumin-front" maxlength="6"
					placeholder="생년월일 6자리" id="birth"> <span class="dash">-</span>
				<input type="text" class="jumin-back" maxlength="1" id="male">
				<span class="masked">••••••</span>
			</div>

			<p>계좌 정보</p>
			<select id="bank" class="custom-select-box">
				<option value="">* 은행 선택</option>
				<option value="kb">국민은행</option>
				<option value="hana">하나은행</option>
				<option value="woori">우리은행</option>
				<option value="nh">농협</option>
				<option value="ibk">기업은행</option>
				<option value="shinhan">신한은행</option>
				<option value="kakao">카카오뱅크</option>
				<option value="toss">토스뱅크</option>
				<option value="sc">SC제일은행</option>
				<option value="city">씨티은행</option>
			</select> <input type="text" placeholder="* 계좌번호" id="accountNumber">
		</div>

		<div class="signup-right">
			<div class="terms-box">
				<p>
					<strong>[필수] 만 19세 이상입니다.</strong>
				</p>
				<p>이 서비스는 만 19세 이상만 가입이 가능합니다.</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<div class="terms-box">
				<p>
					<strong>[필수] PLANULL 서비스 이용 약관 - 사업자용</strong>
				</p>
				<p>본 PLANUL 서비스 이용 약관(이하 “본 약관”)은 임직원 및 계약관계에 따른 이해당사자를 포함하며, 이하
					총칭하여 “회사”)가 제공하는 서비스 이용에 대한 조건을 정하고 있으며, 서비스 이용자(그 계열회사, 임직원, 계약관계에
					따른 이해관계인 및 이해당사자를 포함하며, 이하 총칭하여 “이용자”) 및 회사 간의 계약을 구성한다. 회사의 서비스를
					이용하고자 하는 자는 서비스를 등록 및 사용함에 있어서 본 약관에 따라 본 약관, 서비스 약관, 이용정책 등에 구속되며
					본 약관을 준수할 것에 동의한다.</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<div class="terms-box">
				<p>
					<strong>[필수] 개인정보 수집 및 이용 동의</strong>
				</p>
				<p>PLANULL이 제공하는 “Admin”에서는 아래의 목적으로 개인정보를 수집 및 이용하며, 회원의 개인정보를
					안전하게 취급하는데 최선을 다합니다. 수집항목 : 로그인 ID, 비밀번호, 이름, 이메일, 휴대전화번호
					수집·이용목적(Collection Purpose) : 판매자 또는 업체 담당자 식별, 서비스 이용에 따른 정보
					제공(서비스 공지, 문의 및 요청 처리, 정산 내역 전달 등 메시지 전달), Open API 이용을 위한 Key 발급
					보유 기간(Retention period) : 서비스 탈퇴 시 지체없이 파기</p>
				<input type="checkbox"> 동의합니다.
			</div>

			<button class="next-btn" id="next-btn" disabled>다음</button>
		</div>
	</div>
</body>
</html>
