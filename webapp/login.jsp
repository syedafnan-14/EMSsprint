<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Customer Login - BijliSeva</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/login.css">
</head>
<body>
    <!-- Left Section -->
    <div class="left">
        <div class="overlay"></div>
        <div class="content">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-bolt"></i>
                </div>
                <div class="logo-text">BijliSeva</div>
            </div>

            <p>Your trusted electricity service portal – Pay bills, track usage, and manage your account with ease.</p>
            
            <div class="features">
                <div class="feature">
                    <i class="fas fa-bolt"></i>
                    <h3>Real-time Tracking</h3>
                    <p>Monitor your energy usage</p>
                </div>
                <div class="feature">
                    <i class="fas fa-file-invoice"></i>
                    <h3>Easy Payments</h3>
                    <p>Quick bill payments</p>
                </div>

            </div>
        </div>

    </div>

    <!-- Right Section -->
    <div class="right">
        <div class="form-container">
            <h2>Customer Login</h2>
            <% if(request.getAttribute("error") != null) { %>
                <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>
            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label for="userID">User ID</label>
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="userID" name="userID" placeholder="Enter your user ID" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>
                
                <button type="submit">Login <i class="fas fa-arrow-right" style="margin-left: 8px;"></i></button>
            </form>
            <div class="links">
                <p>New user? <a href="register.jsp">Register Now</a></p>
                <a href="adminLogin.jsp" class="admin-link">Admin Login</a>
            </div>
        </div>
    </div>
</body>
</html>