<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("userID") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
<title>Welcome</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
<h2>Welcome, <%= sessionObj.getAttribute("userID") %>!</h2>
<p>You are successfully logged in.</p>
<a href="logout.jsp">Logout</a>
</div>
</body>
</html>
