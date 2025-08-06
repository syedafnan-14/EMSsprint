<%@ page import="java.util.*, com.electricity.dao.BillDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    // Get the logged-in customer's ID from session
    HttpSession sessionObj = request.getSession(false);
    String customerId = null;
    if (sessionObj != null) {
        customerId = (String) sessionObj.getAttribute("customerID");
    }

    // Only fetch if customerId exists
    List<Map<String, Object>> bills = new ArrayList<>();
    if (customerId != null) {
        BillDAO billDAO = new BillDAO();
        bills = billDAO.getUnpaidBillsByCustomer(customerId);
    }
%>

<html>
<head>
<title>View / Pay Bills</title>
<link rel="stylesheet" href="css/style.css">
<style>
table { width: 100%; border-collapse: collapse; background: white; color: black; }
th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
#totalAmount { font-weight: bold; font-size: 18px; color: yellow; }
button[disabled] { background: grey !important; cursor: not-allowed; }
</style>
<script>
function updateTotal() {
    let checkboxes = document.querySelectorAll(".billCheckbox");
    let total = 0;
    let selectedCount = 0;
    checkboxes.forEach(cb => {
        if (cb.checked) {
            total += parseFloat(cb.getAttribute("data-amount"));
            selectedCount++;
        }
    });
    document.getElementById("totalAmount").innerText = total.toFixed(2);
    document.getElementById("hiddenTotal").value = total.toFixed(2);
    document.getElementById("proceedBtn").disabled = selectedCount === 0;
}
</script>
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
<h2>View & Pay Bills</h2>
<form action="confirmBills.jsp" method="post">
    <table>
        <thead>
            <tr>
                <th>Select</th>
                <th>Consumer No.</th>
                <th>Bill Number</th>
                <th>Bill Date</th>
                <th>Billing Period</th>
                <th>Due Date</th>
                <th>Amount</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <% for (Map<String, Object> bill : bills) { %>
            <tr>
                <td>
                    <% if (!(Boolean)bill.get("IsPaid")) { %>
                        <input type="checkbox" name="billId" value="<%= bill.get("BillID") %>"
                               class="billCheckbox"
                               data-amount="<%= bill.get("Amount") %>"
                               onclick="updateTotal()">
                    <% } else { %> Paid <% } %>
                </td>
                <td><%= bill.get("CustomerID") %></td>
                <td><%= bill.get("BillNumber") %></td>
                <td><%= bill.get("BillDate") %></td>
                <td><%= bill.get("BillingPeriod") %></td>
                <td><%= bill.get("DueDate") %></td>
                <td>₹ <%= bill.get("Amount") %></td>
                <td><%= ((Boolean)bill.get("IsPaid")) ? "Paid" : "Unpaid" %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <br>
    <p>Total Amount Payable: ₹ <span id="totalAmount">0.00</span></p>
    <input type="hidden" name="totalAmount" id="hiddenTotal" value="0">
    <button id="proceedBtn" type="submit" disabled>Proceed to Pay</button>
</form>
</div>
</body>
</html>