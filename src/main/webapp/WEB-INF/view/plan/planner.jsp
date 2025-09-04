<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">

<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>여행 지역 선택</title>
<link rel="stylesheet" href="styles.css">
<script src="https://cdn.jsdelivr.net/npm/sortablejs@latest/Sortable.min.js"></script>
<script src="http://code.jquery.com/jquery-latest.min.js"></script>
<script src="<%= request.getContextPath() %>/js/planner/jquery-sortable.js"></script>
<script src="<%= request.getContextPath() %>/js/planner/itinerary.js"></script>
<script src="<%= request.getContextPath() %>/js/planner/userscript.js"></script>
<script type="text/javascript" src="https://dapi.kakao.com/v2/maps/sdk.js?appkey=97bcc5b647ab347118915e69a19837c9"></script>
<script>
   // 주소의 '지역번호'를 가져옴
   let searchParams = new URLSearchParams(location.search);
   let regionNum = searchParams.get('name');
   let regionName = '<%= request.getAttribute("regionName") %>';
   // 여행 시작일과 종료일
   let planStartDate = null;
   let planEndDate = null;

   // 여행 이동수단
   let planvehicle = 0;

   // 장소 타입 기본값
   let placeType = 5;

   // 맵 생성
   var map = "";

   // 장소의 부모번호
   var regionPnum = '<%= request.getAttribute("regionPno") %>';

   let markers = {};
   let overlays = {};

   let linePath = {}; // 날짜별로 경로를 저장
   let polylines = []; // 그려진 선들을 저장하여 필요시 제거할 수 있도록

   $(function () {
      let today = new Date();
      let yyyy = today.getFullYear();
      let mm = String(today.getMonth() + 1).padStart(2, '0');
      let dd = String(today.getDate() + 1).padStart(2, '0');
      let minDate = `\${yyyy}-\${mm}-\${dd}`;
      $('#daySelector').attr('min', minDate);

      // 다이나믹 패널에 리스트 불러오는 함수
      ListServer(regionNum, placeType, regionPnum);

      // 지도 표시를 위한 X, Y좌표 불러오는 함수
      getRegionXY(regionNum, function (x, y) {
         if(regionPnum == 0 && regionNum > 8) levels = 9;
         else levels = 5;

         let mapContainer = document.getElementById('map-section');
         var options = { //지도를 생성할 때 필요한 기본 옵션
            center: new kakao.maps.LatLng(y, x), //지도의 중심좌표.
            level: levels //지도의 레벨(확대, 축소 정도)
         };
   
         map = new kakao.maps.Map(mapContainer, options); //지도 생성 및 객체 리턴
      });

      $(document).on('click', '.place-info-box', function() {
         let placeId = $(this).siblings('.place-add-btn').attr('id');

         getRegionXY(placeId, function(x, y) {
         // 이동할 위도 경도 위치를 생성합니다 
            var moveLatLon = new kakao.maps.LatLng(y, x);
            map.setLevel(2);
            map.panTo(moveLatLon);   
         })
      })

      $(document).on('click', '.hotel-info-box', function() {
         let placeId = $(this).siblings('.hotel-add-btn').attr('id');

         getRegionXY(placeId, function(x, y) {
         // 이동할 위도 경도 위치를 생성합니다 
            var moveLatLon = new kakao.maps.LatLng(y, x);
            map.setLevel(2);
            map.panTo(moveLatLon);   
         })
      })

      // 장소의 타입 선택시 해당 타입의 리스트를 불러오는 함수
      $(document).on('click', '.place-type', function () {
         placeType = $(this).data('type');
         
         ListServer(regionNum, placeType, regionPnum);
		});
      
      // 장소 추가 함수
      $(document).on('click', '.place-add-btn', function() {
         let placeId = $(this).attr('id');
         let placeName = $(this).parent('.place-item').find('.place-name').text();
         let imgsrc = $(this).parent('.place-item').find('.place-img').attr('src');
         let addr = $(this).parent('.place-item').find('.place-addr').data('addr');
         let url = $(this).parent('.place-item').find('a').attr('href');

         $('#timeSelectorModal').css('display', 'block');
         $('.modal-plan-date').html('여행기간 : ' + formetDate(planStartDate) + ' ~ ' + formetDate(planEndDate));

         createTimeModal(this, planStartDate, planEndDate, function (start, end, date) {
            addPlanItem(placeId, imgsrc, placeName, addr, start, end, date, planStartDate, url);

            addPlaceMapApi(placeId, placeName, url);
         });

         cleanPlanData();
      });

      // 장소 삭제 함수
      $(document).on('click', '.plan-delete-btn', function() {
         let placeId = $(this).closest('.add-place-item').data('id');
         let date = $(this).closest('.add-place-item').data('date');
         let start = $(this).closest('.add-place-item').data('start');
         $(this).closest('.add-place-item').remove();

         if(markers[placeId]) {
            markers[placeId].setMap(null);
            delete markers[placeId];
         }

         if(overlays[placeId]) {
            overlays[placeId].setMap(null);
            delete overlays[placeId];
         }

         if($('.add-place-item').length > 0) {
            $('#togglePlanBtn').css('display', 'flex');
            $('.plan-container').css('display', 'flex');
         } else {
            $('#togglePlanBtn').css('display', 'none');
            $('.plan-container').css('display', 'none');
         }
      });

      // 장소 수정 함수
      $(document).on('click', '.time-modify-btn', function() {
         let target = $(this).closest('.add-place-item');

         let placeId = target.data('id');
         let placeName = target.find('.add-plan-name').text();
         let imgsrc = target.find('.place-img').attr('src');
         let addr = target.data('addr');
         let url = target.data('url');

         $('#timeSelectorModal').css('display', 'block');
         $('.modal-plan-date').html('여행기간 : ' + formetDate(planStartDate) + ' ~ ' + formetDate(planEndDate));
         createTimeModal(this, planStartDate, planEndDate, function(start, end, date) {
            addPlanItem(placeId, imgsrc, placeName, addr, start, end, date, planStartDate, url);
            target.remove();
         });
      });

      // 장소 갯수 확인 및 숙소 선택으로 넘기는 함수
      $(document).on('click', '.next-btn', function() {
         let placeCnt = $('.plan-container .add-place-item').length;
         let dategap = getDateGap();
         //장소 조건 확인용 사용시 주석 풀어야 함
         if (placeCnt < (dategap)) {
            alert('방문 장소의 수가 부족합니다. 최소 ' + (dategap) + '개 이상 선택해야 합니다.');
            return; 
         }
         $('#togglePlanBtn').css('display', 'none');
         $('.plan-container').css('display', 'none');
         
         HotelListServer(regionNum, 4, regionPnum);
      });

      // 숙소 추가 함수
      $(document).on('click', '.hotel-add-btn', function() {
         let hotelId = $(this).attr('id');
         let hotelName = $(this).parent('.hotel-item').find('.hotel-name').text();
         let imgsrc = $(this).parent('.hotel-item').find('.hotel-img').attr('src');
         let addr = $(this).parent('.hotel-item').find('.hotel-addr').data('addr');
         let url = $(this).parent('.hotel-item').find('a').attr('href');

         let gap = getDateGap();

         if($('.hotelCard').length == (gap-1)) {
            alert('여행 기간보다 숙소의 수가 많습니다.');
            return;
         }

         addHotelItem(hotelId, imgsrc, hotelName, addr, planStartDate, planEndDate, url);

         addPlaceMapApi(hotelId, hotelName, url);
      });

      // 숙소 삭제 함수
      $(document).on('click', '.hotel-delete-btn', function() {
         let hotelId = $(this).closest('.add-hotel-item').data('id');
         $(this).closest('.hotelCard').remove();

         if(markers[hotelId]) {
            markers[hotelId].setMap(null);
            delete markers[hotelId];
         }

         if(overlays[hotelId]) {
            overlays[hotelId].setMap(null);
            delete overlays[hotelId];
         }

         updateCardOrder();
         if($('.hotelCard').length > 0) {
            $('#toggleHotelBtn').css('display', 'flex');
            $('.hotel-container').css('display', 'flex');
         }
         else {
            $('#toggleHotelBtn').css('display', 'none');
            $('.hotel-container').css('display', 'none');
         }
      });

      $(document).on('click', '.plan-submit', function() {
         let gap = getDateGap();

         if ($('.hotelCard').length < gap-1) {
            alert('숙소의 수가 부족합니다.')
            return;
         }

         $('#vehicleSelectModal').css('display', 'block');
      });

      $('.vehicle-option').click(function() {
         $('.vehicle-option').removeClass('active'); // 모든 버튼 active 해제
         $(this).addClass('active');                 // 클릭한 버튼 active 추가
      });

      $('.closeButton').on('click', function() {
         $('#vehicleSelectModal').css('display', 'none');
      });

      $('.vehicle-selectButton').on('click', function() {
         planvehicle = $(this).closest('.vehicle-modal-content').find('.vehicle-option.active').data('vehicle');
         $('#vehicleSelectModal').css('display', 'none');
         let dategap = getDateGap();
         CompletePlan(planStartDate, -1, dategap,regionName);
      });
      
      $(document).on('click', '.planDays', function() {
         clickDate = $(this).data('date');
         let dategap = getDateGap();
         CompletePlan(planStartDate, clickDate, dategap, regionName);
      });
      
      $(document).on('click', '.plan-save', function() {
         LoginCheck(regionNum, planStartDate, planEndDate, planvehicle);
      });

      function getDateGap() {
         return Math.floor((planEndDate - planStartDate) / (1000 * 60 * 60 * 24) + 1);
      }

      //클릭 가능한 개체로 변경
      new Sortable(document.querySelector('.hotelCardList'), {
         animation: 150,
         ghostClass: '',
         onEnd: function() {updateCardOrder();}
      });

      $('#togglePlanBtn').on('click', function(){
         let container = $('.plan-container');
         let icon = $('#toggleIcon');

         if (container.is(':hidden')) {
            container.show();
            icon.html(`<polyline points="12 18 6 12 12 6"/>`); // chevron-left
            map.relayout();
         } else {
            container.hide();
            icon.html(`<polyline points="7 18 13 12 7 6"/>`); // chevron-right
            map.relayout();
         }
      });

      $('#toggleHotelBtn').on('click', function(){
         let container = $('.hotel-container');
         let icon = $('#toggleHotelIcon');

         if (container.is(':hidden')) {
            container.show();
            icon.html(`<polyline points="12 18 6 12 12 6"/>`); // chevron-left
         } else {
            container.hide();
            icon.html(`<polyline points="7 18 13 12 7 6"/>`); // chevron-right
         }

         map.relayout();
      });


	});

