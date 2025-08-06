<%@ include file="adminNavbar.jsp" %>
<html>
<head>
<title>Add Bill</title>
<style>
form {
    background: white;
    padding: 20px;
    max-width: 500px;
    margin: auto;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}
label { display: block; margin-top: 10px; font-weight: bold; }
input { width: 100%; padding: 8px; margin-top: 5px; }
button { margin-top: 15px; padding: 8px; background: #800080; color: white; border: none; cursor: pointer; }
.error { color: red; text-align: center; }
.success { color: green; text-align: center; }
</style>
</head>
<body>
<h2 style="text-align:center;">Add New Bill</h2>

<% if (request.getAttribute("error") != null) { %>
    <p class="error"><%= request.getAttribute("error") %></p>
<% } %>
<% if (request.getAttribute("success") != null) { %>
    <p class="success"><%= request.getAttribute("success") %></p>
<% } %>

<form action="AddBillServlet" method="post">
    <label>Consumer No:</label>
    <input type="text" name="customerID" required>

    <label>Bill Number:</label>
    <input type="text" name="billNumber" required>

    <label>Bill Date:</label>
    <input type="date" name="billDate" required>

    <label>Bill Amount:</label>
    <input type="number" step="0.01" name="amount" required>

    <button type="submit">Save Bill</button>
    <button type="button" onclick="window.location.href='adminDashboard.jsp'">Cancel</button>
</form>
</body>
</html>
