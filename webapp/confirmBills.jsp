<%@ page import="java.util.*" %>
<html><head>
<title>Confirm Bills</title>
<style>
.../* styling omitted for brevity (purple theme, table, buttons) */...
</style>
<script>
function updateTotal() {
  let total = 0;
  document.querySelectorAll('.cb').forEach(cb => {
    if (cb.checked) total += parseFloat(cb.getAttribute('data-amt'));
  });
  document.getElementById('total').innerText = total.toFixed(2);
  document.getElementById('totalHidden').value = total.toFixed(2);
  document.getElementById('payBtn').disabled = total === 0;
}
</script>
</head><body>

<jsp:include page="navbar.jsp" />

<h2>Confirm Selected Bills</h2>
<%
List<Map<String,Object>> bills = (List<Map<String,Object>>) request.getAttribute("selectedBills");
if (bills == null || bills.isEmpty()) {
%>
  <p>No bills selected. <a href="viewPayBill.jsp">Go back</a>.</p>
<% } else { %>
<form action="payment.jsp" method="post">
<table>
  <tr><th>Select</th><th>Consumer No.</th><th>Bill Number</th><th>Bill Date</th><th>Due Date</th><th>Amount</th></tr>
  <% for (Map<String,Object> b : bills) { %>
    <tr>
      <td><input class="cb" type="checkbox" name="billId" value="<%=b.get("BillID")%>" data-amt="<%=b.get("Amount")%>" checked onchange="updateTotal()"></td>
      <td><%=b.get("CustomerID")%></td>
      <td><%=b.get("BillNumber")%></td>
      <td><%=b.get("BillDate")%></td>
      <td><%=b.get("DueDate")%></td>
      <td>₹ <%=b.get("Amount")%></td>
    </tr>
  <% } %>
</table>
<br>
<p>Total Amount Payable: ₹ <span id="total"><%=request.getAttribute("initialTotal")%></span></p>
<input type="hidden" name="totalAmount" id="totalHidden" value="<%=request.getAttribute("initialTotal")%>">
<button type="submit" id="payBtn">Proceed to Payment</button>
<button type="button" onclick="window.location.href='viewPayBill.jsp'">Back</button>
</form>
<% } %>
</body></html>
