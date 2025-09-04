<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="kr.or.ddit.planit.vo.PlaceVo"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="kr.or.ddit.planit.vo.RegionVo"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
List<RegionVo> regions = (List<RegionVo>)request.getAttribute("regions");
Gson gson = new Gson();
String result = "";

if(request.getAttribute("type") != null) {
	String type = (String) request.getAttribute("type");
	Map<String, Object> resultData = new HashMap<>();
	resultData.put("type", type);
	resultData.put("regions", regions);
	result = gson.toJson(resultData);
} else {
	result = gson.toJson(regions);
}

out.print(result);
out.flush();
%>