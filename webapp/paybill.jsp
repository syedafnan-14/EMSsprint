<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<html>
<head>
<title>Pay Bill</title>
<style>
    body { font-family: Arial, sans-serif; }
    table { border-collapse: collapse; width: 70%; margin: auto; }
    th, td { padding: 8px; text-align: center; border: 1px solid #ccc; }
    .hidden { display: none; }
    .btn { padding: 10px 15px; cursor: pointer; background: purple; color: white; border: none; }
    .btn:disabled { background: gray; cursor: not-allowed; }
</style>
</head>
<body>
<h2 style="text-align:center">Unpaid Bills</h2>

<!-- Display Unpaid Bills -->
<table>
    <tr>
        <th>Select</th>
        <th>Bill Number</th>
        <th>Amount</th>
        <th>Bill Date</th>
    </tr>
    <%
        List<Map<String, Object>> bills = (List<Map<String, Object>>) request.getAttribute("unpaidBills");
        if (bills != null && !bills.isEmpty()) {
            for (Map<String, Object> bill : bills) {
    %>
    <tr>
        <td>
            <input type="radio" name="billSelect"
                   value="<%=bill.get("BillID")%>"
                   data-amount="<%=bill.get("Amount")%>">
        </td>
        <td><%= bill.get("BillNumber") %></td>
        <td><%= bill.get("Amount") %></td>
        <td><%= bill.get("BillDate") %></td>
    </tr>
    <% 
            }
        } else { 
    %>
    <tr><td colspan="4">No unpaid bills.</td></tr>
    <% } %>
</table>

<br>
<div style="text-align:center">
    <button id="payBtn" class="btn" disabled onclick="showPaymentForm()">Proceed to Payment</button>
</div>

<!-- Payment Form -->
<div id="paymentForm" class="hidden" style="text-align:center; margin-top:20px;">
    <h3>Enter Payment Details</h3>
    <label>Card Number:</label>
    <input type="text" id="cardNumber" maxlength="16"><br><br>
    <label>CVV:</label>
    <input type="text" id="cvv" maxlength="3"><br><br>
    <label>Expiry Date:</label>
    <input type="month" id="expiryDate"><br><br>
    <button class="btn" onclick="processPayment()">Pay Now</button>
</div>

<!-- Acknowledgment -->
<div id="ackMsg" class="hidden" style="text-align:center; margin-top:20px;">
    <h3>Payment Successful!</h3>
    <p id="receiptDetails">
        Bill ID: <span id="billId"></span><br>
        Amount Paid: ₹<span id="amountPaid"></span><br>
        Date: ${paymentDate}
    </p>
    <button class="btn" onclick="downloadPDF()">Download Receipt</button>
</div>

<!-- Script Section -->
<script>
let selectedBill = null;
let selectedAmount = null;

// Enable payment button when a bill is selected
document.querySelectorAll("input[name='billSelect']").forEach(radio => {
    radio.addEventListener("change", function() {
        selectedBill = this.value;
        selectedAmount = this.getAttribute("data-amount");
        document.getElementById("payBtn").disabled = false;
    });
});

function showPaymentForm() {
    document.getElementById("paymentForm").classList.remove("hidden");
}

function processPayment() {
    const card = document.getElementById("cardNumber").value.trim();
    const cvv = document.getElementById("cvv").value.trim();
    const expiry = document.getElementById("expiryDate").value;

    // Validation
    if (!/^\d{16}$/.test(card)) { alert("Card number must be 16 digits"); return; }
    if (!/^\d{3}$/.test(cvv)) { alert("CVV must be 3 digits"); return; }
    if (!expiry) { alert("Please select expiry date"); return; }

    const [year, month] = expiry.split("-");
    const expDate = new Date(year, month - 1); // month is zero-based
    const today = new Date();
    if (expDate <= today) { alert("Card expiry must be in the future"); return; }

    // Show acknowledgment
    document.getElementById("paymentForm").classList.add("hidden");
    document.getElementById("ackMsg").classList.remove("hidden");

    document.getElementById("billId").innerText = selectedBill;
    document.getElementById("amountPaid").innerText = selectedAmount;
}

function downloadPDF() {
    const { jsPDF } = window.jspdf;
    const doc = new jsPDF();
    doc.text("Electricity Bill Payment Receipt", 20, 20);
    doc.text(document.getElementById("receiptDetails").innerText, 20, 40);
    doc.save("PaymentReceipt.pdf");
}
</script>

<!-- jsPDF Library -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

</body>
</html>