</script>
</head>

<body>
<div class="layout-container">
   <nav class="side-nav">
      <div class="logo-box">
         <a href="main.do">
            <img src="/PlanIt/resource/img/logo.png" alt="로고" class="logo">로고</img>
         </a>
      </div>

      <!-- Step div -->
      <div class="step-wrapper">
         <div class="step step1">
            <div class="title">STEP 1</div>
            <div class="subtitle">상세지역</div>
         </div>
         <div class="step step2">
            <div class="title">STEP 2</div>
            <div class="subtitle">장소</div>
         </div>
         <div class="step step3">
            <div class="title">STEP 3</div>
            <div class="subtitle">숙소 설정</div>
         </div>
      </div>
   </nav>

   <!-- 동적 패널 -->
   <aside class="middle-panel">

      <!-- 지역 타이틀 -->
      <h1 class="region-name"><%= request.getAttribute("regionName") %></h1>
      <!-- <button class="console-btn">배열 저장 확인용 버튼</button> -->
      <!-- <input type="text" class="search-input" placeholder="검색"> -->
      <div class="dynamic-panel">
      <!-- 동적으로 지역-장소-숙소가 변경되야함 -->
      </div>

   </aside>
   
   <div class="plan-container"><!-- add-btn 누른 장소들 --></div>
   <div class="hide-btn" id="togglePlanBtn">
      <svg id="toggleIcon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
         <polyline points="15 18 9 12 15 6"/>
      </svg>
   </div>
   <div class="hotel-container">
      <div class="hotel-date"></div>
      <div class="hotelCardList"></div>
   </div>
   <div class="hide-btn" id="toggleHotelBtn">
      <svg id="toggleHotelIcon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
         <polyline points="15 18 9 12 15 6"/>
      </svg>
   </div>

   <!-- 우측 지도 영역 -->
   <div id="map-section"><!-- 지도 API 들어갈 영역 --></div>
