<%-- 
    Document   : studentRegister
    Created on : Jan 19, 2026, 3:10:54 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register</title>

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
    height: 560px;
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
    padding: 50px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}
input, button {
    width: 100%;
    padding: 14px;
    margin-bottom: 16px;
    border-radius: 12px;
    border: 1px solid #e5e7eb;
}
button {
    background: linear-gradient(90deg, #9ed2ff, #5aaeff);
    color: white;
    font-weight: 600;
    cursor: pointer;
}

.back-btn {
    margin-top: 4px; 
}

.back-btn a {
    display: block;
    width: 100%;
    padding: 12px; 
    border-radius: 12px;
    background: #9ca3af;
    color: white;
    font-weight: 600;
    text-decoration: none;
    text-align: center;
    transition: background 0.2s ease;
}

.back-btn a:hover {
    background: #6b7280; 
}

</style>
</head>

<body>
<div class="login-wrapper">
    <div class="login-image"></div>
    <div class="login-form">
        <h2>Create Account</h2>

        <form method="post" action="StudentRegisterServlet">
            <input name="fullname" placeholder="Full Name" required>
            <input name="studentNo" placeholder="Student ID" required>
            <input name="email" type="email" placeholder="Email" required>
            <input name="password" type="password" placeholder="Password" required>
            <input name="confirmPassword" type="password" placeholder="Confirm Password" required>
            <input name="phone" placeholder="Phone Number" required>
            <button type="submit">Register</button>
        </form>

        <div class="back-btn">
    <a href="studentLogin.jsp">Back to Student Login</a>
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
