<%-- 
    Document   : studentLogin
    Created on : Jan 19, 2026, 3:10:06 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Student Login</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #eef6f3;
    font-family: -apple-system, BlinkMacSystemFont,
                 "Segoe UI", Helvetica, Arial, sans-serif;
}

.login-wrapper {
    width: 900px;
    height: 520px;
    background: #fff;
    border-radius: 22px;
    display: flex;
    overflow: hidden;
    box-shadow: 0 30px 60px rgba(0,0,0,0.12);
}

.login-image {
    width: 50%;
    background: url("img/background login.png") center/cover no-repeat;
    position: relative;
}

.image-overlay {
    position: absolute;
    bottom: 40px;
    left: 40px;
    right: 40px;
    background: rgba(255,255,255,0.75);
    backdrop-filter: blur(10px);
    padding: 20px;
    border-radius: 14px;
    font-size: 14px;
    color: #333;
}

.login-form {
    width: 50%;
    padding: 60px 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
}

.login-form::before {
    content: "";
    position: absolute;
    left: -1px;
    top: 40px;
    bottom: 40px;
    width: 1px;
    background: rgba(0, 0, 0, 0.06);
}

.login-form h2 {
    font-size: 26px;
    font-weight: 700;
    margin-bottom: 30px;
}

input {
    width: 100%;
    padding: 14px;
    margin-bottom: 16px;
    border-radius: 12px;
    border: 1px solid #e5e7eb;
    font-size: 15px;
}

input:focus {
    border-color: #6ab8ff;
    box-shadow: 0 0 0 3px rgba(106,184,255,0.25);
}

button {
    width: 100%;
    padding: 14px;
    margin-top: 10px;
    border-radius: 14px;
    border: none;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    user-select: none;
}

button:hover {
    transform: scale(1.04);
}

.btn-primary {
    background: linear-gradient(90deg, #9ed2ff, #5aaeff);
    color: white;
}

.btn-primary:hover {
    box-shadow: 0 10px 25px rgba(90,174,255,0.4);
}

.btn-pink {
    background: #f6c1d1;
    color: white;
}

.btn-pink:hover {
    box-shadow: 0 10px 25px rgba(246,193,209,0.6);
}

.alt-buttons {
    margin-top: 14px;
    display: flex;
    gap: 10px;
}

.register-link {
    margin-top: 18px;
    text-align: center;
    font-size: 14px;
}

.register-link a {
    color: #5aaeff;
    text-decoration: none;
}

.register-link a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="login-wrapper">

    <div class="login-image">
        <div class="image-overlay">
            <strong>Welcome to the community</strong><br>
            Login to explore
        </div>
    </div>

    <div class="login-form">
        <h2>Student Login</h2>

        <form method="post" action="StudentLoginServlet">
            <input id="loginEmail" name="email" type="email" placeholder="Email" required>

            <input id="loginPass" name="password" type="password" placeholder="Password" required>

            <button type="submit" class="btn-primary">Continue</button>
        </form>

        <div class="alt-buttons">
            <button class="btn-pink" onclick="location.href='adminLogin.jsp'">
                Admin Login
            </button>
            <button class="btn-pink" onclick="location.href='counselorLogin.jsp'">
                Counselor Login
            </button>
        </div>

        <div class="register-link">
            Don’t have an account?
            <a href="studentRegister.jsp">Register here</a>
        </div>
    </div>

</div>
    
    <% if (request.getAttribute("error") != null) { %>
    <script>
        alert("<%= request.getAttribute("error") %>");
    </script>
<% } %>

</body>
</html>