</div>

<!-- 활동 시간 선택 모달 영역 -->
<div id="timeSelectorModal" class="modal">
   <div class="modal-content">
      <h2>방문 시간 선택</h2>
      <div class="modal-plan-date"></div>
      <div class="time-picker-wrapper">
         <div class="add-place-name"><!-- 선택 장소명 --></div>
         <div class="time-picker"> 
            <div class="day-picker-item">
               <label for="daySelector">방문 날짜</label>
               <input type="date" id="daySelector" name="daySelector">
            </div>
            <div class="time-picker-item">
               <div class="time-input">
                  <label for="startTime">시작 시간</label>
                  <input type="time" id="startTime" name="startTime">
               </div>
               <div class="time-input">
                  <label for="endTime">종료 시간</label>
                  <input type="time" id="endTime" name="endTime">
               </div>
            </div>
         </div>
      </div>
      <div class="sel-btn-div">
         <button class="selectButton" id="submitTime">선택</button>
      </div>
   </div>
</div>

<!-- 날짜 선택 모달 영역 -->
<!-- 현재 month를 전역변수로 남기고, 다음, 이전버튼에 따라서 변경되게 할 것 -->
<div id="dateRangePickerModal" class="modal">
   <div class="modal-content">
      <div class="calendar-header">
         <button class="calendar-nav" id="prevMonthBtn">‹</button>
         <h2>여행 기간 선택</h2>
         <button class="calendar-nav" id="nextMonthBtn">›</button>
       </div>

      <!-- 월 표시 공간 -->
      <div class="date-picker-wrapper">
         <div class="month-container" id="currentMonthContainer"></div>
         <div class="month-container" id="nextMonthContainer"></div>
      </div>

      <!-- 취소, 초기화 버튼 -->
      <div class="sel-btn-div">
         <button class="selectButton" id="submitDate">선택</button>
      </div>
   </div>
</div>

