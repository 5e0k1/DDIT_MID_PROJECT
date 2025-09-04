<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<script>
//console.log('문의작성하기 페이지');
// $(document).ready(function () {
//     $('.menu-link').on('click', function (e) {
//       e.preventDefault();
//       var page = $(this).data('page');
	
// //       if (!page) return;
        
      
//       $('#content').load(page, function (response, status, xhr) {
//         if (status === "error") {
//           console.log("Error");
//         }
//       });
//     });
//   });
  
  
$('#wanlink').on('click',function(){
	document.getElementById('wan').click();
})

$('.inquiry-list').on('click', function() {
	$('#content').load('<%=request.getContextPath()%>/moveController.do?target=inquiryDetails', function (response, status, xhr) {
			if (status === "error") console.log("Error");
	});
})

 var category = document.getElementById('category');
 $.ajax({
 	url : '/PlanIt/InquiryUserCate.do',
 	method : 'get',
 	dataType : 'json',
 	success : function(data) {
 		console.log(data);
 		$(category).empty();
 		data.forEach(item => {
 			var option = $(`<option value='\${item.catNo}'>\${item.catName}</option>`);
 			$(category).append(option);
 		});
 	},
 	error : function(xhr){
 		console.log(xhr.status);
 	}
 })
 
 $('#submitBtn').on('click',function(e){
	e.preventDefault();

	
var title = document.getElementById('title').value.trim();
var type = document.getElementById('category').value.trim();
var content = document.getElementById('contentarea').value.trim();

	if(!title || !type || !contentarea){
		alert('모든 항목을 입력해주세요.');
		return false;
	}

	var form = document.getElementById('inquiryForm');
	$.ajax({
		url : '/PlanIt/inquiryUserInsert.do',
		method : 'post',
		data : $(form).serialize(),
		dataType : 'json',
		success : function(res) {
			if(res.flag == '성공'){
				alert('문의 등록이 완료되었습니다.');
				document.getElementById('wan').click();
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
<body style="overflow-x: hidden">
	<!-- 	<div id="content"> -->
	<h5 class="고객문의">1:1 고객문의</h5>
	<div class="정렬">
	<div class="tab-menu">
		<div class="tab active">문의하기</div>
		<a href="#" class="" id= "wanlink"><div
				class="tab inquiry-list">문의내역</div></a>
	</div>

	<div class="form-container">
		<form id="inquiryForm" method="post">
			<div class="form-group">
				<label for="inquiryType">문의 유형</label> <select id="category"
					name="category">
					<option value="">문의 유형 선택</option>

				</select>
			</div>

			<div class="form-group">
				<label for="title">문의 제목</label> <input type="text" id="title"
					name="title">
			</div>

			<div class="form-group">
				<label for="contentarea">문의 내용</label>
				<textarea id="contentarea" name="contentarea"></textarea>
			</div>

			<div class="form-group">
				<button type="submit" id="submitBtn">제출하기</button>
			</div>
		</form>
	</div>
	</div>
	<!-- 	</div> -->
</body>

<style>
body {
  background-color: #F3F6FB;
  font-family: 'Noto Sans KR', sans-serif;
}

.고객문의 {
  font-size: 24px;
  color: #153D8A;
  font-weight: bold;
  margin: 40px 0 20px 30px;
  border-left: 4px solid #4A66FF;
  padding-left: 12px;
}

.tab-menu {
  display: flex;
  margin-left: 30px;
  gap: 8px;
}

.tab {
  padding: 10px 18px;
  font-size: 15px;
  font-weight: 500;
  background-color: #E6ECF5;
  color: #153D8A;
  border-radius: 20px;
  cursor: pointer;
  transition: all 0.2s ease;
  text-decoration: none;
}

.tab:hover {
  background-color: #dce4f2;
  transform: scale(1.02);
}

.tab.active {
  background-color: #153D8A;
  color: white;
  font-weight: bold;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

#wanlink:link {
  text-decoration: none;
}

.form-container {
  background: white;
  padding: 40px;
  margin: 30px auto;
  border-radius: 16px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
  width: 70%;
  max-width: 800px;
  display: flex;
  flex-direction: column;
}

.form-group {
  margin-bottom: 24px;
}

label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #153D8A;
  font-size: 15px;
}

select,
input[type="text"],
textarea {
  width: 100%;
  padding: 12px;
  font-size: 15px;
  border: 1px solid #D0D8E5;
  border-radius: 8px;
  background-color: #F9FAFC;
  box-sizing: border-box;
  transition: border-color 0.2s;
}

select:focus,
input[type="text"]:focus,
textarea:focus {
  border-color: #4A66FF;
  outline: none;
}

textarea {
  height: 150px;
  resize: none;
}

#submitBtn {
  padding: 10px 24px;
  font-size: 16px;
  font-weight: bold;
  border-radius: 8px;
  cursor: pointer;
  background-color: #4A66FF;
  color: white;
  border: none;
  transition: background-color 0.2s ease;
}

#submitBtn:hover {
  background-color: #153D8A;
}
</style>