<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.PlaceVo"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
List<PlaceVo> places = (List<PlaceVo>)request.getAttribute("hotels");

Gson gson = new Gson();
String result = gson.toJson(places);

out.print(result);
out.flush();
%>