<!-- 이동수단 선택 모달 -->
<div id="vehicleSelectModal" class="modal">
   <div class="vehicle-modal-content">
     <div class="vehicle-title">이동수단 선택</div>
     <div class="vehicle-subtitle">여행 시 이용하실 이동수단을 선택해주세요.</div>
 
     <div class="vehicle-picker-wrapper">
       <button class="vehicle-option active" id="publicTransportBtn" data-vehicle="0">
         <!-- 대중교통 아이콘 (지하철 모양) -->
         <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
         <path d="M4 6 2 7"/>
         <path d="M10 6h4"/>
         <path d="m22 7-2-1"/>
         <rect width="16" height="16" x="4" y="3" rx="2"/>
         <path d="M4 11h16"/>
         <path d="M8 15h.01"/>
         <path d="M16 15h.01"/>
         <path d="M6 19v2"/>
         <path d="M18 21v-2"/>
      </svg>
         
         <div class="option-label">대중교통</div>
       </button>
 
       <button class="vehicle-option" id="privateCarBtn" data-vehicle="1">
         <!-- 승용차 아이콘 (자동차 모양) -->
         <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
            <path d="m21 8-2 2-1.5-3.7A2 2 0 0 0 15.646 5H8.4a2 2 0 0 0-1.903 1.257L5 10 3 8"/>
            <path d="M7 14h.01"/>
            <path d="M17 14h.01"/>
            <rect width="18" height="8" x="3" y="10" rx="2"/>
            <path d="M5 18v2"/>
            <path d="M19 18v2"/>
         </svg>
         <div class="option-label">승용차</div>
       </button>
     </div>
 
     <div class="vehicle-btn-div">
       <button class="closeButton">닫기</button>
       <button class="vehicle-selectButton">일정생성</button>
     </div>
   </div>
</div>

<div id="loading-overlay" style="display:none;">
   <div class="loading-spinner"></div>
   <p>이동 시간을 계산 중입니다. 잠시만 기다려주세요...</p>
</div>

</body>
<style>
/* === 공통 === */
* {
   box-sizing: border-box;
}

input {
   font-family: 'Noto Sans CJK KR', sans-serif;
}

.info-window {
   padding: 5px 10px;
   background-color: white;
   border-radius: 5px;
   font-size: 15px;
   margin-bottom: 100px;
   box-shadow: 0px 0px 3px;
}

.center {
   font-size: 10px;
}

body, html {
   margin: 0;
   padding: 0;
   height: 100%;
}

.layout-container {
   display: flex;
   height: 100vh;
}

.img-wrapper {
    width: 100px;
    height: 100px;
    overflow: hidden;
    flex-shrink: 0;
    border-radius: 8px;
}

.place-img, .hotel-img, .regionimg, .logo, .region-item-img{
   width: 100%;
   height: 100%;
   object-fit: cover;
}

.next-btn, .plan-submit, .plan-save {
   width: 80px;
   height: 35px;
   background-color: #eee;
   border: none;
   border-radius: 8px;
   font-size: 14px;
   cursor: pointer;
   box-shadow: 0px 4px 5px -2px;

   background-color: #2563EB;
   color: white;
   transition: 0.2s ease;
}

.next-btn:hover,
.plan-submit:hover,
.plan-save:hover {
  background-color: #1D4ED8;
}
/* === 공통 === */

/* === 사이드 네비게이션 === */
.side-nav {
   width: 110px;
   min-width: 100px;
   display: flex;
   flex-direction: column;
   align-items: center;
   padding: 20px 0;
   border-right: 1px solid #E2E8F0;
   background-color: #E5EAF0;
}

.logo-box {
    width: 110px;
    height: 110px;
    overflow: hidden;
    border-radius: 8px;
}

.step-wrapper {
   flex-grow: 1;
   display: flex;
   flex-direction: column;
   align-items: center;
   justify-content: center;
   gap: 20%;
   overflow : auto;
}

.step {
   text-align: center;
   font-size: 12px;
   color: #4B5563;
}

.step.active {
   color: #1E293B;
   font-weight: bold;
   border-left: 4px solid #2563EB;
   padding-left: 8px;
}

.step .title {
   font-size: 17px;
   margin-bottom: 4px;
}
.step.active .title {
   font-size: 19px;
}

.step .subtitle {
   font-size: 14px;
}
.step.active .subtitle {
   font-size: 16px;
}
/* === 사이드 네비게이션 === */

/* === 중앙 지역 선택 패널 === */
.middle-panel {
   width: 600px;
   min-width: 600px;
   padding: 24px;
   display: flex;
   flex-direction: column;
   background-color: #F9FAFB;
   border-right: 1px solid #eee;
   padding: 20px;
   box-shadow: 2px 0 8px rgba(0,0,0,0.05);
}

.region-name {
   font-size: 30px;
   font-weight: 700;
   color: #1e3a8a; /* 메인 포인트 블루 */
   margin-bottom: 40px;
   margin-left : 10px;
   padding-left: 10px;
   border-left: 4px solid #3b82f6; /* 강조선 */
}

