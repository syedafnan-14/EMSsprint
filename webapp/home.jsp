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
<title>Electricity Management - Home</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e4edf5 100%);
        min-height: 100vh;
        padding-bottom: 40px;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }
    
    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 25px 30px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(106, 17, 203, 0.12);
        margin-top: 30px;
        margin-bottom: 40px;
        position: relative;
        overflow: hidden;
    }
    
    .header::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 8px;
        height: 100%;
        background: linear-gradient(to bottom, #6a11cb, #2575fc);
    }
    
    .header h2 {
        font-size: 1.8rem;
        color: #2d3748;
        font-weight: 600;
    }
    
    .header h2 span {
        color: #6a11cb;
        font-weight: 700;
    }
    
    .logout-btn {
        background: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
        padding: 12px 28px;
        border: none;
        border-radius: 30px;
        color: white;
        font-weight: 600;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.4s ease;
        box-shadow: 0 4px 15px rgba(255, 75, 43, 0.3);
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .logout-btn:hover {
        transform: translateY(-3px) scale(1.02);
        box-shadow: 0 7px 20px rgba(255, 75, 43, 0.5);
    }
    
    .dashboard {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        margin-top: 20px;
    }
    
    .card {
        background: white;
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.1);
        display: flex;
        flex-direction: column;
        height: 100%;
    }
    
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 35px rgba(106, 17, 203, 0.2);
    }
    
    .card-header {
        padding: 25px 25px 15px;
        background: linear-gradient(135deg, #7b2cbf, #5a189a);
        color: white;
    }
    
    .card-header i {
        font-size: 2.2rem;
        margin-bottom: 12px;
        background: rgba(255, 255, 255, 0.2);
        width: 70px;
        height: 70px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .card-header h3 {
        font-size: 1.4rem;
        font-weight: 600;
        margin-bottom: 5px;
    }
    
    .card-body {
        padding: 25px;
        flex-grow: 1;
        display: flex;
        flex-direction: column;
    }
    
    .card-body p {
        color: #718096;
        line-height: 1.6;
        margin-bottom: 20px;
        flex-grow: 1;
    }
    
    .card-btn {
        display: block;
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, #7b2cbf, #5a189a);
        border: none;
        border-radius: 10px;
        color: white;
        font-weight: 600;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        text-align: center;
        text-decoration: none;
    }
    
    .stats-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 20px;
        margin: 40px 0;
    }
    
    .stat-card {
        background: white;
        border-radius: 15px;
        padding: 25px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        display: flex;
        align-items: center;
        gap: 20px;
        transition: transform 0.3s ease;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
    }
    
    .stat-icon {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        background: linear-gradient(135deg, #6a11cb20, #2575fc20);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.8rem;
        color: #6a11cb;
    }
    
    .stat-content h3 {
        font-size: 1.1rem;
        color: #718096;
        margin-bottom: 5px;
    }
    
    .stat-content h2 {
        font-size: 1.8rem;
        color: #2d3748;
        font-weight: 700;
    }
    
    @media (max-width: 768px) {
        .header {
            flex-direction: column;
            text-align: center;
            gap: 20px;
        }
        
        .header::before {
            width: 100%;
            height: 8px;
        }
        
        .welcome-section h1 {
            font-size: 2rem;
        }
        
        .welcome-section p {
            font-size: 1rem;
        }
    }
</style>
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
    
    <div class="header">
        <h2>Welcome, <span><%= sessionObj.getAttribute("userID") %></span></h2>
        <form action="logout.jsp" method="post">
            <button class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</button>
        </form>
    </div>
    
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-bolt"></i>
            </div>
            <div class="stat-content">
                <h3>Current Usage</h3>
                <h2>342 kWh</h2>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-file-invoice-dollar"></i>
            </div>
            <div class="stat-content">
                <h3>Pending Bills</h3>
                <h2>₹1,845</h2>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-tools"></i>
            </div>
            <div class="stat-content">
                <h3>Active Complaints</h3>
                <h2>2 Issues</h2>
            </div>
        </div>
    </div>

    <div class="dashboard">
        <div class="card">
            <div class="card-header">
                <i class="fas fa-file-invoice"></i>
                <h3>View Bills</h3>
            </div>
            <div class="card-body">
                <p>Access and review your current electricity bills with detailed breakdown of charges and consumption patterns.</p>
                <form action="viewBills.jsp"><button class="card-btn">View Bills</button></form>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header">
                <i class="fas fa-credit-card"></i>
                <h3>View / Pay Bills</h3>
            </div>
            <div class="card-body">
                <p>Review your outstanding bills and make secure online payments through multiple payment options.</p>
                <form action="viewPayBill.jsp"><button class="card-btn">Pay Now</button></form>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header">
                <i class="fas fa-history"></i>
                <h3>Bill History</h3>
            </div>
            <div class="card-body">
                <p>View your complete payment history, download past bills, and analyze your consumption trends over time.</p>
                <form action="billHistory.jsp"><button class="card-btn">View History</button></form>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header">
                <i class="fas fa-tools"></i>
                <h3>Register Complaint</h3>
            </div>
            <div class="card-body">
                <p>Report electricity-related issues, outages, or service problems to get quick resolution from our team.</p>
                <form action="complaintRegistration.jsp"><button class="card-btn">Register Issue</button></form>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header">
                <i class="fas fa-search"></i>
                <h3>Complaint Status</h3>
            </div>
            <div class="card-body">
                <p>Track the progress of your submitted complaints and view updates on resolution timelines.</p>
                <form action="complaintStatus.jsp"><button class="card-btn">Check Status</button></form>
            </div>
        </div>
        

    </div>
</div>
</body>
</html>