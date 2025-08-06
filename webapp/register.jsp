<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Customer Registration - BijliSeva</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/register.css">
</head>
<body>
    <!-- Left Branding -->
    <div class="left">
        <div class="overlay"></div>
        <div class="logo-icon">
            <i class="fas fa-bolt"></i>
        </div>
        <div class="logo-text">BijliSeva</div>
        <h1>Join Our Energy Revolution</h1>
        <p>Create your account to access seamless electricity management services and premium features.</p>
        
        <div class="features">
            <div class="feature">
                <i class="fas fa-bolt"></i>
                <h3>Real-time Tracking</h3>
                <p>Monitor your energy usage 24/7</p>
            </div>
            <div class="feature">
                <i class="fas fa-file-invoice"></i>
                <h3>Easy Payments</h3>
                <p>Pay bills in seconds</p>
            </div>
            <div class="feature">
                <i class="fas fa-chart-line"></i>
                <h3>Usage Analytics</h3>
                <p>Understand your consumption</p>
            </div>
            <div class="feature">
                <i class="fas fa-headset"></i>
                <h3>24/7 Support</h3>
                <p>Always here to help</p>
            </div>
        </div>
        
        <div style="margin-top: 30px; position: relative; z-index: 2;">
            <i class="fas fa-quote-left" style="font-size: 24px; opacity: 0.7;"></i>
            <p style="font-style: italic; margin: 10px 0;">"BijliSeva has transformed how I manage my electricity consumption. Simple, efficient, and reliable!"</p>
            <p style="font-weight: 500;">- Rajesh Kumar, Mumbai</p>
        </div>
    </div>

    <!-- Right Registration Form -->
    <div class="right">
        <div class="form-container">
            <h2>Customer Registration</h2>
            <% if(request.getAttribute("error") != null) { %>
                <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>
            <form action="RegisterServlet" method="post" id="registrationForm">
                <div class="form-group">
                    <label><i class="fas fa-id-card"></i> Consumer Number:</label>
                    <div class="input-icon"><i class="fas fa-hashtag"></i></div>
                    <input type="text" name="customerID" placeholder="Enter your consumer number" required>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-user-tag"></i> Title:</label>
                        <div class="input-icon"><i class="fas fa-chevron-down"></i></div>
                        <select name="title" required>
                            <option value="">Select Title</option>
                            <option>Mr</option>
                            <option>Mrs</option>
                            <option>Miss</option>
                            <option>Ms</option>
                            <option>Dr</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Name:</label>
                        <div class="input-icon"><i class="fas fa-signature"></i></div>
                        <input type="text" name="customerName" placeholder="Your full name" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email:</label>
                    <div class="input-icon"><i class="fas fa-at"></i></div>
                    <input type="email" name="email" placeholder="your.email@example.com" required>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-mobile-alt"></i> Mobile:</label>
                    <div class="input-icon"><i class="fas fa-phone"></i></div>
                    <input type="text" name="mobileNumber" placeholder="+91 1234567890" required>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-user-circle"></i> User ID:</label>
                    <div class="input-icon"><i class="fas fa-user"></i></div>
                    <input type="text" name="userID" placeholder="Create your user ID" required>
                    <div style="font-size: 12px; color: #666; margin-top: 5px;">Must be 6-12 characters</div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-lock"></i> Password:</label>
                        <div class="input-icon"><i class="fas fa-key"></i></div>
                        <input type="password" name="password" id="password" placeholder="Create a password" required>
                        <div style="font-size: 12px; color: #666; margin-top: 5px;">At least 8 characters</div>
                    </div>
                    
                    <div class="form-group">
                        <label><i class="fas fa-lock"></i> Confirm Password:</label>
                        <div class="input-icon"><i class="fas fa-check-circle"></i></div>
                        <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm your password" required>
                    </div>
                </div>
            
                
                <button type="submit">Create Account <i class="fas fa-user-plus" style="margin-left: 8px;"></i></button>
            </form>
            <div class="login-link">
                <p>Already registered? <a href="login.jsp">Login to your account</a></p>
                <p style="margin-top: 10px;">Admin? <a href="adminLogin.jsp">Admin Login</a></p>
            </div>
        </div>
    </div>
    
</body>
</html>