.search-input {
   padding: 10px;
   background-color: #f3f4f6;
   border: none;
   border-radius: 8px;
   box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
   margin-bottom: 15px;
   font-size: 14px;
}

.dynamic-panel {
   display: flex;
   flex-direction: column;
   gap: 20px;
}
/* === 중앙 지역 선택 패널 === */

/* === 다이나믹 패널 요소 === */
/* === 지역 타입 요소 === */
.place-type-btn {
   display: flex;
   gap: 15px;
   padding-left: 10px;
}

.place-type {
   padding: 5px 13px;
   font-size: 18px;
   cursor: pointer;

   border: 1px solid #ccc;
   border-radius: 6px;
   background-color: white;
   color: #333;
   transition: 0.2s ease;
}

.place-type.active {
   background-color: #2563EB;
   color: white;
   font-weight: bold;
   font-size: 19px;
   border: none;
   transition: 0.2s ease;
}

.place-type:hover {
   background-color: #1D4ED8;
   color: white;
}
/* === 지역 타입 요소 === */

/* === 장소, 호텔 리스트 === */
.place-list, .hotel-list {
   flex-grow: 1;
   overflow-y: auto;
   padding-right: 6px;
   display: flex;
   flex-direction: column;
   gap: 10px;
}

.place-list {
   max-height: calc(100vh - 280px);
}

.hotel-list {
   max-height: calc(100vh - 220px);
}

/* === 장소 아이템 === */
.place-item,
.hotel-item {
   display: flex;
   gap: 12px;
   align-items: center;
   padding: 15px 20px;
   justify-content: space-between;
   margin: 10px;
   background-color: #fff;
   border: 1px solid #CBD5E1;
   border-radius: 10px;
   box-shadow: 0 4px 10px rgba(0,0,0,0.04);
}

.place-item:hover,
.hotel-item:hover {
  border-color: #2563EB;
  box-shadow: 0 0 10px rgba(37, 99, 235, 0.15);
  cursor: pointer;
}

.place-info-box,
.hotel-info-box {
   display: flex;
   gap: 20px;
   align-items: center;
   width: 100%;
}

.place-name,
.hotel-name {
   font-weight: 600;
   font-size: 18px;
   margin-bottom: 5px;
   color: #1E293B;
}

.place-addr,
.hotel-addr {
   font-size: 14px;
   color: #666;
   margin-bottom: 10px;
}

.place-info a {
   display: contents;
   font-size: 14px;
   font-weight: bold;
   color: #002181;
}

.button-div {
   margin-left: auto;
}
/* === 장소 아이템 === */

/* === 담은 장소 아이템 === */
.plan-container,
.hotel-container {
   width: 500px;
   display: none;
   flex-direction: column;
   overflow-y: auto;
   background-color: #F3F4F6;
}

.hide-btn {
  width: 20px;
  background-color: #002181;
  display: none;
  justify-content: center;
  align-items: center;
  border-radius: 4px 0 0 4px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.hide-btn:hover {
  background-color: #1D4ED8;
}

.hide-btn svg {
  stroke: #fff;
  width: 18px;
  height: 20px;
}

.plan-container .img-wrapper {
   width: 80px;
   height: 80px;
}

.add-place-item {
   display: flex;
   align-items: center;
   gap: 20px;
   margin: 20px;
   padding: 18px 22px;
   background-color: #ffffff;
   border-radius: 15px;
   box-shadow: 0 6px 16px rgba(0, 0, 0, 0.06);
   border-left: 6px solid #2563EB; /* 포인트 컬러 */
   transition: box-shadow 0.2s ease;
}

.add-place-item:hover {
  box-shadow: 0 6px 14px rgba(0, 0, 0, 0.08);
}

.plan-date {
   font-size: 16px;
   font-weight: bold;
   color: #1E293B;
   margin-bottom: 5px;
}

.add-plan-name {
   font-size: 16px;
   font-weight: bold;
   color: #1E293B;
   margin-bottom: 7px;
}

.plan-time {
   font-size: 14px;
   color: #666;
   margin-bottom: 10px;
}

.add-place-btn-set {
   display: flex;
   flex-direction: column;
   justify-content: center;
   align-items: center;
   gap: 8px;
   margin-left: auto;
}

.place-add-btn, .hotel-add-btn {
   background-color: white;
   border: 1px solid #ccc;
   border-radius: 6px;
   padding: 4px;
   display: flex;
   align-items: center;
   justify-content: center;
   transition: background-color 0.2s;
   cursor: pointer;
   width: 36px;
   height: 36px;
   box-sizing: border-box;
}

.time-modify-btn,
.plan-delete-btn,
.hotel-delete-btn {
  background-color: white;
  border: 1px solid #ccc;
  border-radius: 6px;
  padding: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: background-color 0.2s;
  cursor: pointer;
  width: 32px;
  height: 32px;
  box-sizing: border-box;
}

.hotel-delete-btn {
   margin-left: auto;
}

.place-add-btn:hover,
.hotel-add-btn:hover,
.time-modify-btn:hover,
.plan-delete-btn:hover,
.hotel-delete-btn:hover {
  background-color: #dceeff; /* 연한 파랑 */
}

.feather {
  stroke: #333;
}

/* === 담은 장소 아이템 === */

/* === 호텔 아이템 === */
/* === 담은 호텔 아이템 === */
.hotel-container {
   width: 500px;
   display: none;
   flex-direction: column;
   overflow-y: auto;
   background-color: #EFEFEF;
}

.hotel-date {
  font-size: 18px;
  font-weight: 600;
  color: #1e3a8a;
  background-color: #e6f0ff;
  padding: 8px 16px;
  border-radius: 8px;
  margin: 20px;
  display: inline-block;
}

.hotelCard {
  display: flex;
  flex-direction: column;
  gap: 8px;
  background-color: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
  padding: 12px;
  margin: 20px;
  transition: box-shadow 0.2s ease, transform 0.2s ease, background-color 0.2s ease;
}

.day-label {
   display: inline-block;
  background-color: #e6f0ff;
  color: #1d4ed8;
  font-size: 14px;
  font-weight: 600;
  padding: 4px 12px;
  border-radius: 999px;
  margin-bottom: 10px;
}

.hotelCard:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* 깊이감 있는 그림자 */
  transform: translateY(-2px);               /* 약간 떠오르는 느낌 */
  background-color: #f8faff;                 /* 살짝 다른 배경색으로 강조 */
}

