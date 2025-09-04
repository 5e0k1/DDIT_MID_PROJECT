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
	<link href="<%=path %>/resource/css/manager/inquiry.css" rel="stylesheet">
</head>
<style>

</style>
<body style="overflow-x: hidden">
	<jsp:include page="/WEB-INF/view/temp/managertemp/prescript.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/top.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/view/temp/managertemp/sidebar.jsp"></jsp:include>
	
	<main class="main-content">
	  <div class="inquiry-section">
	    <h2 class="section-title">문의하기</h2>
		<form id="inquiryForm">
		    <div class="inquiry-container">
			  <div class="inquiry-form-box">
			    <input id="inquiryTitle" name="qTitle" type="text" placeholder="문의 제목을 입력하세요.">
			    <select id="category" name="catNo">
			      <option value="">==문의 유형==</option>
			      <!-- 유형 옵션들 -->
			    </select>
			    <textarea id="inquiryContent" name="qContent" placeholder="문의 내용을 입력하세요."></textarea>
			    <div class="button-wrapper">
			      <button id="backBtn" class="back">뒤로가기</button>
			      <button id="submitBtn" class="submit">등록</button>
			    </div>
			  </div>
			</div>
		</form>
	  </div>
	</main>
</body>
<script>
const inquiryForm = document.getElementById('inquiryForm');
const backBtn = document.getElementById('backBtn');

backBtn.addEventListener('click', () => {
  window.history.back();
});

const category = document.getElementById('category');
$.ajax({
	url : '<%= path%>/manager/InquiryCate.do',
	method : 'get',
	dataType : 'json',
	success : function(data) {
		console.log(data);
		data.forEach(item => {
			var option = $(`<option value='\${item.catNo}'>\${item.catName}</option>`);
			$(category).append(option);
		});
	},
	error : function(xhr){
		console.log(xhr.status);
		console.log(xhr.responseText);
	}
})


$('#submitBtn').on('click',function(e){
	e.preventDefault();

	
	var title = document.getElementById('inquiryTitle').value.trim();
  var type = document.getElementById('category').value.trim();
  var content = document.getElementById('inquiryContent').value.trim();

	if(!title || !type || !content){
		alert('모든 항목을 입력해주세요.');
		return false;
	}

	var form = document.getElementById('inquiryForm');
	$.ajax({
		url : '<%= path%>/manager/inquiryInsert.do',
		method : 'post',
		data : $(form).serialize(),
		dataType : 'json',
		success : function(res) {
			if(res.flag == '성공'){
				alert('문의 등록이 완료되었습니다.');
				location.href = '<%= path%>/manager/mainContent.do?target=문의내역';
			}else{
				alert('문의 등록에 실패했습니다.');
			}
		},
		error : function(xhr){
			console.log(xhr.status);
			console.log(xhr.responseText);
		}
	})


})



</script>
</html>