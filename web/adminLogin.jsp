<%-- 
    Document   : adminLogin
    Created on : Jan 19, 2026, 3:14:05 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    height: 100vh;
    background: #eef6f3;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Arial;
}

.login-wrapper {
    width: 900px;
    height: 520px;
    background: white;
    border-radius: 22px;
    display: flex;
    overflow: hidden;
    box-shadow: 0 30px 60px rgba(0,0,0,0.12);
}

.login-image {
    width: 50%;
    background: url("img/background login.png") center/cover no-repeat;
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
    left: -2px;
    top: 30px;
    bottom: 30px;
    width: 3px;
    background: linear-gradient(to bottom, transparent, rgba(90,174,255,0.4), transparent);
}

h2 {
    font-size: 26px;
    margin-bottom: 30px;
}

input {
    width: 100%;
    padding: 14px;
    margin-bottom: 16px;
    border-radius: 12px;
    border: 1px solid #e5e7eb;
    font-size: 15px;
    outline: none;
}

input:focus {
    border-color: #6ab8ff;
    box-shadow: 0 0 0 3px rgba(106,184,255,0.25);
}

button.login-btn {
    width: 100%;
    padding: 14px;
    margin-top: 10px;

    border-radius: 14px;
    border: none;
    background: linear-gradient(90deg, #9ed2ff, #5aaeff);
    color: white;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
}

button.login-btn:hover {
    box-shadow: 0 10px 25px rgba(90,174,255,0.4);
    transform: scale(1.02);
}

.nav-buttons {
    margin-top: 20px;
    display: flex;
    gap: 10px;
}

.nav-buttons a {
    flex: 1;
    text-align: center;
    padding: 12px;
    border-radius: 12px;

    background: #f6c1d1;
    color: white;
    font-weight: 700;
    letter-spacing: 0.2px;
    text-decoration: none;
    transition: all 0.2s;
}

.nav-buttons a:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 15px rgba(246,193,209,0.4);
}

.links {
    margin-top: 15px;
    text-align: center;
}

.links a {
    font-size: 13px;
    color: #4b5563;
    text-decoration: none;
}

.links a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="login-wrapper">

    <div class="login-image"></div>

    <div class="login-form">
        <h2>Admin Login</h2>

        <form method="post" action="AdminLoginServlet">
            <input name="email" placeholder="Email" required>
            <input name="password" type="password" placeholder="Password" required>

            <button type="submit" class="login-btn">Login</button>
        </form>


        <div class="nav-buttons">
            <a href="studentLogin.jsp">Student Login</a>
            <a href="counselorLogin.jsp">Counselor Login</a>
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
