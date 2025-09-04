<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<%
String fileSaveName = (String) request.getSession().getAttribute("fileSaveName");

UserVo vo = (UserVo) request.getSession().getAttribute("userVo");

String name = vo.getUserName();
String userId = vo.getUserId();
String email = vo.getUserMail();
String phone = vo.getUserPhone();
String password = vo.getUserPw();

String imgPath = (fileSaveName != null)
		? "/upload/" + fileSaveName
		: request.getContextPath() + "/resource/img/기본프로필.png";
%>

<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>회원정보 수정</title>

<script src="http://code.jquery.com/jquery-latest.min.js"></script>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script src="<%=request.getContextPath()%>/js/planner/userscript.js"></script>
<jsp:include page="/WEB-INF/view/temp/main/prescript.jsp"></jsp:include>
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR&display=swap" rel="stylesheet">
<link rel="stylesheet" href="<%=request.getContextPath()%>/resource/css/member/mypage/mypage.css" />


<script>
	var oldPw = "<%= password %>";

	function previewImage(event) {
		const file = event.target.files[0];
		if (file) {
			const validExtensions = ['png', 'jpg', 'jpeg', 'jfif'];
			const fileExtension = file.name.split('.').pop().toLowerCase();

			if (validExtensions.includes(fileExtension)) {
				const reader = new FileReader();
				reader.onload = function() {
					document.getElementById('previewImage').src = reader.result;
				};
				reader.readAsDataURL(file);
			} else {
				alert("PNG, JPG, JPEG, JFIF 파일만 업로드 가능합니다.");
			}
		}
	}

	$(function() {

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
		});


		$('#update').on('click', function(event) {
			const firstPw = $('#firstPw').val();
			const joinPw = $('#joinPw').val();			
			const id = $('input[name="id"]').val(); 
			const email = $('input[name="email"]').val(); 
			const phone = $('input[name="phone"]').val(); 
			let password = '';
			let profileImage = null;
			const fileInput = $('#imageUpload')[0]; 


			if ($('#pwCheckMessage2').is(':visible') && firstPw === joinPw) {
				password = joinPw; 
			} else if (!$('#pwCheckMessage').text()) {
				password = oldPw; 
			} else {
				alert('비밀번호를 확인해주세요.');
				return false; 
			}


			if (fileInput.files && fileInput.files[0]) {
				const file = fileInput.files[0];
				const validExtensions = ['png', 'jpg', 'jpeg', 'jfif'];
				const fileExtension = file.name.split('.').pop().toLowerCase();

				if (!validExtensions.includes(fileExtension)) {
					alert("PNG, JPG, JPEG, JFIF 파일만 업로드 가능합니다.");
					return false;
				}

				profileImage = file; 
			}
			$('form').append('<input type="hidden" name="password" value="' + password + '" />');
		
			$('form').submit(); 
		});
	});
</script>
</head>
<body style="overflow-x: hidden">
	<jsp:include page="/WEB-INF/view/temp/main/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/main/sidebar.jsp"></jsp:include>
	<div id="content">
		<h5 class="회원정보">회원정보 수정</h5>

		<div class="flexbox">
			<div class="imgWrap">
				<div class="imgBox">
					<img id="previewImage" alt="프로필 이미지" src="<%=imgPath%>" />
				</div>
				<div class="image-upload-wrapper">
					<label class="upload-btn" for="imageUpload">사진 변경</label> 
					
				</div>
			</div>
			<div class="infoBox">
				<p>회원정보</p>
				<form action="/PlanIt/updateMember.do" method="POST" enctype="multipart/form-data">
					<div class="form-group">
						<label class="label">이름</label> 
						<input type="text" value="<%=name%>" readonly>
					</div>

					<div class="form-group">
						<label class="label">아이디</label> 
						<input type="text" value="<%=userId%>" readonly name="id">
					</div>

					<div class="form-group">
						<label class="label">변경비밀번호</label> 
						<input type="password" value="" class="pw" id="firstPw">
					</div>

					<div class="form-group">
						<label class="label">비밀번호확인</label> 
						<input type="password" value="" class="pw" id="joinPw">
					</div>

					<span id="pwCheckMessage" style="color: red; display: none; font-size: 0.9em;"></span> 
					<span id="pwCheckMessage2" style="color: #009157; display: none; font-size: 0.9em;"></span>

					<div class="form-group">
						<label class="label">이메일</label> 
						<input type="text" value="<%=email%>" name="email">
					</div>

					<div class="form-group">
						<label class="label">전화번호</label> 
						<input type="text" value="<%=phone%>" name="phone">
					</div>

					<input type="file" id="imageUpload" name="profileImage" class="hidden-file-input" accept="image/*" onchange="previewImage(event)">
				</form>
			</div>
		</div>
		<div class="button-group">
			<button type="button" id="deleteAccount" class="btn-delete">회원탈퇴</button>
			<button type="submit" id="update" class="btn-update">수정</button>
		</div>
	</div>
</body>
</html>