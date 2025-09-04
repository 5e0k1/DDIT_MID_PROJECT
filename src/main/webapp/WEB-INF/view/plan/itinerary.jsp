   <%@page import="kr.or.ddit.planit.vo.UserVo"%>
   <%@page import="com.google.gson.Gson"%>
   <%@page import="java.util.List"%>
   <%@page import="kr.or.ddit.planit.vo.PlanDetailVo"%>
   <%@page import="kr.or.ddit.planit.vo.PlanVo"%>
   <%@page import="kr.or.ddit.planit.vo.RegionVo"%>
   <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
   <!DOCTYPE html>
   <html>
   <head>
   <meta charset="UTF-8">
   <title>여행 상세내용</title>
   <link rel="stylesheet" href="styles.css">
   <script src="http://code.jquery.com/jquery-latest.min.js"></script>
   <script src="<%= request.getContextPath() %>/js/planner/itinerary.js"></script>
   <script src="<%= request.getContextPath() %>/js/planner/userscript.js"></script>
   <script type="text/javascript" src="https://dapi.kakao.com/v2/maps/sdk.js?appkey=97bcc5b647ab347118915e69a19837c9"></script>
   <%
      PlanVo plan = (PlanVo) request.getAttribute("plan");
      List<PlanDetailVo> planDetailList = (List<PlanDetailVo>) request.getAttribute("planDetail");
      RegionVo region = (RegionVo) request.getAttribute("region");

      int userNo = 0;

      if(request.getSession().getAttribute("userVo") != null) {
         UserVo user = (UserVo) request.getSession().getAttribute("userVo");
         userNo = user.getUserNo();
      }
      
      Gson gson = new Gson();
      
      String planJson = gson.toJson(plan);
      String planDetailJson = gson.toJson(planDetailList);
      String regionJson = gson.toJson(region);
   %>
   <script>
      let plan = JSON.parse('<%= planJson %>');
      let planDetail = JSON.parse('<%= planDetailJson %>');
      let region = JSON.parse('<%= regionJson %>')
      let userNo = parseInt('<%= userNo %>', 10);

      // 지역명
      let regionName = region.regionName;

      // PLAN 데이터
      let planNo = plan.planNo;
      let planName = plan.planName;
      if(planName == null || planName == "") {
         planName = '나의 일정';
      }

      let regionNo = plan.regionNo;
      let planStartDate = plan.planDate;
      let planEndDate = plan.planChangeDate;
      let vehicle = plan.vehicle;

      let RegionX = "";
      let RegionY = "";

      // 총 여행 일자
      let gapStart = new Date(planStartDate);
      let gapEnd   = new Date(planEndDate);
      let gap = (gapEnd - gapStart) / (1000 * 60 * 60 * 24) + 1;
      
      var map = "";

      let markers = {};
      let overlays = {};

      function closeModal() {
         $('#hotelModal').fadeOut();
      }
      
      $(function() {
         let startDate = new Date(planStartDate);
         let syyyy = startDate.getFullYear();
         let smm = String(startDate.getMonth() + 1).padStart(2, '0');
         let sdd = String(startDate.getDate()).padStart(2, '0');
         let minDate = `\${syyyy}-\${smm}-\${sdd}`;

         let endDate = new Date(planEndDate);
         let eyyyy = endDate.getFullYear();
         let emm = String(endDate.getMonth() + 1).padStart(2, '0');
         let edd = String(endDate.getDate()).padStart(2, '0');
         let maxDate = `\${eyyyy}-\${emm}-\${edd}`;

         $('#checkinDate').attr('min', minDate);
         $('#checkinDate').attr('max', maxDate);

         $('.plan-name').html(planName)
         $('.plan-date').html('여행기간<br>' + formetDate(planStartDate) + ' ~ ' + formetDate(planEndDate));

         getRegionXY(regionNo, function (x, y) {

            let mapContainer = document.getElementById('map-section');
            var options = { //지도를 생성할 때 필요한 기본 옵션
               center: new kakao.maps.LatLng(y, x), //지도의 중심좌표.
               level: 5 //지도의 레벨(확대, 축소 정도)
            };
      
            map = new kakao.maps.Map(mapContainer, options); //지도 생성 및 객체 리턴
         });

         printPlanDays(gap);
         $('.region-title').text(regionName);

         PrintPlan(planDetail, planStartDate, -1, gap, userNo);

         $(document).on('click', '.planDays', function() {
            let selectedDate = $(this).data('date');

            $('.planDays').removeClass('active');
            $(this).addClass('active');

            if (selectedDate === -1) {
               $('.plan-wrapper').show();
               $('.middle-panel').addClass('all');
               $('.plan-wrapper, .place-name, .place-addr, .place-time, .title, .subtitle, .complete-hotel-container, .img-wrapper').removeClass('select');
            } else {
               $('.plan-wrapper').hide();
               $(`.plan-wrapper[data-day="\${selectedDate}"]`).show();

               $('.plan-wrapper, .place-name, .place-addr, .place-time, .title, .subtitle, .complete-hotel-container, .img-wrapper').addClass('select');

               $('.middle-panel').removeClass('all');
            }

            map.relayout();
         });

         $(document).on('click', '.reservation', function() {
            let placeNo = $(this).data('place-no');
            let day = $(this).closest('.plan-item').data('date')

            OpenHotelInfo(placeNo, planStartDate, day);
         });

         $(document).on('click', '.reserve-btn', function () {
            let roomNo = $(this).closest('.room-card').data('roomno');
            $('#selectedRoomNo').val(roomNo);
            $('#reservationModal').fadeIn().css('display', 'flex');
         });

         $('.modify-btn').on('click', function() {
            $('.plan-name').addClass('editable').prop('contenteditable', 'true');

               // 이름 변경 버튼 숨기기
               $(this).hide();
            $('.modify-save-btn').show();
         });

         $('.modify-save-btn').on('click', function() {
            $('.plan-name').removeClass('editable').prop('contenteditable', 'false');
            let planName = $('.plan-name').text().trim();
            savePlanName(planNo, planName);
         
            // 이름 변경 버튼 숨기기
            $(this).hide();
            $('.modify-btn').show();
         });

         $('.reserve-submit').on('click', function () {
            let roomNo = $('#selectedRoomNo').val();
            let reserveChkin = $('#checkinDate').val();
            let reserveQty = $('#stayDays').val();
            let reservePerson = $('#guestCount').val();
            let maxNum = parseInt($(`.room-card[data-roomno='\${roomNo}']`).data('maxnum'), 10);
            
            if (reserveQty < 1 || reserveQty > gap) {
               alert('숙박일이 여행기간과 맞지 않습니다.');
               return;
            } else if (reservePerson < 1 || reservePerson > maxNum){
               alert('최대 인원수를 초과하였습니다.');
               return;
            } else if (reserveChkin == null || reserveChkin == "") {
               alert('날짜를 선택해 주세요.');
               return;
            }
            
            SubmitReservation(roomNo, reserveChkin, reserveQty, reservePerson, userNo);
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

         <div class="plan-days-wrapper">
            <div class="planDays" data-date="-1">
               <div class="planDay">전체 일정</div>
            </div>
         </div>

      </nav>
      
      <aside class="middle-panel">
         <div class="place-name-wrapper">
            <div class="plan-name"></div>
            <button class="modify-btn">이름 변경</button>
         <button class="modify-save-btn">저장</button>
         </div>
         <h2 class="region-title"></h2>
         <div class="plan-panel">
            <!-- 일차별 일정 출력 공간 -->
         </div>
      </aside>

      <div id="map-section"><!-- 지도 API 들어갈 영역 --></div>
   </div>

   <!-- 모달 오버레이 -->
   <div class="modal-overlay" id="hotelModal">
      <div class="modal-content">
      <button class="close-btn" onclick="closeModal()">×</button>
      <h1></h1>
      <div class="image-row"></div>
      <div class="info-row"></div>
   
      <div class="section">
         <h3>이용안내</h3>
         <p></p>
      </div>
      <div class="section">
         <h3>예약 공지</h3>
         <p></p>
      </div>
   
      <div class="section">
         <h3>최근 리뷰</h3>
         <div class="review-wrapper"></div>
      </div>

      <div class="section room-section">
         <h2>객실 목록</h2>
         <div class="room-list-wrapper">

         </div>
      </div>
      </div>
   </div>

   <div class="modal-overlay" id="reservationModal">
      <div class="modal-content">
         <button class="close-btn" onclick="$('#reservationModal').fadeOut()">×</button>
         <h2>객실 예약</h2>
         <div class="plan-date"></div>
         <form id="reservationForm">
            <div class="input-row">
            <label for="#checkinDate">체크인 날짜:</label>
               <div class="input-with-unit">
                  <input type="date" id="checkinDate" value="" required />
               </div>
            </div>
            <div class="input-row">
               <label for="#stayDays">숙박일 수:</label>
               <div class="input-with-unit">
                  <input type="number" id="stayDays" min="1" value="1" required />
                  <span>일</span>
               </div>
            </div>
            <div class="input-row">
               <label for="#guestCount">예약 인원:</label>
               <div class="input-with-unit">
                  <input type="number" id="guestCount" min="1" value="2" required />
                  <span>명</span>
               </div>
            </div>
            <input type="hidden" id="selectedRoomNo" />
            <div class="reserve-btn-div">
               <div class="reserve-btn reserve-submit">숙소 담기</div>
            </div>
         </form>
      </div>
   </div>

   <div id="loading-overlay" style="display:none;">
      <div class="loading-spinner"></div>
      <p>이동 시간을 계산 중입니다. 잠시만 기다려주세요...</p>
   </div>

   </body>
   <style>
   * {
      box-sizing: border-box;
   }

   input {
      font-family: 'Noto Sans CJK KR', sans-serif;
   }

   .plan-name.editable {
   text-decoration : underline;
   text-underline-offset: 7px;
   text-decoration-thickness: 2px;
   }

   .plan-name, .name-modify {
      font-size: 30px;
      font-weight: normal;
   flex-grow: 1;
   max-width: calc(100% - 90px); /* 버튼이 80px + 여유 10px */
   }

   .name-modify {
   height: 35px;
   font-size: 30px;
   border-radius: 6px;
   border: 1px solid #ccc;
   box-sizing: border-box;
   }

   .place-name-wrapper {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
   }

   .info-window {
      padding: 5px 10px;
      background-color: white;
      border-radius: 5px;
      font-size: 15px;
      margin-bottom: 100px;
      box-shadow: 0px 0px 3px;
   }

   /* planner.jsp와 공통 */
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
   width: 80px;
   height: 80px;
   flex-shrink: 0;
   overflow: hidden;
   border-radius: 8px;
   }

   .img-wrapper.select {
   width: 100px;
   height: 100px;
   }

   .img-wrapper img {
   width: 100%;
   height: 100%;
   object-fit: cover;
   }

   /* === 사이드 네비게이션 === */
   .side-nav {
      width: 110px;
      min-width: 100px;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 20px 0;
      border-right: 1px solid #E2E8F0;
      background-color: #e5eaf0;
   }

   .logo-box {
      width: 110px;
      height: 110px;
      overflow: hidden;
      border-radius: 8px;
   }

   .logo {
      width: 100%;
      height: 100%;
      object-fit: cover;
   }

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

   .modify-btn, .modify-save-btn {
      width: 80px;
      height: 35px;
      background-color: #eee;
      border: none;
      border-radius: 8px;
      font-size: 14px;
      cursor: pointer;
      transition: background-color 0.2s ease;
      box-shadow: 0px 2px 6px -3px;
   }

   .modify-save-btn {
   display: none;
   }
   /* === 사이드 네비게이션 === */

   /* === 미들 패널 === */
   .middle-panel {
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
      font-weight: 700;
      margin-bottom: 40px;
      margin-left : 10px;
      padding-left: 10px;
      color: #1e3a8a; /* 메인 포인트 블루 */
      border-left: 4px solid #3b82f6; /* 강조선 */
   }


   /* === 일정 패널 === */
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

   /* === 공통 사용 === */
   .place-info {
      display: flex;
   flex-direction: column;
   justify-content: center;
   width: 100%;
   }

   .place-name {
      font-weight: bold;
   font-size: 16px;
   color: #1f2937;
   margin-bottom: 4px;
   }
   .place-name.select {
   font-size: 18px;
   }

   .place-addr {
   font-size: 14px;
   color: #666;
   }
   .place-addr.select {
   font-size: 15px;
   }

   .place-time {
   font-size: 13px;
   color: #444;
   margin-bottom: 5px;
   }
   .place-time.select {
   font-size: 15px;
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

   .bottom-content .title {
   font-size: 18px;
   font-weight: bold;
   margin: 16px 0 10px;
   color: #1e3a8a;
   }



   .reservation {
   font-size: 13px;
   font-weight: bold;
   color: black;
   cursor: pointer;
   }
   /* === 공통 사용 === */

   /* === 일정 패널 === */
   /* === 장소 컨텐츠 === */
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
   .plan-day-title .title.select{
   font-size: 26px;
   }

   .plan-wrapper .subtitle {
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
   /* === 장소 컨텐츠 === */

   /* === 호텔 컨텐츠 === */
   .complete-hotel-container {
   display: flex;
   flex-direction: column;
   gap: 20px;
   }

   .complete-hotel-container.select {
   margin-top: 20px;
   }

   .hotel-info {
      margin-top: 5px;
      display: flex;
      justify-content: space-between;
   }
   /* === 호텔 컨텐츠 === */

   .move-time {
   font-size: 14px;
   color: #444;
   }

   strong {
   font-weight: bold;
   color: #1d4ed8;
   }

   /* === 일정 패널 === */
   /* === 미들 패널 === */

   #map-section {
      width: 871px;
      height: 100vh;
      flex-grow: 1;
      background-color: #f3f4f6;
   }

   /* === 모달 === */
   .modal-overlay {
   position: fixed;
   top: 0;
   left: 0;
   width: 100%;
   height: 100%;
   background: rgba(0,0,0,0.4);
   display: none;
   justify-content: center;
   align-items: center;
   z-index: 1000;
   }

   .modal-content {
   background: white;
   padding: 80px;
   border-radius: 10px;
   width: 900px;
   max-height: 60vh;
   overflow-y: auto;
   box-shadow: 0 4px 20px rgba(0,0,0,0.3);
   position: relative;
   font-family: 'Noto Sans KR', sans-serif;
   }

   .modal-content h1 {
      margin-left : 10px;
      padding-left: 10px;
      color: #1e3a8a; /* 메인 포인트 블루 */
      border-left: 4px solid #3b82f6; /* 강조선 */
   }

   .modal-content h2 {
   margin-top: 0;
   }

   .modal-content strong, h3, h2 {
      color: #1f2937;
   }

   #reservationModal .modal-content {
   width: 450px;
   height: 550px;
   display: flex;
   flex-direction: column;
   padding: 40px 30px;
   box-sizing: border-box;
   position: relative;
   padding: 50px 70px;
   }

   #reservationForm {
   display: flex;
   flex-direction: column;
   gap: 20px;
   flex-grow: 1;
   justify-content: flex-start;
   height: 100%;
   position: relative;
   justify-content: space-between;
   margin-top: 60px;
   }

   .input-row {
   display: flex;
   justify-content: space-between;
   align-items: center;
   width: 100%;
   }

   .input-row label {
   width: 90px;
   font-size: 15px;
   color: #333;
   }

   .input-with-unit {
   display: flex;
   align-items: center;
   justify-content: flex-end;
   gap: 5px;
   }

   .input-with-unit input[type="date"],
   .input-with-unit input[type="number"] {
   width: 120px;
   height: 32px;
   font-size: 14px;
   padding: 5px 8px;
   border: 1px solid #ccc;
   border-radius: 4px;
   box-sizing: border-box;
   }

   #checkinDate {
      width: 138px;
   }

   .input-with-unit span {
   font-size: 14px;
   color: #333;
   }


   .image-row {
   display: flex;
   gap: 30px;
   overflow-x: auto;
   border-radius: 8px;
   padding: 10px;
   }

   .hotel-img-wrapper {
   width: 350px;
   height: 250px;
   flex-shrink: 0;
   overflow: hidden;
   border-radius: 8px;
   }

   .hotel-img-wrapper img {
   width: 100%;
   height: 100%;
   object-fit: cover;
   }

   .info-row {
      margin-top: 10px;
      margin-left: 10px;
   }

   .info-row p {
   margin: 4px 0;
   }

   .section {
   margin-top: 50px;
   margin-left: 10px;
   }

   .section h3 {
   margin-bottom: 10px;
   border-bottom: 1px solid #ccc;
   padding-bottom: 5px;
   }

   .review {
   background: #f8f8f8;
   padding: 10px;
   border-radius: 6px;
   margin-bottom: 10px;
   }

   .close-btn {
   position: fixed;
   top: 240px;
   right: 650px;
   background: none;
   border: none;
   font-size: 24px;
   cursor: pointer;
   }

   .room-section {
   margin-top: 50px;
   }

   .room-list-wrapper {
   display: flex;
   gap: 20px;
   flex-wrap: wrap;
   justify-content: space-between;
   }

   .room-card {
   border: 1px solid #ddd;
   display: flex;
   flex-direction: column;
   justify-content: space-between;
   width: calc(50% - 10px);
   overflow: hidden;
   padding: 20px;
   background-color: #fafafa;
   border-radius: 8px;
   box-shadow: 0 2px 6px rgba(0,0,0,0.1);
   }

   .room-img-row {
   overflow-x: auto;
   display: flex;
   gap: 20px;
   padding: 5px;
   }

   .room-img-wrapper {
   width: 170px;
   height: 150px;
   border-radius: 8px;
   flex-shrink: 0;
   overflow: hidden;
   }

   .room-img-wrapper img {
   width: 100%;
   height: 100%;
   object-fit: cover;
   }

   .room-card-content {
   padding: 10px;
   }

   .room-card-content h4 {
   margin: 0 0 8px;
   font-size: 16px;
   }

   .room-card-content p {
   margin: 2px 0;
   font-size: 15px;
   color: #555;
   }

   .reserve-btn-div {
   margin-top: auto;
   display: flex;
   justify-content: flex-end;
   }

   .reserve-btn {
   background-color: #3b82f6;
   color: white;
   padding: 8px 20px;
   font-size: 14px;
   border: none;
   border-radius: 6px;
   cursor: pointer;
   transition: background-color 0.3s ease;
   }

   .reserve-btn:hover {
   background-color: #2563eb;
   }

   #reservationForm .reserve-btn-div {
   text-align: center;
   margin-top: 10px;
   }

   #reservationForm .reserve-btn {
   padding: 8px 20px;
   font-size: 14px;
   }

   /* === 스크롤 바 개선 === */
   ::-webkit-scrollbar {
   width: 6px;
   height: 6px;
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
   margin: 10px;
   }
   /* === 스크롤 바 개선 === */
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

   @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
   }
   </style>
   </html>