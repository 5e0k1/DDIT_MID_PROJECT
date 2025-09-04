<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	UserVo userVo = (UserVo)request.getSession().getAttribute("userVo");	

	int userNo = userVo.getUserNo();
	
%>
<link rel="stylesheet" href="/PlanIt/resource/css/member/mypage/plan.css">   
<script>
	console.log('일정확인 페이지');
	
var fileList = [];
var planList = [];


	function toggleDropdown(button) {
  const dropdown = button.parentElement;
  dropdown.classList.toggle('open');
  
  // 다른 드롭다운은 닫기
  document.querySelectorAll('.dropdown').forEach(el => {
    if (el !== dropdown) el.classList.remove('open');
  });
}

// 바깥 클릭 시 메뉴 닫기
document.addEventListener('click', function (e) {
  if (!e.target.closest('.dropdown')) {
    document.querySelectorAll('.dropdown').forEach(el => el.classList.remove('open'));
  }
});
	
	$.ajax({
		url : '/PlanIt/userScheduleList.do',
		method : 'post',
		data : {"userNo" : '<%=userNo%>'},
		dataType : 'json',
		success : function(res) {
			$("#schedule-container").empty();
			
			fileList = res.fileList;
			planList = res.planList;
			console.log(fileList);
			console.log(planList);
			$.each(planList, function(i, plan) {
				var imgPath = "/upload/" + fileList[i].fileSaveName;
				var planName = plan.planName;
				if(planName == null || planName ==""){
					planName = "나의 일정";
				}

				var transportation = "";
				if(plan.vehicle == 0){
					transportation = "대중교통";
				}else if(plan.vehicle == 1){
					transportation = "자가";
				}

				var scheduleCard = `
					<div class="schedule-card" data-plan-no="\${plan.planNo}">
						<div class="schedule-image">
							<img src="\${imgPath}" alt="대표 이미지">
						</div>
						<div class="schedule-content">
							<div class="schedule-header">
								<h3 class="schedule-title" onclick="viewPlanDetail(\${plan.planNo})">\${planName}</h3>
								<div class="dropdown">
									<button class="dropdown-toggle" onclick="toggleDropdown(this)">⋯</button>
									<ul class="dropdown-menu">
										<li onclick="viewPlanDetail(\${plan.planNo}\, \${i})">상세보기</li>
										<li onclick="renamePlan(\${plan.planNo}\, \${i})">일정이름변경</li>
										<li onclick="deletePlan(\${plan.planNo}\, \${i})">삭제</li>
										<li onclick="sharePlan(\${plan.planNo}\, \${i})">공유</li>
										<li onclick="writeReview(\${plan.planNo}\, \${i})">후기작성</li>
									</ul>
								</div>
							</div>
							<h4 class="schedule-title2">여행지 : \${plan.regionName}</h4>
							<p class="schedule-dates">\${plan.planDate.slice(0,10)} ~ \${plan.planChangeDate.slice(0,10)}</p>
							<p class="schedule-info">
								🚗 이동수단: \${transportation} &nbsp;|&nbsp; 📍 장소 수: \${plan.planDetailList.length}곳
							</p>
						</div>
					</div>
				`;
				$("#schedule-container").append(scheduleCard);
			})
		},
		error : function(xhr){
			console.log(xhr.status);
			console.log(xhr.responseText);
		}
	});

	function viewPlanDetail(planNo, i) {
		//alert(i + "번째 일정의 상세보기 클릭됨");

		window.open("http://localhost:28080/PlanIt/itinerary.do?planNo="+planNo, "_blank");
	}

	function renamePlan(planNo, i) {
		//일정 이름 클릭이벤트 제거
		$('.schedule-card[data-plan-no="' + planNo + '"]').find('.schedule-title').attr('onclick', '');

		$(this).blur();
		//드롭다운 메뉴 닫기
		$('.dropdown').removeClass('open');
		// 일정 이름을 편집 가능하도록 설정
		$('.schedule-card[data-plan-no="' + planNo + '"]').find('.schedule-title').attr('contenteditable', true).focus();

		// 엔터키 누르면 편집 종료
		$('.schedule-card[data-plan-no="' + planNo + '"]').find('.schedule-title').on('keydown', function(e) {
			if (e.key === 'Enter') {
				$(this).blur(); // 포커스 해제
			}
		});
		// 포커스 해제 시 AJAX 요청으로 일정 이름 변경
		$('.schedule-card[data-plan-no="' + planNo + '"]').find('.schedule-title').on('blur', function() {
			// 일정 이름 onclick 이벤트 복원
			$('.schedule-card[data-plan-no="' + planNo + '"]').find('.schedule-title').attr('onclick', 'viewPlanDetail(' + planNo + ')');
			var newPlanName = $(this).text();
			console.log(newPlanName)
			if (newPlanName.trim() === "") {
				alert("일정 이름을 입력해주세요.");
				// 일정 이름란 일정이름없음 으로 변경
				$(this).text("일정이름없음");
				$(this).attr('contenteditable', false); // 편집 불가능하도록 설정
				return;
			}

			// AJAX 요청으로 일정 이름 변경
			
			$.ajax({
				url : '/PlanIt/mypage/updatePlanName.do',
				method : 'POST',
				data : {planName : newPlanName, planNo : planNo},
				dataType : 'json',
				success : function(res){
					if(res.flag == '성공'){
						console.log('이름변경 완료');
					}else{
						alert('이름변경 실패! 다시 확인해주세요.')
					}
				},
				error : function(xhr){
					console.log(xhr.status);
					alert('이름변경 실패! 다시 확인해주세요.')
				},
			})
		});
	}

	function deletePlan(planNo, i) {
		var check = confirm('삭제 시 복구 불가능합니다. 정말로 삭제하시겠습니까?');
		if(!check) return;

		$.ajax({
			url : '/PlanIt/mypage/deletePlan.do',
			method : 'POST',
			data : {planNo : planNo},
			dataType : 'json',
			success : function(res){
				if(res.flag=='성공'){
					$('.schedule-card[data-plan-no="' + planNo + '"]').remove();
					alert('삭제완료');
				}else{
					alert('삭제실패! 다시 확인해주세요.');
				}
			},
			error : function(xhr){
				alert('삭제실패! 다시 확인해주세요.');
				console.log(xhr.status)
			}
		})
	}

	function sharePlan(planNo, i) {
		//alert("공유하기 기능은 준비중입니다.");
		var link = "http://localhost:28080/PlanIt/itinerary.do?planNo="+planNo;
		openShareModal(link);
	}

	function writeReview(planNo, i) {
		alert("후기작성 기능은 준비중입니다.");
	}


	/* 공유 링크 모달 컨트롤 */
