<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.PlaceVo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
PlaceVo XY = (PlaceVo) request.getAttribute("XY");
Gson gson = new Gson();
String result = gson.toJson(XY);

out.print(result);
out.flush();
%>