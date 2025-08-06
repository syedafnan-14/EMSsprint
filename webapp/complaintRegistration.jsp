<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<jsp:include page="navbar.jsp" />
<html>
<head>
<title>Complaint Registration</title>
<style>
form {
    background: white;
    padding: 20px;
    max-width: 700px;
    margin: auto;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}
label { font-weight: bold; }
select, textarea, input[type=text], input[type=email], input[type=date] {
    width: 100%;
    padding: 8px;
    margin-bottom: 12px;
}
button {
    padding: 8px 15px;
    border: none;
    background: #800080;
    color: white;
    cursor: pointer;
    font-weight: bold;
    border-radius: 5px;
}
button:hover { opacity: 0.9; }
</style>
<script>
function updateCategories() {
    let type = document.getElementById("complaintType").value;
    let category = document.getElementById("category");
    category.innerHTML = "";

    let options = [];
    if (type === "Billing Issue") {
        options = ["Overcharged", "Bill not generated", "Wrong meter reading"];
    } else if (type === "Power Outage") {
        options = ["Complete blackout", "Frequent outages", "Voltage fluctuation"];
    } else if (type === "Meter Reading Issue") {
        options = ["Faulty meter", "Meter not accessible", "Reading mismatch"];
    }

    options.forEach(opt => {
        let option = document.createElement("option");
        option.value = opt;
        option.text = opt;
        category.appendChild(option);
    });
}

function validateForm() {
    let requiredFields = document.querySelectorAll("[required]");
    for (let field of requiredFields) {
        if (!field.value.trim()) {
            alert("Please fill all required fields.");
            return false;
        }
    }
    if (document.getElementById("mobileNumber").value.length != 10) {
        alert("Mobile number must be 10 digits.");
        return false;
    }
    return true;
}
</script>
</head>
<body>
<h2 style="text-align:center;">Complaint Registration</h2>
<form action="ComplaintServlet" method="post" onsubmit="return validateForm()">
    
    <label>Complaint Type:</label>
    <select name="complaintType" id="complaintType" onchange="updateCategories()" required>
        <option value="">Select</option>
        <option value="Billing Issue">Billing Issue</option>
        <option value="Power Outage">Power Outage</option>
        <option value="Meter Reading Issue">Meter Reading Issue</option>
    </select>

    <label>Category:</label>
    <select name="category" id="category" required></select>

    <label>Contact Person:</label>
    <input type="text" name="contactPerson" required>

    <label>Landmark:</label>
    <input type="text" name="landmark" required>

    <label>Consumer Number:</label>
    <input type="text" name="consumerNumber" required>

    <label>Problem Description:</label>
    <textarea name="description" maxlength="500" required></textarea>

    <label>Mobile Number:</label>
    <input type="text" id="mobileNumber" name="mobileNumber" required>

    <label>Address:</label>
    <textarea name="address" required></textarea>

    <label>Complaint Date:</label>
    <input type="date" name="complaintDate" required>

    <label>Status:</label>
    <select name="status" required>
        <option value="Open">Open</option>
        <option value="In Progress">In Progress</option>
        <option value="Resolved">Resolved</option>
    </select>

    <br>
    <button type="submit">Submit</button>
    <button type="reset" onclick="window.location.reload()">Reset</button>
</form>
</body>
</html>
