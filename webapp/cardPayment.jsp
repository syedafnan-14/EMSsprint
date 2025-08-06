<%@ page session="true" %>
<%
    String[] billIds = request.getParameterValues("billId");
    String paymentMethod = request.getParameter("paymentMethod");
    String totalAmount = request.getParameter("totalAmount");

    session.setAttribute("billIds", billIds);
    session.setAttribute("paymentMethod", paymentMethod);
    session.setAttribute("totalAmount", totalAmount);
%>
<html>
<head>
    <title>Card Payment</title>
    <script>
        function validateForm() {
            let cardNumber = document.paymentForm.cardNumber.value;
            let expiry = document.paymentForm.expiryDate.value;
            let cvv = document.paymentForm.cvv.value
