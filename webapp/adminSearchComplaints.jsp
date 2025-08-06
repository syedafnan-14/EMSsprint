<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Search Complaints - Admin</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
        }

        /* Navbar */
        .navbar {
            background-color: #6f42c1;
            color: white;
            padding: 12px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h2 {
            margin: 0;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
            font-weight: bold;
        }
        .navbar a:hover {
            text-decoration: underline;
        }

        /* Search form */
        .container {
            width: 90%;
            margin: 20px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.1);
        }
        h2 {
            color: #6f42c1;
        }
        form {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 20px;
        }
        label {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
        }
        input, select {
            padding: 8px;
            width: 200px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input[type="submit"] {
            background-color: #6f42c1;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: bold;
        }
        input[type="submit"]:hover {
            background-color: #5a379f;
        }

        /* Table */
        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 15px;
        }
        th, td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #6f42c1;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f3e8ff;
        }
        tr:hover {
            background-color: #e0c3fc;
        }

        /* Update form inside table */
        .update-form select, .update-form input[type="text"] {
            width: auto;
            padding: 5px;
        }
        .update-btn {
            background-color: #28a745;
            color: white;
            padding: 5px 10px;
            border: none;
            cursor: pointer;
            border-radius: 3px;
        }
        .update-btn:hover {
            background-color: #218838;
        }

        /* Error/Success messages */
        .error {
            color: red;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .success {
            color: green;
            font-weight: bold;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Electricity Management - Admin</h2>
    <div>
        <a href="adminDashboard.jsp">Dashboard</a>
        <a href="addCustomer.jsp">Add Customer</a>
        <a href="viewCustomers.jsp">View Customers</a>
        <a href="addBill.jsp">Add Bill</a>
        <a href="adminSearchComplaints.jsp">Search Complaints</a>
        <a href="AdminLogoutServlet">Logout</a>
    </div>
</div>

<!-- Page Content -->
<div class="container">
    <h2>Search Complaints</h2>

    <!-- Search Form -->
    <form action="ComplaintSearchServlet" method="post">
        <div>
            <label>Customer ID</label>
            <input type="text" name="customerID">
        </div>
        <div>
<div>
    <label>Complaint Type</label>
    <select name="complaintType">
        <option value="">-- Select Complaint Type --</option>
        <option value="Billing Issue">Billing Issue</option>
        <option value="Power Outage">Power Outage</option>
        <option value="Meter Reading Issue">Meter Reading Issue</option>
        <option value="Service Interruption">Service Interruption</option>
        <option value="Other">Other</option>
    </select>
</div>

        <div>
            <label>From Date</label>
            <input type="date" name="fromDate">
        </div>
        <div>
            <label>To Date</label>
            <input type="date" name="toDate">
        </div>
        <div>
            <label>&nbsp;</label>
            <input type="submit" value="Search">
        </div>
    </form>

    <!-- Error/Success Messages -->
    <%
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
    if (error != null) { %>
        <div class="error"><%= error %></div>
    <% }
    if (success != null) { %>
        <div class="success"><%= success %></div>
    <% } %>

    <!-- Complaints Table -->
    <%
    java.util.List<java.util.Map<String, Object>> complaints =
        (java.util.List<java.util.Map<String, Object>>) request.getAttribute("complaints");

    if (complaints != null && !complaints.isEmpty()) {
    %>
        <table>
            <tr>
                <th>Complaint ID</th>
                <th>Customer ID</th>
                <th>Type</th>
                <th>Date</th>
                <th>Status</th>
                <th>Description</th>
                <th>Update</th>
            </tr>
            <%
            for (java.util.Map<String, Object> c : complaints) {
            %>
            <tr>
                <td><%= c.get("ComplaintID") %></td>
                <td><%= c.get("CustomerID") %></td>
                <td><%= c.get("ComplaintType") %></td>
                <td><%= c.get("ComplaintDate") %></td>
                <td><%= c.get("Status") %></td>
                <td><%= c.get("ProblemDescription") %></td>
                <td>
                    <form action="ComplaintUpdateServlet" method="post" class="update-form">
                        <input type="hidden" name="complaintID" value="<%= c.get("ComplaintID") %>">
                        <select name="newStatus">
                            <option<%= "Open".equals(c.get("Status")) ? " selected" : "" %>>Open</option>
                            <option<%= "In Progress".equals(c.get("Status")) ? " selected" : "" %>>In Progress</option>
                            <option<%= "Resolved".equals(c.get("Status")) ? " selected" : "" %>>Resolved</option>
                            <option<%= "Closed".equals(c.get("Status")) ? " selected" : "" %>>Closed</option>
                        </select>
                        <input type="text" name="notes" placeholder="Notes">
                        <button type="submit" class="update-btn">Update</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    <% } %>
</div>
</body>
</html>
