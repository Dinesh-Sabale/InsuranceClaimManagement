<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Insurance Claim Management</title>

<style>

/* Common CSS */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f4f6fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

/* Navbar */

.navbar {
    background: #17365d;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    color: white;
    font-size: 21px;
    font-weight: bold;
}

.nav-links {
    display: flex;
    gap: 25px;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-size: 15px;
}

.nav-links a:hover {
    color: #b9d8ff;
}

/* Header */

.header {
    background: #244f80;
    color: white;
    text-align: center;
    padding: 35px 15px;
}

.header h1 {
    font-size: 28px;
    margin-bottom: 10px;
}

.header p {
    font-size: 15px;
    color: #e1eaf5;
}

/* Main Content */

.main-content {
    flex: 1;
    padding: 35px 15px;
}

.container {
    max-width: 650px;
    width: 100%;
    margin: auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.08);
}

.container h2 {
    text-align: center;
    color: #17365d;
    margin-bottom: 25px;
}

/* Messages */

.error {
    color: red;
    background: #ffeaea;
    padding: 10px;
    text-align: center;
    margin-bottom: 10px;
    border-radius: 5px;
}

.success {
    color: green;
    background: #e9f9ef;
    padding: 10px;
    text-align: center;
    margin-bottom: 10px;
    border-radius: 5px;
}

/* Form */

.form-group {
    margin-bottom: 18px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    color: #333;
}

input, select, textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
}

input:focus, select:focus, textarea:focus {
    outline: none;
    border-color: #244f80;
}

textarea {
    resize: vertical;
}

/* Button */

button {
    width: 100%;
    padding: 13px;
    background: #17365d;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #244f80;
}

/* Footer */

.footer {
    background: #17365d;
    color: white;
    text-align: center;
    padding: 20px;
    font-size: 14px;
}

/* Responsive Design */

@media screen and (max-width: 600px) {

    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .nav-links {
        gap: 15px;
        flex-wrap: wrap;
        justify-content: center;
    }

    .header h1 {
        font-size: 22px;
    }

    .container {
        padding: 20px;
    }
}

</style>
</head>

<body>

<!-- NAVBAR -->

<nav class="navbar">

    <div class="logo">
        Insurance Portal
    </div>

    <div class="nav-links">

        <a href="home">
            Home
        </a>

        <a href="register">
            Register Claim
        </a>

        <a href="display">
            View Claims
        </a>

    </div>

</nav>




<header class="header">

    <h1>Insurance Claim Management System</h1>

    <p>Manage and Register Your Insurance Claims Easily</p>

</header>


<!-- MAIN CONTENT -->

<main class="main-content">

    <div class="container">

        <h2>Claim Registration Form</h2>

        <p class="error">${error}</p>

        <p class="success">${msg}</p>


        <form action="save" method="post">

            <div class="form-group">

                <label for="policyNumber">Policy Number</label>

                <input type="text"
                       id="policyNumber"
                       name="policyNumber"
                       maxlength="30"
                       placeholder="Enter policy number"
                       required>

            </div>


            <div class="form-group">

                <label for="customerName">Customer Name</label>

                <input type="text"
                       id="customerName"
                       name="customerName"
                       pattern="[A-Za-z ]+"
                       maxlength="100"
                       placeholder="Enter customer name"
                       title="Only letters and spaces are allowed"
                       required>

            </div>


            <div class="form-group">

                <label for="claimType">Claim Type</label>

                <select id="claimType"
                        name="claimType"
                        required>

                    <option value="">Select Claim Type</option>
                    <option value="Accident">Accident</option>
                    <option value="Health">Health</option>
                    <option value="Vehicle">Vehicle</option>
                    <option value="Property">Property</option>
                    <option value="Other">Other</option>

                </select>

            </div>


            <div class="form-group">

                <label for="claimAmount">Claim Amount (₹)</label>

                <input type="number"
                       id="claimAmount"
                       name="claimAmount"
                       min="0.01"
                       step="0.01"
                       placeholder="Enter claim amount"
                       required>

            </div>


            <div class="form-group">

                <label for="incidentDate">Incident Date</label>

                <input type="date"
                       id="incidentDate"
                       name="incidentDate"
                       max="<%= java.time.LocalDate.now() %>"
                       required>

            </div>


            <div class="form-group">

                <label for="description">Claim Description</label>

                <textarea id="description"
                          name="description"
                          rows="4"
                          maxlength="1000"
                          placeholder="Enter claim description"
                          required></textarea>

            </div>


            <button type="submit">
                Register Claim
            </button>

        </form>

    </div>

</main>


<!-- FOOTER -->

<footer class="footer">

    <p>© 2026 Insurance Claim Management System. All Rights Reserved.</p>

</footer>

</body>
</html>
