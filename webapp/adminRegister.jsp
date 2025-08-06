<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Admin Registration</title>
<style>
form { max-width: 400px; margin: auto; background: white; padding: 20px; border-radius: 8px; }
input { width: 100%; padding: 8px; margin-bottom: 12px; }
button { width: 100%; padding: 8px; background: #800080; color: white; border: none; cursor: pointer; }
</style>
</head>
<body>
<h2 style="text-align:center;">Admin Registration</h2>
<form action="AdminRegisterServlet" method="post">
    <input type="text" name="name" placeholder="Full Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
    <button type="submit">Register</button>
</form>
<p style="text-align:center;">Already have an account? <a href="adminLogin.jsp">Login</a></p>
</body>
</html>
