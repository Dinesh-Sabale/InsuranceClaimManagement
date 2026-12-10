<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Insurance Claim</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f4f6fa;
}

/* Navbar */
.navbar {
    background: #17365d;
    color: white;
    padding: 16px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
}

/* Form Container */
.container {
    max-width: 650px;
    margin: 25px auto;
    background: white;
    padding: 25px 30px;
    border-radius: 8px;
    box-shadow: 0 3px 12px #ddd;
}

h2 {
    text-align: center;
    color: #17365d;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 13px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
    font-size: 14px;
}

input, textarea {
    width: 100%;
    padding: 9px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
}

textarea {
    resize: vertical;
}

button {
    width: 100%;
    padding: 11px;
    background: #17365d;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 15px;
}

button:hover {
    background: #244f80;
}

/* Footer */
.footer {
    background: #17365d;
    color: white;
    text-align: center;
    padding: 13px;
}
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h3>Insurance Portal</h3>

    <div>
        <a href="home">Home</a>
        <a href="display">View Claims</a>
    </div>
</div>

<!-- Edit Form -->
<div class="container">

    <h2>Edit Insurance Claim</h2>

    <form action="/InsuranceClaimManagement/update" method="post">

        <input type="hidden" name="claimId" value="${temp.claimId}">

        <div class="form-group">
            <label>Policy Number</label>
            <input type="text" name="policyNumber"
                   value="${temp.policyNumber}" required>
        </div>

        <div class="form-group">
            <label>Customer Name</label>
            <input type="text" name="customerName"
                   value="${temp.customerName}" required>
        </div>

        <div class="form-group">
            <label>Claim Type</label>
            <input type="text" name="claimType"
                   value="${temp.claimType}" required>
        </div>

        <div class="form-group">
            <label>Claim Amount</label>
            <input type="number" name="claimAmount"
                   value="${temp.claimAmount}"
                   min="0.01" step="0.01" required>
        </div>

        <div class="form-group">
            <label>Incident Date</label>
            <input type="date" name="incidentDate"
                   value="${temp.incidentDate}" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description" rows="3" required>${temp.description}</textarea>
        </div>
        
        <div class="form-group">
            <label>status</label>
            <input type="text" name="claimStatus"
                   value="${temp.claimStatus}" required>
        </div>

        <button type="submit">Update Claim</button>

    </form>

</div>

<!-- Footer -->
<div class="footer">
    <p>© 2026 Insurance Claim Management System. All Rights Reserved.</p>
</div>

</body>
</html>