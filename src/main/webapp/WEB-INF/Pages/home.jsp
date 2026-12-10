 
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Insurance Claim Management System</title>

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
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 21px;
    font-weight: bold;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-size: 14px;
}

.navbar a:hover {
    color: #9ecbff;
}

/* Hero Section */
.hero {
    min-height: 420px;
    background: linear-gradient(120deg, #17365d, #3275b9);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 50px 20px;
}

.hero-content {
    max-width: 750px;
}

.hero h1 {
    font-size: 38px;
    margin-bottom: 18px;
}

.hero p {
    font-size: 17px;
    line-height: 1.7;
    margin-bottom: 28px;
}

.btn {
    display: inline-block;
    background: white;
    color: #17365d;
    padding: 13px 28px;
    border-radius: 5px;
    text-decoration: none;
    font-weight: bold;
}

.btn:hover {
    background: #e2edfa;
}

/* Features */
.features {
    padding: 45px 7%;
    text-align: center;
}

.features h2 {
    color: #17365d;
    font-size: 27px;
    margin-bottom: 30px;
}

.feature-container {
    display: flex;
    justify-content: center;
    gap: 25px;
    flex-wrap: wrap;
}

.feature-box {
    background: white;
    width: 280px;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0 3px 12px #ddd;
}

.feature-box h3 {
    color: #17365d;
    margin-bottom: 12px;
}

.feature-box p {
    color: #555;
    line-height: 1.6;
    font-size: 14px;
}

/* Footer */
.footer {
    background: #17365d;
    color: white;
    text-align: center;
    padding: 16px;
    margin-top: 25px;
    font-size: 13px;
}

/* Mobile */
@media(max-width: 600px) {
    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .navbar a {
        margin: 0 8px;
    }

    .hero h1 {
        font-size: 27px;
    }

    .hero p {
        font-size: 14px;
    }
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="logo">Insurance Portal</div>

    <div>
        <a href="home">Home</a>
        <a href="register">Register Claim</a>
        <a href="display">View Claims</a>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
        <h1>Insurance Claim Management System</h1>

        <p>
            A simple and reliable platform to register and manage
            your insurance claims. Submit your claim details and
            keep track of your claim information easily.
        </p>

        <a class="btn"
           href="register">
           Register Your Claim </a>
            </div>
   </section>


<section class="features">
    <h2>Our Services</h2>

    <div class="feature-container">

        <div class="feature-box">
            <h3>Easy Registration</h3>
            <p>
                Register your insurance claim by entering
                your policy and incident details.
            </p>
        </div>

        <div class="feature-box">
            <h3>Claim Management</h3>
            <p>
                View registered insurance claims
                and their available information.
            </