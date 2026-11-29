<%-- 
    Document   : studentDashboard
    Created on : Jan 19, 2026, 3:15:19 PM
    Author     : VIVOBOOK GAMING
--%>

<%@page import="bean.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    String fullname = student.getFullname();

    String firstName = fullname;
    if (fullname != null && fullname.contains(" ")) {
        firstName = fullname.substring(0, fullname.indexOf(" "));
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  min-height: 100vh;
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Arial, sans-serif;
  background: #e9f7f3;
  display: flex;
  justify-content: center;
  align-items: center;
}

.container {
  width: 1100px;
  max-width: 95%;
  background: #e9f7f3;
  border-radius: 32px;
  padding: 60px;
  display: flex;
  align-items: center;
  gap: 60px;
}

.left {
  flex: 1.2;
}

.left h2 {
  font-size: 52px;
  line-height: 1.1;
  font-weight: 800;
  color: #101828;
  margin-bottom: 20px;
}

.left h2 span {
  color: #0f766e;
  font-style: italic;
}

.left p {
  font-size: 18px;
  color: #475467;
  max-width: 520px;
  margin-bottom: 36px;
}

.actions {
  max-width: 360px;
}

.actions a {
  display: block;
  padding: 16px 20px;
  margin-bottom: 14px;
  border-radius: 16px;
  text-decoration: none;
  font-weight: 600;
  font-size: 16px;

  background: #ffffff;
  color: #101828;
  border: 2px solid #fb923c;

  transition: background 0.25s ease, color 0.25s ease, box-shadow 0.25s ease;
}

.actions a:hover {
  background: #fb923c;
  color: #ffffff;
  box-shadow: 0 10px 28px rgba(251, 146, 60, 0.35);
}

.actions a.danger {
  border-color: #fca5a5;
  color: #b91c1c;
}

.actions a.danger:hover {
  background: #ef4444;
  color: #ffffff;
  box-shadow: 0 10px 28px rgba(239, 68, 68, 0.35);
}

.right {
  flex: 1;
  display: flex;
  justify-content: center;
}

.right img {
  width: 100%;
  max-width: 420px;
  border-radius: 24px;
  transform: rotate(-6deg);
  box-shadow: 0 30px 60px rgba(0,0,0,0.18);
  background: white;
  padding: 12px;
}

@media (max-width: 900px) {
  .container {
    padding: 40px;
  }

  .left h2 {
    font-size: 40px;
  }

  .right img {
    transform: rotate(0);
  }
}
</style>
</head>

<body>

<div class="container">

  <div class="left">
    <h2>
      Welcome, <span><%= firstName %></span><br>
      your student support hub
    </h2>

    <p>
      Manage counseling, connect with advisors and book sessions easily,
      all in one modern dashboard :>
    </p>

    <div class="actions">
      <a href="studentBookAppointment.jsp" class="primary">Book Appointment</a>
      <a href="StudentProfileServlet">My Profile</a>
      <a href="StudentCounselorServlet">Counselors</a>
      <a href="CancelAppointmentServlet">Cancel Appointment</a>
      <a href="LogoutServlet" class="danger">Logout</a>
    </div>
  </div>

  <div class="right">
    <img src="img/home img.jpg" alt="Student Counseling">
  </div>

</div>

</body>
</html>