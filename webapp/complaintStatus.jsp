<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<jsp:include page="navbar.jsp" />
<html>
<head>
<title>Track Complaint Status</title>
<style>
form {
    background: white;
    padding: 20px;
    max-width: 700px;
    margin: auto;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}
table {
    border-collapse: collapse;
    width: 90%;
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
<h2 style="text-align:center;">Track Complaint Status</h2>

<form action="ComplaintStatusServlet" method="get">
    <label>Complaint ID:</label>
    <input type="text" name="complaintID" placeholder="Enter Complaint ID">

    <label>Status:</label>
    <select name="status">
        <option value="">Select</option>
        <option value="Open">Open</option>
        <option value="In Progress">In Progress</option>
        <option value="Resolved">Resolved</option>
        <option value="Closed">Closed</option>
    </select>

    <br><br>
    <button type="submit">Search</button>
</form>

<%-- Results Table --%>
<%
    java.util.List<java.util.Map<String,Object>> complaints = 
        (java.util.List<java.util.Map<String,Object>>) request.getAttribute("complaints");
    if (complaints != null && !complaints.isEmpty()) {
%>
    <table>
        <tr>
            <th>Complaint ID</th>
            <th>Submission Date</th>
            <th>Type</th>
            <th>Status</th>
        </tr>
        <% for (java.util.Map<String,Object> c : complaints) { %>
            <tr>
                <td><%= c.get("ComplaintID") %></td>
                <td><%= c.get("ComplaintDate") %></td>
                <td><%= c.get("ComplaintType") %></td>
                <td><%= c.get("Status") %></td>
            </tr>
        <% } %>
    </table>
<% } else if (complaints != null) { %>
    <p style="text-align:center; color:red;">No complaints found.</p>
<% } %>

</body>
</html>
