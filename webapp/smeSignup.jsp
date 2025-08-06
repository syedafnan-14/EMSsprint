<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>SME Signup</title>
    <style>
        body { font-family: Arial; background: #f3f4f6; }
        .container { width: 400px; margin: 50px auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0px 3px 8px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #6f42c1; }
        input, button { width: 100%; padding: 10px; margin: 8px 0; border-radius: 5px; border: 1px solid #ccc; }
        button { background: #6f42c1; color: white; border: none; }
        button:hover { background: #5a379f; }
        a { text-decoration: none; color: #6f42c1; }
    </style>
</head>
<body>
<div class="container">
    <h2>SME Signup</h2>
    <form action="SMESignupServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="mobile" placeholder="Mobile Number" required pattern="[6-9]{1}[0-9]{9}">
        <input type="text" name="userId" placeholder="User ID" required>
        <input type="password" name="password" placeholder="Password" required minlength="6">
        <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
        <button type="submit">Signup</button>
    </form>
    <p style="text-align:center;">Already have an account? <a href="smeLogin.jsp">Login</a></p>
</div>
</body>
</html>
