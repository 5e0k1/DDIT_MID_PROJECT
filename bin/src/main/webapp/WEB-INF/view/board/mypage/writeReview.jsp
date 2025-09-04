<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="/PlanIt/resource/css/member/mypage/writeReview.css">

<div class="review-container">
  <h2>여행 후기 작성</h2>
  
  <form id="reviewForm" enctype="multipart/form-data">
      <!-- 여행 계획 선택 -->
    <label for="planSelect">후기 작성할 여행 계획</label>
    <select id="planSelect" name="planNo">
      <option>여행 플랜을 선택하세요</option>
      <!-- 옵션은 JS로 동적 로딩 -->
    </select>

    <!-- 여행 요약 카드 -->
    <div class="plan-summary-card" id="planSummary" style="height: 125px;">

    </div>

    <!-- 후기 제목 -->
    <label for="reviewTitle">후기 제목</label>
    <input type="text" id="reviewTitle" name="reviewTitle" placeholder="후기 제목을 입력해주세요">

    <!-- 평점 -->
    <label>평점</label>
    <div class="rating">
      <!-- 별점: 0.5 단위로 구성 -->
      <input type="radio" id="star10" name="reviewScore" value="10"><label for="star10" title="10점"></label>
      <input type="radio" id="star9" name="reviewScore" value="9"><label for="star9" title="9점"></label>
      <input type="radio" id="star8" name="reviewScore" value="8"><label for="star8" title="8점"></label>
      <input type="radio" id="star7" name="reviewScore" value="7"><label for="star7" title="7점"></label>
      <input type="radio" id="star6" name="reviewScore" value="6"><label for="star6" title="6점"></label>
      <input type="radio" id="star5" name="reviewScore" value="5"><label for="star5" title="5점"></label>
      <input type="radio" id="star4" name="reviewScore" value="4"><label for="star4" title="4점"></label>
      <input type="radio" id="star3" name="reviewScore" value="3"><label for="star3" title="3점"></label>
      <input type="radio" id="star2" name="reviewScore" value="2"><label for="star2" title="2점"></label>
      <input type="radio" id="star1" name="reviewScore" value="1"><label for="star1" title="1점"></label>
    </div>

    <!-- 후기 내용 -->
    <label for="reviewContent">후기 내용</label>
    <textarea id="reviewContent" name="reviewContent" rows="6" placeholder="여행은 어땠나요? 소중한 후기를 남겨주세요"></textarea>

    <!-- 이미지 업로드 -->
    <div class="form-group">
      <label for="imageUpload">사진 첨부 (여러 장 가능)</label>
      <input type="file" id="imageUpload" name="images" accept="image/*" multiple>
      <div id="imagePreview" class="image-preview"></div>
    </div>

    <!-- 등록 버튼 -->
    <button type="button" id="submitBtn" class="submit-btn">후기 등록</button>
  </form>
</div>




<script>
  var userNo = ${userVo.userNo};
  var MAX_FILES = 3;
  var fileList = [];
  var planList = [];

  document.getElementById('imageUpload').addEventListener('change', function(event) {
    const files = event.target.files;

    if (files.length > MAX_FILES) {
      alert(`이미지는 최대 \${MAX_FILES}장까지 업로드할 수 있습니다.`);
      event.target.value = ""; // 선택 취소
      document.getElementById('imagePreview').innerHTML = "";
      return;
    }


    const preview = document.getElementById('imagePreview');
    preview.innerHTML = '';
    Array.from(event.target.files).forEach(file => {
      const reader = new FileReader();
      reader.onload = e => {
        const img = document.createElement('img');
        img.src = e.target.result;
        preview.appendChild(img);
      };
      reader.readAsDataURL(file);
    });
  });


  
  
  // 플랜 불러와서 option 넣어주기 #planSelect
$.ajax({
  url : '/PlanIt/userScheduleList.do',
  method : 'POST',
  data : {userNo : userNo},
  dataType : 'json',
  success : function(data){
    fileList = data.fileList;
    planList = data.planList;
    console.log(fileList);
    console.log(planList);
    $.each(planList, function(i, plan){
      var planName = plan.planName;
      if(planName == '' || planName ==null){
        planName = `일정 이름 없습니다. 여행지 : \${plan.regionName}`;
      }
      var optionTag = `
          <option value="\${plan.planNo}" data-list-idx="\${i}">\${planName}</option>
      `;
      $('#planSelect').append(optionTag);

    })
  },
  error : function(xhr){
    console.log(xhr.status);
  },
});

// 플랜 option 선택하면 카드내용 변경
$('#planSelect').on('change', function(){
  $('#planSummary').empty();
  if(this.value== null || this.value=='') return;
  var checkedOption = $(this).find('option:selected');
  var listIdx = checkedOption.data('list-idx');

  var imgUrl = '/upload/'+fileList[listIdx].fileSaveName;
  var plan = planList[listIdx];
  var planName = plan.planName;
  if(planName == '' || planName ==null){
    planName = `PLANIT 일정 \${plan.planNo}`;
  }

  var selectedPlan = `
    <img src="\${imgUrl}" alt="대표 이미지" id="planImage">
    <div class="plan-info">
      <h3 id="planTitle">\${planName}</h3>
      <p id="planDescription">
        여행지 : \${plan.regionName}<br>
        여행기간 : \${plan.planDate.slice(0,10)} ~ \${plan.planChangeDate.slice(0,10)}
      </p>
    </div>
  `;
  $('#planSummary').append(selectedPlan);
  
})


$('#submitBtn').on('click', function(){
  var reviewTitle = $('#reviewTitle').val();
  var reviewContent = $('#reviewContent').val();
  var reviewScore = $('input[name="reviewScore"]:checked').val();
  var planNo = $('#planSelect').val();

  if(reviewTitle == null || reviewTitle == ''){
    alert('후기 제목을 입력해주세요.');
    return;
  }
  if(reviewContent == null || reviewContent == ''){
    alert('후기 내용을 입력해주세요.');
    return;
  }
  if(reviewScore == null || reviewScore == ''){
    alert('평점을 선택해주세요.');
    return;
  }
  if(planNo == null || planNo == ''){
    alert('여행 계획을 선택해주세요.');
    return;
  }

  // 폼 데이터 생성
  var formData = new FormData(document.getElementById('reviewForm'));

  $.ajax({
    url : '/PlanIt/mypage/writeReview.do',
    method : 'POST',
    data : formData,
    contentType: false,
    processData: false,
    enctype: 'multipart/form-data',
    dataType : 'json',
    success : function(res){
      if(res.flag == '성공'){
        alert('후기가 등록되었습니다.');
        document.getElementById('reviewForm').reset(); // 폼 초기화
        document.getElementById('imagePreview').innerHTML = ""; // 이미지 미리보기 초기화
        $('#planSummary').empty(); // 카드 내용 초기화
        document.getElementById('reviewPageBtn').click(); // 후기 페이지로 이동
      }else{
        alert('후기 등록에 실패했습니다. 다시 시도해주세요.');
      }
    },
    error : function(xhr){
      console.log(xhr.status);
      alert('후기 등록에 실패했습니다. 다시 시도해주세요.');
    },
  });
})
</script>