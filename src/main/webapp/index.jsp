
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insurance Claim Management</title>

<style>

/* General CSS */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background-color: #f4f7fc;
    color: #263449;
}

/* Navbar */
.navbar {
    height: 75px;
    background-color: #102a43;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 8%;
}

.logo {
    color: white;
    font-size: 23px;
    font-weight: bold;
}

.logo span {
    color: #38bdf8;
}

.nav-links a {
    color: white;
    text-decoration: none;
    margin-left: 30px;
    font-size: 15px;
}

.nav-links a:hover {
    color: #38bdf8;
}

/* Hero Section */
.hero {
    min-height: 530px;
    background: linear-gradient(120deg, #102a43, #1e6091);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 60px 8%;
    color: white;
}

.hero-content {
    max-width: 580px;
}

.hero-content h1 {
    font-size: 45px;
    line-height: 1.3;
    margin-bottom: 20px;
}

.hero-content h1 span {
    color: #38bdf8;
}

.hero-content p {
    font-size: 17px;
    line-height: 1.8;
    color: #dbeafe;
    margin-bottom: 30px;
}

.buttons a {
    display: inline-block;
    padding: 14px 25px;
    border-radius: 6px;
    text-decoration: none;
    margin-right: 12px;
    font-weight: bold;
}

.primary-btn {
    background-color: #38bdf8;
    color: #102a43;
}

.secondary-btn {
    border: 2px solid white;
    color: white;
}

.primary-btn:hover {
    background-color: white;
}

.secondary-btn:hover {
    background-color: white;
    color: #102a43;
}

/* Hero Illustration */
.hero-image {
    width: 350px;
    height: 280px;
    background-color: rgba(255,255,255,0.12);
    border: 1px solid rgba(255,255,255,0.2);
    border-radius: 20px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 110px;
}

/* Features Section */
.features {
    padding: 65px 8%;
    text-align: center;
}

.section-title {
    font-size: 32px;
    color: #102a43;
    margin-bottom: 12px;
}

.section-desc {
    color: #64748b;
    margin-bottom: 40px;
}

.feature-container {
    display: flex;
    gap: 25px;
    justify-content: center;
}

.feature-card {
    background-color: white;
    padding: 30px 22px;
    border-radius: 12px;
    flex: 1;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
    transition: 0.3s;
}

.feature-card:hover {
    transform: translateY(-8px);
}

.feature-icon {
    font-size: 42px;
    margin-bottom: 18px;
}

.feature-card h3 {
    color: #102a43;
    margin-bottom: 12px;
}

.feature-card p {
    color: #64748b;
    line-height: 1.6;
}

/* About Section */
.about {
    background-color: #eaf3fa;
    padding: 60px 8%;
    text-align: center;
}

.about h2 {
    font-size: 30px;
    color: #102a43;
    margin-bottom: 18px;
}

.about p {
    max-width: 800px;
    margin: auto;
    line-height: 1.8;
    color: #526579;
}

/* Footer */
.footer {
    background-color: #102a43;
    color: white;
    text-align: center;
    padding: 25px;
}

.footer p {
    font-size: 14px;
    color: #cbd5e1;
}

/* Responsive Design */
@media(max-width: 768px) {

    .navbar {
        flex-direction: column;
        height: auto;
        padding: 20px;
        gap: 18px;
    }

    .nav-links a {
        margin: 8px;
    }

    .hero {
        flex-direction: column;
        text-align: center;
        gap: 40px;
    }

    .hero-content h1 {
        font-size: 32px;
    }

    .hero-image {
        width: 100%;
        max-width: 300px;
    }

    .feature-container {
        flex-direction: column;
    }
}

</style>
</head>

<body>

<!-- Navbar -->
<header class="navbar">

    <div class="logo">
        Insure<span>Care</span>
    </div>

    <nav class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="#about">About</a>
        <a href="#services">Services</a>
        <a href="${pageContext.request.contextPath}/register">Register Claim</a>
        
         </nav>

</header>


 <section class="hero">

    <div class="hero-content">

        <h1>
            Your Protection,<br>
            Our <span>Priority.</span>
        </h1>

        <p>
            Manage your insurance claims easily and securely.
            Register new claims, track claim details and get a
            smooth claim management experience with InsureCare.
        </p>

        <div class="buttons">

            <a href="${pageContext.request.contextPath}/register"
               class="primary-btn">
                Register Claim
            </a>

            <a href="${pageContext.request.contextPath}/display"
               class="secondary-btn">
                View Claims
            </a>

        </div>

    </div>

    <div class="hero-image">
        🛡️
    </div>

</section>


<!-- Features Section -->
<section class="features" id="services">

    <h2 class="section-title">Our Services</h2>

    <p class="section-desc">
        Simple and reliable insurance claim management services.
    </p>

    <div class="feature-container">

        <div class="feature-card">
            <div class="feature-icon">📝</div>
            <h3>Easy Registration</h3>
            <p>
                Register your insurance claims quickly
                through a simple registration process.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">📋</div>
            <h3>Claim Management</h3>
            <p>
                View and manage your insurance claim
                information in one place.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">🔒</div>
            <h3>Secure Information</h3>
            <p>
                Keep your insurance claim details
                organized and accessible.
            </p>
        </div>

    </div>

</section>


<!-- About Section -->
<section class="about" id="about">

    <h2>About InsureCare</h2>

    <p>
        InsureCare is an Insurance Claim Management System
        designed to simplify the claim registration and
        management process. It helps users register claims,
        view claim records and manage claim information
        through a user-friendly interface.
    </p>

</section>


<!-- Footer -->
<footer class="footer">

    <p>
        © 2026 InsureCare | Insurance Claim Management System
    </p>

    <p style="margin-top:10px;">
        Designed with care for a better experience.
    </p>

</footer>

</body>
</html>