.hotelCard span {
   font-size: 19px;
   font-weight: bold;
}

.add-hotel-item {
   display: flex;
   align-items: center;
   justify-content: space-between;
   gap: 20px;
   background-color: #f9f9f9;
   border-radius: 8px;
   padding: 10px 14px;
   box-shadow: 0 1px 4px rgba(0,0,0,0.05);
}

.add-hotel-name {
   font-weight: bold;
   font-size: 18px;
   margin-left: 8px;

   flex-grow: 1;
   color: #333;
   overflow: hidden;
   text-overflow: ellipsis;
}
/* === 담은 호텔 아이템 === */
/* === 장소, 호텔 리스트 === */

/* === 지역 리스트 === */
.location-list {
  overflow-y: auto;
  padding-right: 6px;
  max-height: 80vh;
}

.location-list a {
   text-decoration: none;
}

.region-item {
   background-color: #EEEEEE;
   display: flex;
   gap: 15px;
   margin: 40px 0px;
   align-items: center;
   padding: 15px 20px;
   border-radius: 10px;
}

.region-item-name {
   font-size: 22px;
   font-weight: bold;
   margin-bottom: 10px;
   color: black;
}

.region-item .img-wrapper {
  width: 137px;
  height: 105px;
  border-radius: 8px;
}
/* === 지역 리스트 === */

/* === 우측 지도 영역 === */
#map-section {
   width: 871px;
   height: 100vh;
   flex-grow: 1;
   background-color: #f3f4f6;
}
/* === 우측 지도 영역 === */

/* === 기본 모달 스타일 === */
.modal {
   display: none;
   position: fixed;
   z-index: 999;
   left: 0;
   top: 0;
   width: 100%;
   height: 100%;
   background-color: rgba(0, 0, 0, 0.3);
   font-family: 'Noto Sans CJK KR', sans-serif;
}

.modal-content {
   background-color: white;
   padding: 32px;
   width: 700px;
   border-radius: 16px;
   box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
   position: absolute;
   top: 50%;
   left: 50%;
   transform: translate(-50%, -50%);
   font-family: 'Noto Sans CJK KR', sans-serif;
}

.sel-btn-div {
   display: flex;
   justify-content: flex-end;
   margin-top: 20px;
}

/* === 날짜 선택 모달 스타일 === */
.calendar-header {
   display: flex;
   justify-content: space-between;
   align-items: center;
   margin-top: 10px;
} 

.date-picker-wrapper {
   display: flex;
   justify-content: space-between;
   margin: auto;
}

.month-container {
   width: 45%;
}

/* === 테이블 요소 === */
table {
   width: 100%;
   border-collapse: collapse;
   font-family: 'Noto Sans CJK KR', sans-serif;
   text-align: center;
   margin-top: 10px;
}

th {
   color: #444;
   font-weight: 500;
   padding: 6px 0;
}

td {
   padding: 10px 0;
   border-radius: 8px;
   transition: background-color 0.2s, color 0.2s;
   cursor: pointer;
}

.month {
   font-size: 1.2rem;
   font-weight: bold;
   color: #2a4cb2;
   background-color: #eef2ff;
   padding: 8px 0;
   border-radius: 10px;
}

.prev-month-day,
.next-month-day,
.disabled {
   color: #ccc;
   pointer-events: none;
   cursor: not-allowed;
}

.day {
   color: #333;
}

