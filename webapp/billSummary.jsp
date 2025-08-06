<%@ page import="java.util.*,java.math.BigDecimal" %>
<%@ page session="true" %>
<%
    List<Map<String, Object>> selectedBills = (List<Map<String, Object>>) session.getAttribute("selectedBills");
    if (selectedBills == null || selectedBills.isEmpty()) {
%>
    <p>No bills selected. <a href="viewPayBill.jsp">Go back</a></p>
<%
        return;
    }
%>

<html>
<head>
    <title>Confirm Bills for Payment</title>
    <script>
        function updateTotal() {
            let checkboxes = document.querySelectorAll(".billCheckbox");
            let total = 0;
            checkboxes.forEach(cb => {
                if (cb.checked) {
                    total += parseFloat(cb.dataset.amount);
                }
            });
            document.getElementById("totalAmount").innerText = total.toFixed(2);
            document.getElementById("totalAmountInput").value = total.toFixed(2);
            document.getElementById("proceedBtn").disabled = total <= 0;
        }
    </script>
</head>
<body onload="updateTotal()">
    <h2>Bill Summary</h2>
    <form action="cardPayment.jsp" method="post">
        <table border="1">
            <tr>
                <th>Select</th>
                <th>Consumer Number</th>
                <th>Bill Date</th>
                <th>Billing Period</th>
                <th>Due Date</th>
                <th>Amount</th>
                <th>Status</th>
            </tr>
            <%
                for (Map<String, Object> bill : selectedBills) {
            %>
            <tr>
                <td>
                    <input type="checkbox" name="billId" value="<%= bill.get("BillID") %>" 
                           data-amount="<%= bill.get("Amount") %>" class="billCheckbox" checked onchange="updateTotal()">
                </td>
                <td><%= bill.get("CustomerID") %></td>
                <td><%= bill.get("BillDate") %></td>
                <td><%= bill.get("BillingPeriod") %></td>
                <td><%= bill.get("DueDate") %></td>
                <td>₹ <%= bill.get("Amount") %></td>
                <td><%= ((Boolean)bill.get("IsPaid")) ? "Paid" : "Unpaid" %></td>
            </tr>
            <% } %>
        </table>

        <p>Total Amount Payable: ₹ <span id="totalAmount">0.00</span></p>
        <input type="hidden" id="totalAmountInput" name="totalAmount">

        <label>Payment Method:</label>
        <select name="paymentMethod" required>
            <option value="">--Select--</option>
            <option value="Credit">Credit Card</option>
            <option value="Debit">Debit Card</option>
            <option value="NetBanking">Net Banking</option>
        </select>
        <br><br>
        
        <button type="submit" id="proceedBtn">Proceed to Payment</button>
        <button type="button" onclick="window.history.back()">Back</button>
    </form>
</body>
</html>
