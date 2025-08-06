<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Admin Login</title>
<style>
form { max-width: 400px; margin: auto; background: white; padding: 20px; border-radius: 8px; }
input { width: 100%; padding: 8px; margin-bottom: 12px; }
button { width: 100%; padding: 8px; background: #800080; color: white; border: none; cursor: pointer; }
</style>
</head>
<body>
<h2 style="text-align:center;">Admin Login</h2>
<form action="AdminLoginServlet" method="post">
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Login</button>
</form>
<p style="text-align:center;">Don’t have an account? <a href="adminRegister.jsp">Register</a></p>
<p style="text-align:center;">SME <a href="smeLogin.jsp">Register</a></p>
</body>
</html>
