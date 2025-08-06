<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession(false);
    String loggedUser = (sessionObj != null) ? (String) sessionObj.getAttribute("userID") : null;
%>

<style>
/* Modern Navbar Design */
.navbar {
    background: linear-gradient(135deg, #7b2cbf, #5a189a);
    padding: 15px 5%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    position: relative;
    z-index: 1000;
}

/* Logo Section */
.navbar-left {
    display: flex;
    align-items: center;
    font-size: 1.8rem;
    font-weight: 700;
    color: white;
    letter-spacing: -0.5px;
    text-shadow: 0 2px 4px rgba(0,0,0,0.2);
}

.navbar-left span {
    margin-left: 12px;
    background: linear-gradient(90deg, #ffde7d, #ff9d00);
    -webkit-background-clip: text;
    background-clip: text;
    -webkit-text-fill-color: transparent;
}

/* Navigation Links */
.navbar-right {
    display: flex;
    align-items: center;
    gap: 25px;
}

.navbar-right a {
    color: rgba(255, 255, 255, 0.9);
    text-decoration: none;
    font-weight: 500;
    font-size: 1.05rem;
    position: relative;
    padding: 8px 0;
    transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
}

/* Link Hover Effect */
.navbar-right a::before {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 0;
    height: 3px;
    background: linear-gradient(90deg, #ffde7d, #ff9d00);
    border-radius: 10px;
    transition: width 0.4s ease;
}

.navbar-right a:hover {
    color: #ffffff;
    transform: translateY(-2px);
}

.navbar-right a:hover::before {
    width: 100%;
}

/* Active Link Indicator */
.navbar-right a.active {
    color: #ffde7d;
    text-shadow: 0 0 10px rgba(255, 222, 125, 0.4);
}

.navbar-right a.active::before {
    width: 100%;
    background: #ffde7d;
}

/* Logout Button */
.logout-btn {
    background: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
    padding: 10px 20px;
    border: none;
    border-radius: 30px;
    color: white;
    font-weight: 600;
    cursor: pointer;
    margin-left: 10px;
    transition: all 0.4s ease;
    box-shadow: 0 4px 15px rgba(255, 75, 43, 0.3);
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.logout-btn::after {
    content: '';
    position: absolute;
    top: -50%;
    left: -60%;
    width: 20px;
    height: 200%;
    background: rgba(255,255,255,0.3);
    transform: rotate(30deg);
    transition: all 0.8s;
}

.logout-btn:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 7px 20px rgba(255, 75, 43, 0.5);
}

.logout-btn:hover::after {
    left: 120%;
}

/* Mobile Responsive Adjustments */
@media (max-width: 1100px) {
    .navbar {
        padding: 15px 5%;
        flex-wrap: wrap;
    }
    
    .navbar-right {
        margin-top: 15px;
        width: 100%;
        justify-content: center;
        flex-wrap: wrap;
        gap: 15px;
    }
}
</style>

<!-- Navbar HTML -->
<div class="navbar">
    <!-- Left: Logo -->
    <div class="navbar-left">
        ⚡ <span>BijliSeva Portal</span>
    </div>

    <!-- Right: Links -->
    <div class="navbar-right">
        <a href="home.jsp">Home</a>
        <a href="viewPayBill.jsp">View/Pay Bills</a>
        <a href="billHistory.jsp">Bill History</a>
        <a href="complaintRegistration.jsp">Register Complaint</a>
        <a href="complaintStatus.jsp">Complaint Status</a>

        <% if (loggedUser != null) { %>
            <form action="logout.jsp" method="post" style="display:inline;">
                <button class="logout-btn">Logout</button>
            </form>
        <% } %>
    </div>
</div>
