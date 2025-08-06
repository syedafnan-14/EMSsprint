<%@ page session="false" %>
<%
    HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("adminUsername") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<div style="background:#800080; padding:10px; color:white;">
    Welcome, <%= session.getAttribute("adminUsername") %> |
    <a href="adminDashboard.jsp" style="color:white;">Dashboard</a> |
    <a href="addCustomer.jsp" style="color:white;">Add Customer</a> 
    <a href="ViewCustomersServlet" style="color:white;">View Customers</a>
	<a href="addBill.jsp" style="color:white;">Add Bill</a>
	<a href="adminSearchComplaints.jsp" style="color:white">Search Complaints</a>
    <a href="AdminLogoutServlet" style="color:white;">Logout</a>
</div>