.day:hover {
   background-color: #d9e4ff;
   color: #1a3cb3;
}

.selected-start,
.selected-end {
   background-color: #2a4cb2;
   color: white;
   font-weight: bold;
}

.selected-range {
   background-color: #eef2ff;
   color: #2a4cb2;
}
/* === 테이블 요소 === */

#dateRangePickerModal #submitDate {
   background-color: #2a4cb2;
   color: white;
   border: none;
   border-radius: 12px;
   padding: 10px 20px;
   font-size: 15px;
   margin-top: 15px;
   cursor: pointer;
   transition: background-color 0.2s;
}

#dateRangePickerModal #submitDate:hover {
  background-color: #1e3799;
}

#dateRangePickerModal .calendar-nav {
  font-size: 40px;
  font-weight: bold;
  color: #2a4cb2;
  background-color: transparent;
  border: none;
  cursor: pointer;
  padding: 8px 12px;
}
/* === 날짜 선택 모달 스타일 === */

/* === 시간 선택 모달 스타일 === */
#timeSelectorModal h2 {
   font-size: 26px;
   font-weight: 700;
   text-align: center;
   margin-bottom: 10px;
   color: #1e3a8a;
}

.modal-plan-date {
   font-size: 18px;
   font-weight: 500;
   color: #555;
   text-align: center;
   margin-bottom: 20px;
}

.time-picker-wrapper {
   background-color: #f1f5f9;
   padding: 32px 40px;
   border-radius: 16px;
   display: flex;
   flex-direction: column;
   align-items: center;
   gap: 30px;
}

.add-place-name {
   font-size: 22px;
   font-weight: 700;
   color: #111827;
   align-self: flex-start;
   margin-bottom: 5px;
}

.time-picker {
   display: flex;
   flex-direction: column;
   gap: 20px;
   width: 100%;
}

.day-picker-item,
.time-picker-item {
   display: flex;
   align-items: center;
   gap: 20px;
   width: 100%;
}

.day-picker-item {
   gap: 0;
}

.time-picker input[type="date"],
.time-picker input[type="time"] {
   padding: 12px 16px;
   font-size: 15px;
   border-radius: 10px;
   border: 1px solid #cbd5e1;
   background-color: white;
   width: 100%;
   box-shadow: inset 0 1px 2px rgba(0,0,0,0.05);
   transition: border 0.2s;
}

.time-input {
   display: flex;
   align-items: center;
   gap: 10px;
   width: 40%;;
}

.time-picker input:focus {
   outline: none;
   border: 1px solid #2563eb;
}

.time-picker label {
   font-weight: 600;
   color: #334155;
   width: 100px;
}

.time-input {
   display: flex;
   align-items: center;
   gap: 20px;
   flex: 1;
}

#submitTime.selectButton {
   width: 100px;
   background-color: #1e293b;
   color: white;
   font-size: 16px;
   font-weight: bold;
   padding: 10px 0;
   border: none;
   border-radius: 12px;
   cursor: pointer;
   transition: background-color 0.2s;
   margin-top: 10px;
}

#submitTime.selectButton:hover {
   background-color: #0f172a;
}
/* === 시간 선택 모달 스타일 === */

