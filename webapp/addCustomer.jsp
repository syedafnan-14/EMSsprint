<%@ include file="adminNavbar.jsp" %>
<html>
<head>
<title>Add New Customer</title>
<style>
form {
    background: white;
    padding: 20px;
    max-width: 600px;
    margin: auto;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}
label { font-weight: bold; display: block; margin-top: 10px; }
input, select {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
}
button {
    margin-top: 15px;
    padding: 8px 15px;
    border: none;
    background: #800080;
    color: white;
    font-weight: bold;
    border-radius: 5px;
    cursor: pointer;
}
.error { color: red; font-size: 14px; }
.success { color: green; font-size: 14px; }
</style>
<script>
function validateForm() {
    let customerID = document.getElementById("customerID").value.trim();
    let mobile = document.getElementById("mobile").value.trim();
    let email = document.getElementById("email").value.trim();
    let password = document.getElementById("password").value;
    let confirmPassword = document.getElementById("confirmPassword").value;

    let custPattern = /^\d{13}$/;
    let mobilePattern = /^[6-9]\d{9}$/;
    let emailPattern = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;

    if (!custPattern.test(customerID)) {
        alert("Consumer Number must be exactly 13 digits.");
        return false;
    }
    if (!mobilePattern.test(mobile)) {
        alert("Invalid mobile number. Must start with 6, 7, 8, or 9 and be 10 digits.");
        return false;
    }
    if (!emailPattern.test(email)) {
        alert("Invalid email format.");
        return false;
    }
    if (password.length < 6) {
        alert("Password must be at least 6 characters.");
        return false;
    }
    if (password !== confirmPassword) {
        alert("Passwords do not match.");
        return false;
    }
    return true;
}
</script>
</head>
<body>
<h2 style="text-align:center;">Add New Customer</h2>

<% if (request.getAttribute("error") != null) { %>
    <p class="error" style="text-align:center;"><%= request.getAttribute("error") %></p>
<% } %>
<% if (request.getAttribute("success") != null) { %>
    <p class="success" style="text-align:center;"><%= request.getAttribute("success") %></p>
<% } %>

<form action="AddCustomerServlet" method="post" onsubmit="return validateForm()">
    <label>Consumer Number (Customer ID):</label>
    <input type="text" name="customerID" id="customerID" required>

    <label>Title:</label>
    <select name="title" required>
        <option value="">Select</option>
        <option value="Mr">Mr</option>
        <option value="Mrs">Mrs</option>
        <option value="Ms">Ms</option>
    </select>

    <label>Customer Name:</label>
    <input type="text" name="customerName" required>

    <label>Email:</label>
    <input type="email" name="email" id="email" required>

    <label>Mobile Number:</label>
    <input type="text" name="mobileNumber" id="mobile" required>

    <label>User ID:</label>
    <input type="text" name="userID" required>

    <label>Password:</label>
    <input type="password" name="password" id="password" required>

    <label>Confirm Password:</label>
    <input type="password" name="confirmPassword" id="confirmPassword" required>

    <button type="submit">Add Customer</button>
</form>
</body>
</html>
