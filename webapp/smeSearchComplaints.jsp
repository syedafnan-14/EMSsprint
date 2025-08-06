<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>SME Search Complaints</title>
    <style>
        body { font-family: Arial; background: #f8f9fa; }
        .container { width: 90%; margin: auto; padding: 20px; background: white; border-radius: 10px; box-shadow: 0px 3px 8px rgba(0,0,0,0.1); }
        h2 { color: #6f42c1; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: center; border-bottom: 1px solid #ddd; }
        th { background: #6f42c1; color: white; }
        tr:nth-child(even) { background: #f3e8ff; }
        .status-open { color: red; font-weight: bold; }
        .status-progress { color: orange; font-weight: bold; }
        .status-resolved { color: green; font-weight: bold; }
        .btn { padding: 5px 10px; border-radius: 5px; border: none; cursor: pointer; }
        .btn-update { background: #28a745; color: white; }
        .btn-export { background: #007bff; color: white; }
    </style>
</head>
<body>
<div class="container">
    <h2>Search Complaints</h2>
    <form action="SMESearchComplaintServlet" method="post">
        <input type="text" name="customerID" placeholder="Customer ID">
        <select name="complaintType">
            <option value="">-- Select Complaint Type --</option>
            <option>Billing Issue</option>
            <option>Power Outage</option>
            <option>Meter Reading Issue</option>
        </select>
        <input type="date" name="fromDate">
        <input type="date" name="toDate">
        <button type="submit" class="btn btn-update">Search</button>
    </form>
    <br>
    <form action="ExportComplaintsServlet" method="post">
        <button type="submit" name="format" value="csv" class="btn btn-export">Export CSV</button>
        <button type="submit" name="format" value="pdf" class="btn btn-export">Export PDF</button>
    </form>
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
                <th>Update</th>
            </tr>
            <%
            for (java.util.Map<String, Object> c : complaints) {
                String status = (String) c.get("Status");
                String statusClass = "";
                if ("Open".equalsIgnoreCase(status)) statusClass = "status-open";
                else if ("In Progress".equalsIgnoreCase(status)) statusClass = "status-progress";
                else if ("Resolved".equalsIgnoreCase(status)) statusClass = "status-resolved";
            %>
            <tr>
                <td><%= c.get("ComplaintID") %></td>
                <td><%= c.get("CustomerID") %></td>
                <td><%= c.get("ComplaintType") %></td>
                <td><%= c.get("ComplaintDate") %></td>
                <td class="<%= statusClass %>"><%= status %></td>
                <td>
                    <form action="SMEUpdateComplaintServlet" method="post">
                        <input type="hidden" name="complaintID" value="<%= c.get("ComplaintID") %>">
                        <select name="newStatus">
                            <option>In Progress</option>
                            <option>Resolved</option>
                            <option>Closed</option>
                        </select>
                        <input type="text" name="notes" placeholder="Notes">
                        <button type="submit" class="btn btn-update">Update</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    <% } %>
</div>
</body>
</html>
