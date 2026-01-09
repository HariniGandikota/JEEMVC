<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>End Page</title>
</head>
<body>
<%
	session.invalidate();
	response.sendRedirect("SignIn.jsp?msg=end");
%>
</body>
</html>