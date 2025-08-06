<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>SME Login</title>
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
    <h2>SME Login</h2>
    <form action="SMELoginServlet" method="post">
        <input type="text" name="userId" placeholder="User ID" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>
    <p style="text-align:center;">Don't have an account? <a href="smeSignup.jsp">Signup</a></p>
</div>
</body>
</html>
