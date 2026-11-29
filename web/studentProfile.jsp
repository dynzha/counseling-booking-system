<%-- 
    Document   : studentProfile
    Created on : Jan 19, 2026, 9:25:37 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>My Profile</title>

<style>
* { box-sizing: border-box; margin: 0; padding: 0; }

body {
    height: 100vh;
    background: #f4f6f5;
    font-family: Arial, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
}

.bg-floating { position: fixed; inset: 0; z-index: 0; pointer-events: none; }
#orbit-center { position: absolute; inset: 0; }
.cube { position: absolute; width: 240px; opacity: 0.65; }
.cube img { width: 100%; height: 100%; object-fit: contain; filter: drop-shadow(0 12px 20px rgba(0,0,0,0.15)); }

.container {
    position: relative;
    width: 560px;
    padding: 52px;
    background: rgba(255,255,255,0.95);
    border-radius: 28px;
    box-shadow: 0 30px 60px rgba(0,0,0,0.15);
    z-index: 2;
}

.back-arrow {
    position: absolute;
    top: 26px;
    left: 26px;
    font-size: 26px;
    cursor: pointer;
    transition: transform 0.2s ease;
}
.back-arrow:hover { transform: scale(1.35); }

h2 { text-align: center; margin-bottom: 30px; color: #101828; font-size: 30px; }

.form-group { margin-bottom: 22px; position: relative; }
label { font-weight: 600; font-size: 16px; color: #344054; }
input {
    width: 100%;
    padding: 16px;
    margin-top: 8px;
    border-radius: 14px;
    border: 1px solid #d0d5dd;
    font-size: 16px;
}
input:focus {
    border-color: #6ab8ff;
    box-shadow: 0 0 0 3px rgba(106,184,255,0.25);
}

.pass-toggle {
    position: absolute;
    top: 44px;
    right: 16px;
    width: 24px;
    height: 24px;
    cursor: pointer;
}

button, a.btn {
    width: 100%;
    padding: 18px;
    border-radius: 18px;
    border: none;
    font-weight: 600;
    font-size: 16px;
    margin-top: 18px;
    cursor: pointer;
    text-align: center;
    text-decoration: none;
    display: block;
    transition: transform 0.15s ease;
}
button:hover, a.btn:hover { transform: scale(1.06); }
.primary { background: linear-gradient(90deg, #9ed2ff, #5aaeff); color: white; }
.secondary { background: #e4e7ec; color: #344054; }

</style>
</head>

<body>

<div class="container">

    <span class="back-arrow" onclick="location.href='studentDashboard.jsp'">←</span>
    <h2>My Profile</h2>

    <form action="StudentProfileServlet" method="post">

        <div class="form-group">
            <label>Full Name</label>
            <input name="fullname" value="${student.fullname}" required>
        </div>

        <div class="form-group">
            <label>Student ID</label>
            <input value="${student.studentNo}" readonly>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input name="email" value="${student.email}" required>
        </div>

        <div class="form-group">
            <label>Phone</label>
            <input name="phone" value="${student.phone}" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input name="password" type="password" value="${student.password}" required>
        </div>

        <button class="primary" type="submit">Save Changes</button>
        <a href="studentDashboard.jsp" class="btn secondary">Back</a>

        <c:if test="${not empty success}">
            <p style="color:green;text-align:center;">${success}</p>
        </c:if>

        <c:if test="${not empty error}">
            <p style="color:red;text-align:center;">${error}</p>
        </c:if>

    </form>
</div>

</body>
</html>