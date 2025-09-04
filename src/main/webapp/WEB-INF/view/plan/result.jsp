<%@page import="com.google.gson.Gson"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
int result = (Integer) request.getAttribute("result");

Map<String, Object> resultData = new HashMap<String, Object>();

if(result == 0) {
	resultData.put("result", result);
} else {
	int planNo = (Integer) request.getAttribute("planNo");
	
	resultData.put("result", result);
	resultData.put("planNo", planNo);
}

Gson gson = new Gson();
String res = gson.toJson(resultData);

out.print(res);
out.flush();
%>