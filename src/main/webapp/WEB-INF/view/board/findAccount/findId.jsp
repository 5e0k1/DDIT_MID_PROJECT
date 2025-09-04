<%@page import="kr.or.ddit.planit.vo.UserVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<script src="<%=request.getContextPath()%>/resource/js/jquery-3.7.1.js"></script>
<script
	src="<%=request.getContextPath()%>/resource/js/jquery.serializejson.min.js"></script>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/resource/css/member/findAccount/findId.css" />
<meta charset="UTF-8">
<script>


</script>
<title>Insert title here</title>
</head>
<body>
<div class="container">
        <div class="form-box">
            <div class="logo"><a href="/PlanIt/main.do"><img alt="" src="<%=request.getContextPath()%>/resource/img/logo.png"></a></div>
            <h2>아이디 찾기</h2>
            <div class="info-text">
                입력하신 정보와 계정에 등록된 이름, 휴대폰번호가 같아야<br>
                인증을 진행할 수 있습니다.
            </div>
            <form action="/PlanIt/findId.do" method="post">
                <label for="name">이름</label>
                <input type="text" id="name" name="name" placeholder="이름 입력" required>
                
                <label for="phone">휴대폰번호</label>
                <input type="text" id="phone" name="phone" placeholder="휴대폰번호 입력" required>
                
                <button type="submit" class="submit-button">아이디 찾기</button>
            </form>
        </div>
    </div>
</body>
</html>