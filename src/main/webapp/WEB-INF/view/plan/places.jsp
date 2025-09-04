<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="kr.or.ddit.planit.vo.PlaceVo"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.RegionVo"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
List<PlaceVo> places = (List<PlaceVo>)request.getAttribute("places");
String type = (String) request.getAttribute("type");

Map<String, Object> resultData = new HashMap<>();

resultData.put("places", places);
resultData.put("type", type);

Gson gson = new Gson();
String result = gson.toJson(resultData);

out.print(result);
out.flush();
%>