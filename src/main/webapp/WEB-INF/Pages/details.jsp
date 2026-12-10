
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Check Claim Details</title>

<style>
body {
    font-family: Arial;
    background-color: #f4f6f9;
    padding: 30px;
}

h2 {
    text-align: center;
}

table {
    width: 100%;
    border-collapse: collapse;
    background-color: white;
}

th, td {
    border: 1px solid #ccc;
    padding: 12px;
    text-align: center;
}

th {
    background-color: #1f3c5b;
    color: white;
}
</style>
</head>

<body>

<h2>Insurance Claim Details</h2>

<!-- Popup Message -->
<c:if test="${not empty msg}">
    <script>
        alert("${msg}");
    </script>
</c:if>

<table>

    <tr>
        <th>Claim ID</th>
        <th>Policy Number</th>
        <th>Customer Name</th>
        <th>Claim Type</th>
        <th>Claim Amount</th>
        <th>Incident Date</th>
        <th>Description</th>
        <th>Status</th>
    </tr>

    <c:if test="${not empty temp}">
        <tr>
            <td>${temp.claimId}</td>
            <td>${temp.policyNumber}</td>
            <td>${temp.customerName}</td>
            <td>${temp.claimType}</td>
            <td>₹ ${temp.claimAmount}</td>
            <td>${temp.incidentDate}</td>
            <td>${temp.description}</td>
            <td>${temp.claimStatus}</td>
        </tr>
    </c:if>

</table>

</body>
</html>
