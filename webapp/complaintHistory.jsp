<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<jsp:include page="navbar.jsp" />
<html>
<head>
<title>Complaint History</title>
<style>
table {
    border-collapse: collapse;
    width: 95%;
    margin: 20px auto;
}
th, td {
    border: 1px solid #ccc;
    padding: 8px;
    text-align: center;
}
th { background: #800080; color: white; }
</style>
</head>
<body>
<h2 style="text-align:center;">My Complaint History</h2>

<%
    java.util.List<java.util.Map<String,Object>> complaints = 
        (java.util.List<java.util.Map<String,Object>>) request.getAttribute("complaints");
    if (complaints != null && !complaints.isEmpty()) {
%>
    <table>
        <tr>
            <th>Complaint ID</th>
            <th>Complaint Type</th>
            <th>Date</th>
            <th>Status</th>
            <th>Description</th>
        </tr>
        <% for (java.util.Map<String,Object> c : complaints) { %>
            <tr>
                <td><%= c.get("ComplaintID") %></td>
                <td><%= c.get("ComplaintType") %></td>
                <td><%= c.get("ComplaintDate") %></td>
                <td><%= c.get("Status") %></td>
                <td><%= c.get("ProblemDescription") %></td>
            </tr>
        <% } %>
    </table>
<% } else { %>
    <p style="text-align:center; color:red;">No complaints found.</p>
<% } %>

</body>
</html>