function openShareModal(link) {
  document.getElementById('shareLink').value = link;
  document.getElementById('shareModal').style.display = 'flex';
}

function closeShareModal() {
  document.getElementById('shareModal').style.display = 'none';
}

function copyToClipboard() {
  const input = document.getElementById('shareLink');
  input.select();
  input.setSelectionRange(0, 99999);
  document.execCommand('copy');
  alert("링크가 복사되었습니다!");
}
	</script>   

<!-- 공유 모달 오버레이 -->
<div class="modal-overlay" id="shareModal">
  <div class="modal-content">
    <div class="modal-header">
      <span>공유 링크</span>
      <button class="modal-close" onclick="closeShareModal()">×</button>
    </div>
    <div class="modal-body">
      <input type="text" id="shareLink" readonly value="https://planit.com/share/abcd1234" />
      <button class="copy-btn" onclick="copyToClipboard()">복사</button>
    </div>
  </div>
</div>

<div class="문구">나의 일정</div>
<hr class="section-divider" />
<div id="schedule-container" class="schedule-container regionImg">
  <!-- 일정 카드 예시 -->
  <div class="schedule-card">
		<div class="schedule-image">
			<img src="" alt="대표 이미지">
		</div>
		
		<div class="schedule-content">
			<div class="schedule-header">
				<h3 class="schedule-title" onclick="viewPlanDetail(10001)">[서울] 봄맞이 데이트 코스</h3>
				<div class="dropdown">
					<button class="dropdown-toggle" onclick="toggleDropdown(this)">⋯</button>
					<ul class="dropdown-menu">
						<li onclick="viewPlanDetail(10001)">상세보기</li>
						<li onclick="renamePlan(10001)">일정이름변경</li>
						<li onclick="deletePlan(10001)">삭제</li>
						<li onclick="sharePlan(10001)">공유</li>
						<li onclick="writeReview(10001)">후기작성</li>
					</ul>
				</div>
			</div>
			<p class="schedule-dates">2025.04.10 ~ 2025.04.12</p>
			<p class="schedule-info">
				🚗 이동수단: 자가 &nbsp;|&nbsp; 📍 장소 수: 5곳
			</p>
		</div>
	</div>
</div>





 