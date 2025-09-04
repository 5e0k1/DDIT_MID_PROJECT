<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Jua&display=swap"
	rel="stylesheet">
<script>
// 	$(document).ready(function() {
// 		$('.menu-link').on('click', function(e) {
// 			e.preventDefault();
// 			var page = $(this).data('page');

// 			$('#content').load(page, function(response, status, xhr) {
// 				if (status === "error") {
// 					console.log("Error");
// 				}
// 			});
// 		});
// 	});

$('#wan2link').on('click',function(){
	
	document.getElementById('wan2').click();
	
})

$('.inquiry-do').on('click', function() {
	$('#content').load('<%=request.getContextPath()%>/moveController.do?target=inquiry', function (response, status, xhr) {
			if (status === "error") console.log("Error");
	});
})

		$.ajax({
		 	url : '/PlanIt/InquiryUserList.do',
		 	method : 'get',
		 	dataType : 'json',
		 	success : function(data) {
		 		console.log(data);
		 		$('#inquiryList').empty();
		 		data.forEach(item => {
		 			 var answerDiv = '';

		 			  if (item.aDate != null && item.aDate !== '') {
		 			    answerDiv = `<div class="answer">답변완료</div>`;
		 			  }
		 			var list = $(`<div class="listTitle">
		 					<div class="글씨">\${item.qTitle}</div>
		 					\${answerDiv}
		 				</div>
		 				
		 				 <div class="detail" style="display:none">
                        	<p>문의내용: \${item.qContent }</p>
                        	<p>답변제목: \${item.aTitle ? item.aTitle : '답변 준비중입니다.'}</p>
                        	<p>답변내용: \${item.aContent ? item.aContent : ''}</p>
                        	<p>답변일자: \${item.aDate ? item.aDate : ''}</p>
                    	</div>
                    	<p class="날짜">\${item.qDate}</p>
                    	
		 				<hr class="section-divider" />`);
		 			$('#inquiryList').append(list);
		 		});
		 		$('.listTitle').on('click', function() {
		 		    $('.detail').slideUp();

		 		    if (!$(this).next().is(':visible')) {
		 		        $(this).next().slideDown();
		 		    }
		 		});
		 	},
		 	error : function(xhr){
		 		console.log(xhr.status);
		 	}
		 })
</script>
<body style="overflow-x: hidden">
	<!-- 	<div id="content"> -->
	<h5 class="고객문의">1:1 고객문의</h5>
	<div class="tab-menu">
		<a href="#" id="wan2link">
			<div class="tab inquiry-do" >문의하기</div></a>
		<div class="tab active">문의내역</div>
	</div>

	<div class="form-container" id="form-container">
		<h5 class="안내">최근 6개월 이내의 문의 내역만 확인할 수 있습니다.</h5>
		<hr class="section-divider" />
		<div id="inquiryList"></div>


	</div>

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
  gap: 10px;
}

.tab {
  padding: 10px 20px;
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

#wan2link:link {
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

.안내 {
  font-size: 14px;
  color: #666;
  margin-left: 6px;
}

#content .section-divider {
  margin: 20px 0;
  border: none;
  border-top: 1px solid #D0D8E5;
}

.listTitle {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #F9FAFC;
  padding: 16px 20px;
  border: 1px solid #DDE3EB;
  border-radius: 12px;
  margin-bottom: 12px;
  transition: all 0.2s ease;
  cursor: pointer;
}

.listTitle:hover {
  background-color: #f0f7ff;
  border-color: #153D8A;
}

.글씨 {
  font-weight: bold;
  font-size: 16px;
  color: #153D8A;
}

.answer {
  padding: 6px 12px;
  background-color: #4A66FF;
  color: white;
  font-size: 13px;
  font-weight: 600;
  border-radius: 20px;
  white-space: nowrap;
}

.detail {
  background-color: #F1F4FA;
  padding: 20px;
  margin-top: -10px;
  margin-bottom: 20px;
  border-radius: 0 0 12px 12px;
  font-size: 14px;
  color: #333;
  line-height: 1.6;
  display: none;
  border-left: 4px solid #4A66FF;
}

.detail p {
  margin: 6px 0;
}

.날짜 {
  font-size: 12px;
  color: #888;
  margin-left: 6px;
}
</style>