/* === 이동수단 선택 모달 === */
.vehicle-modal-content {
  background: white;
  padding: 40px 50px;
  border-radius: 16px;
  width: 800px;
  height: 500px;
  text-align: center;
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

/* 제목과 부제목 */
.vehicle-title {
  font-size: 30px;
  font-weight: bold;
  margin-bottom: 8px;
}

.vehicle-subtitle {
  font-size: 20px;
  color: #999;
  margin-bottom: 25px;
}

/* 이동수단 선택 버튼 */
.vehicle-picker-wrapper {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 50px;
}

.vehicle-option {
  width: 200px;
  height: 150px;
  background: #eee;
  border: none;
  border-radius: 16px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  color: #999;
}

.vehicle-option svg {
  margin-bottom: 10px;
  stroke: #999;
  fill: none;
  transition: stroke 0.3s ease;
}

.option-label {
  font-size: 18px;
  font-weight: bold;
}

.selectButton {
   width: 100px;
   padding: 10px 0;
   border: none;
   border-radius: 12px;
   font-size: 16px;
   cursor: pointer;
   background-color: #000;
   color: white;
}

/* 활성화 */
.vehicle-option.active {
  background: #1e3a8a;  
  color: white;
}

.vehicle-option.active svg {
  stroke: white;
}

/* 비활성화 */
.vehicle-option {
  background: #eee;
  color: #999;
}

/* 하단 버튼 */
.vehicle-btn-div {
  display: flex;
  justify-content: center;
  gap: 80px;
  margin-top: 20px;
}

.closeButton {
  background: none;
  border: none;
  font-size: 18px;
  color: #999;
  cursor: pointer;
}

.vehicle-selectButton {
  background: none;
  border: none;
  font-size: 18px;
  color: #2979ff;
  font-weight: bold;
  cursor: pointer;
}
/* === 이동수단 선택 모달 === */


/* === 일정 완성 이후 === */
/* 같은 css로 포함될 예정 */
.plan-days-wrapper {
   flex-grow: 1;
   display: flex;
   flex-direction: column;
   align-items: center;
   justify-content: flex-start;
   gap: 20%;
   overflow : auto;
   padding-top: 80px;
}

.planDays:not(.active) {
   cursor: pointer;
}
.planDays.active {
   color: #1E293B;
   font-weight: bold;
   border-left: 4px solid #2563eb;
   padding-left: 8px;
}
.planDays.active .planDay {
   font-size: 18px;
}

.planDay {
   font-size: 16px;
}

.middle-panel.complete {
   width: 500px;
   min-width: 500px;
   background-color: #F9FAFB;
   padding: 70px;
   display: flex;
   flex-direction: column;
   overflow-y: auto;
   gap: 30px;
}

.middle-panel.all {
   width: 700px;
}

.region-title {
   font-size: 24px;
   font-weight: bold;
   margin-bottom: 16px;
}

.plan-panel {
  display: flex;
  flex-direction: row;
  gap: 24px;
  overflow-x: auto;
  padding-bottom: 20px;
  max-width: 100%;
  scroll-behavior: smooth;
  height: 100vh;
}

.plan-wrapper {
   flex: 0 0 350px;
   background: #fff;
   border-radius: 16px;
   box-shadow: 0 4px 12px rgba(0,0,0,0.07);
   padding: 20px;
   margin: 10px;
   transition: box-shadow 0.3s ease;
   height: fit-content;
}
.plan-wrapper:hover {
  box-shadow: 0 6px 18px rgba(0,0,0,0.12);
}
.plan-wrapper.select {
  flex: initial;
  width: 100%;
}

.img-wrapper.all{
   width: 80px;
   height: 80px;
   flex-shrink: 0;
   overflow: hidden;
   border-radius: 8px;
}

.place-time {
  font-size: 13px;
  color: #444;
  margin-bottom: 5px;
}

.place-time.select {
  font-size: 15px;
}

.top-content {
  margin-bottom: 20px;
}

.plan-day-title {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-bottom: 20px;
}

.plan-day-title .title {
  font-size: 24px;
  font-weight: bold;
  color: #1e3a8a;
}
.plan-wrapper .title.select{
  font-size: 26px;
}

.plan-day-title .subtitle {
  font-size: 15px;
  color: #555;
}
.plan-wrapper .subtitle.select{
  font-size: 18px;
}

.complete-plan-container {
   display: flex;
   flex-direction: column;
   gap: 20px;
}

.plan-item {
   background-color: #f8faff;
   border: 1px solid #dbeafe;
   border-radius: 12px;
   padding: 12px;
   display: flex;
   gap: 16px;
   align-items: center;
}

.bottom-content .title {
  font-size: 18px;
  font-weight: bold;
  margin: 16px 0 10px;
  color: #1e3a8a;
}

.complete-hotel-container.select {
  margin-top: 20px;
}

.complete-hotel-info {
   display: flex;
   justify-content: space-between;
}

.place-url {
  font-size: 13px;
  color: #2563EB;
  font-weight: bold;
  text-decoration: none;
}
.place-url:hover {
  text-decoration: underline;
}

/* 같은 css로 포함될 예정 */
.complete-place-info {
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.complete-place-name {
  font-weight: bold;
  font-size: 16px;
  color: #1f2937;
  margin-bottom: 4px;
}
.complete-place-name.select {
  font-size: 18px;
}

.complete-place-addr {
  font-size: 14px;
  color: #666;
}
.place-addr.select {
  font-size: 15px;
}

/* === 일정 완성 이후 === */

/* === 스크롤 바 개선 === */
::-webkit-scrollbar {
  width: 6px;
  height: 9px;
}

::-webkit-scrollbar-thumb {
  background-color: #bbb;
  border-radius: 6px;
}

::-webkit-scrollbar-thumb:hover {
  background-color: #888;
}

::-webkit-scrollbar-track {
  background: transparent;
}
/* === 스크롤 바 개선 === */
/* === 로딩 화면 === */
#loading-overlay {
  position: fixed;
  top: 0; left: 0;
  width: 100vw;
  height: 100vh;
  background: rgba(0,0,0,0.5);
  z-index: 9999;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  color: white;
  font-size: 18px;
}

.loading-spinner {
  border: 5px solid #f3f3f3;
  border-top: 5px solid #3498db;
  border-radius: 50%;
  width: 60px;
  height: 60px;
  animation: spin 1s linear infinite;
  margin-bottom: 20px;
}

.move-time {
  font-size: 14px;
  color: #444;
}

.move-time strong {
  font-weight: bold;
  color: #1d4ed8;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}
/* === 로딩 화면 === */


</style>

</html>