<%@ page import="java.util.*" %>
<%@ include file="adminNavbar.jsp" %>

<html>
<head>
<title>All Customers</title>
<style>
table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
    background: white;
}
th, td {
    padding: 10px;
    border: 1px solid #ccc;
    text-align: center;
}
th {
    background: #800080;
    color: white;
}
tr:nth-child(even) {
    background: #f2f2f2;
}
</style>
</head>
<body>
<h2 style="text-align:center;">All Customers</h2>

<table>
    <tr>
        <th>Consumer Number</th>
        <th>Title</th>
        <th>Name</th>
        <th>Email</th>
        <th>Mobile</th>
        <th>User ID</th>
    </tr>
<%
    List<Map<String, String>> customers = (List<Map<String, String>>) request.getAttribute("customers");
    if (customers != null && !customers.isEmpty()) {
        for (Map<String, String> c : customers) {
%>
    <tr>
        <td><%= c.get("CustomerID") %></td>
        <td><%= c.get("Title") %></td>
        <td><%= c.get("CustomerName") %></td>
        <td><%= c.get("Email") %></td>
        <td><%= c.get("MobileNumber") %></td>
        <td><%= c.get("UserID") %></td>
    </tr>
<%
        }
    } else {
%>
    <tr><td colspan="6">No customers found.</td></tr>
<%
    }
%>
</table>
</body>
</html>
