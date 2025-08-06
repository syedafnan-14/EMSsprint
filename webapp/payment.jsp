<%@ page session="true" %>
<%
    String[] billIds = request.getParameterValues("billId");
    if (billIds == null) {
        response.sendRedirect("viewPayBill.jsp");
        return;
    }
%>
<html>
<head>
<title>Payment</title>
<style>
    body { font-family: Arial; margin: 20px; background: #f9f9f9; }
    .form-group { margin-bottom: 15px; }
    label { display: block; margin-bottom: 5px; }
    input, select { padding: 8px; width: 300px; }
    button { padding: 10px 20px; background: #800080; color: white; border: none; cursor: pointer; }
</style>
<script>
function validateForm() {
    let cardNumber = document.getElementById("cardNumber").value;
    let expiry = document.getElementById("expiryDate").value;
    let cvv = document.getElementById("cvv").value;

    if (!/^\d{16}$/.test(cardNumber)) { alert("Invalid Card Number"); return false; }
    if (!/^\d{2}\/\d{2}$/.test(expiry)) { alert("Invalid Expiry Date (MM/YY)"); return false; }
    if (!/^\d{3}$/.test(cvv)) { alert("Invalid CVV"); return false; }
    return true;
}
</script>
</head>
<body>

<h2>Payment Details</h2>

<form action="PaymentServlet" method="post" onsubmit="return validateForm()">
    <% for (String billId : billIds) { %>
        <input type="hidden" name="billId" value="<%= billId %>">
    <% } %>

    <div class="form-group">
        <label>Card Number</label>
        <input type="text" id="cardNumber" name="cardNumber" maxlength="16" required>
    </div>

    <div class="form-group">
        <label>Expiry Date (MM/YY)</label>
        <input type="text" id="expiryDate" name="expiryDate" required>
    </div>

    <div class="form-group">
        <label>CVV</label>
        <input type="password" id="cvv" name="cvv" maxlength="3" required>
    </div>

    <div class="form-group">
        <label>Cardholder Name</label>
        <input type="text" name="cardHolderName" required>
    </div>

    <button type="submit">Pay Now</button>
</form>

</body>
</html>
