
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Insurance Claim Management</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background-color: #f2f5fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

.header {
    background-color: #17365d;
    color: white;
    padding: 22px 40px;
}

.header h2 {
    font-size: 25px;
}

.header p {
    margin-top: 7px;
    color: #d5e3f5;
}

.container {
    width: 95%;
    margin: 35px auto;
    flex: 1;
}

.top-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
}

.top-section h2 {
    color: #17365d;
}

.btn {
    background-color: #2874a6;
    color: white;
    padding: 11px 18px;
    text-decoration: none;
    border-radius: 5px;
    font-size: 14px;
}

.btn:hover {
    background-color: #1b4f72;
}

/* Search CSS */
.search-box {
    margin-bottom: 20px;
}

.search-box input[type="text"] {
    padding: 11px;
    width: 300px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.search-box input[type="submit"] {
    padding: 11px 20px;
    background-color: #2874a6;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.search-box a {
    margin-left: 10px;
    color: #2874a6;
    text-decoration: none;
}

.table-box {
    background-color: white;
    padding: 20px;
    border-radius: 9px;
    box-shadow: 0 2px 12px #dce2eb;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background-color: #e8eef7;
    color: #17365d;
    padding: 14px 10px;
    text-align: left;
    font-size: 14px;
}

td {
    padding: 14px 10px;
    border-bottom: 1px solid #e5e9f0;
    color: #444;
    font-size: 13px;
}

tr:hover {
    background-color: #f7faff;
}

.status {
    background-color: #fff3cd;
    color: #856404;
    padding: 6px 12px;
    border-radius: 15px;
    font-size: 12px;
    font-weight: bold;
}

.footer {
    text-align: center;
    padding: 20px;
    color: #777;
    font-size: 13px;
}

</style>
</head>

<body>

<div class="header">

    <h2>Insurance Claim Management System</h2>
    <p>Manage and monitor all insurance claim records</p>

</div>

<div class="container">

    <div class="top-section">

        <h2>All Claim Records</h2>

        <a href="register" class="btn">
            + Add New Claim
        </a>

    </div>

    <!-- Search Filter -->
    <div class="search-box">

        <form action="search" method="get">

            <input type="text" name="keyword"
                   placeholder="Search Policy Number or Customer Name"
                   value="${keyword}">

            <input type="submit" value="Search">

            <a href="display">Clear Search</a>

        </form>

    </div>

    <div class="table-box">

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
                <th>Actions</th>
            </tr>

            <c:forEach var="e" items="${temp}">

                <tr>

                    <td>${e.claimId}</td>
                    <td>${e.policyNumber}</td>
                    <td>${e.customerName}</td>
                    <td>${e.claimType}</td>
                    <td>₹ ${e.claimAmount}</td>
                    <td>${e.incidentDate}</td>
                    <td>${e.description}</td>

                    <td>
                        <span class="status">${e.claimStatus}</span>
                    </td>

                   <td>
                    <a href="edit/${e.claimId}">Edit</a>

                <a href="delete/${e.claimId}"
                onclick="return confirm('Are you sure you want to delete this claim?')">
                 Delete
                </a>
</td>
                </tr>

            </c:forEach>

        </table>

    </div>

</div>

<div class="footer">

    Insurance Claim Management System | Spring MVC + Spring JDBC

</div>

</body>
</html>
