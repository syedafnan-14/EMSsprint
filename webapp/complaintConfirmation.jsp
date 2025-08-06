<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<jsp:include page="navbar.jsp" />
<html>
<head>
<title>Complaint Submitted</title>
<style>
.confirm-box {
    background: #f0f0f0;
    padding: 20px;
    max-width: 600px;
    margin: auto;
    border-radius: 8px;
    text-align: center;
}
</style>
</head>
<body>
<div class="confirm-box">
    <h2>Complaint Submitted Successfully ✅</h2>
    <p><b>Complaint ID:</b> ${complaintID}</p>
    <p><b>Type:</b> ${complaintType}</p>
    <p><b>Category:</b> ${category}</p>
    <p><b>Description:</b> ${description}</p>
    <p><b>Status:</b> ${status}</p>

    <br>
    <a href="home.jsp"><button>Return to Dashboard</button></a>
    <a href="complaintStatus.jsp"><button>View Complaint Status</button></a>
</div>
</body>
</html>
