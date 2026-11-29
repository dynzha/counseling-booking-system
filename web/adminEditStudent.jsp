<%-- 
    Document   : adminEditStudent
    Created on : Jan 21, 2026, 9:49:53 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="bean.Student" %>

<%
Student s = (Student) request.getAttribute("student");
if (s == null) {
    response.sendRedirect("AdminStudentServlet");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edit Student</title>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text",
               "Segoe UI", Helvetica, Arial, sans-serif;
}

body {
  background: linear-gradient(180deg, #f5f6f7, #e9ebee);
  color: #1c1c1e;
}

.wrapper {
  display: flex;
  min-height: 100vh;
}

.sidebar {
  width: 230px;
  padding: 20px;
  background: rgba(255,255,255,0.75);
  backdrop-filter: blur(20px);
  border-right: 1px solid rgba(0,0,0,0.08);
}

.logo {
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 25px;
}

.sidebar a {
  display: block;
  padding: 10px 14px;
  margin-bottom: 6px;
  border-radius: 10px;
  text-decoration: none;
  color: #1c1c1e;
}

.sidebar a.active {
  background: rgba(0,122,255,0.15);
  color: #007aff;
  font-weight: 500;
}

.main-content {
  flex: 1;
  padding: 30px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
}

.avatar {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  background: linear-gradient(135deg,#0a84ff,#5ac8fa);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
}

.card {
  background: #fff;
  padding: 28px;
  border-radius: 16px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 15px;
}

label {
  font-size: 13px;
  opacity: 0.7;
  display: block;
  margin-bottom: 6px;
}

input {
  width: 100%;
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid rgba(0,0,0,0.15);
}

input[disabled] {
  background: #eee;
}

.btn {
  padding: 10px 16px;
  border-radius: 10px;
  border: none;
  cursor: pointer;
  font-weight: 600;
}

.primary { background: #007aff; color: white; }
.secondary {
  background: #ccc;
  color: #333;
  text-decoration: none;
  margin-left: 10px;
}

.hr-divider {
  margin: 28px 0;
  border: none;
  height: 1px;
  background: rgba(0,0,0,0.08);
}
</style>
</head>

<body>
<div class="wrapper">

  <nav class="sidebar">
    <h2 class="logo">Admin</h2>
    <a href="AdminDashboardServlet">Dashboard</a>
    <a href="AdminAppointmentServlet">Appointments</a>
    <a href="AdminCounselorServlet">Counselors</a>
    <a href="AdminStudentServlet" class="active">Students</a>
    <a href="LogoutServlet">Logout</a>
  </nav>

  <main class="main-content">

    <header class="header">
      <h1>Edit Student</h1>
      <div class="avatar">A</div>
    </header>

    <div class="card">
      <form method="post" action="AdminStudentServlet">

        <input type="hidden" name="action" value="update">
        <input type="hidden" name="studentId" value="<%= s.getStudentId() %>">

        <div class="form-grid">
          <div>
            <label>Student ID</label>
            <input type="text" disabled value="<%= s.getStudentId() %>">
          </div>

          <div>
            <label>Student No</label>
            <input type="text" name="studentNo" value="<%= s.getStudentNo() %>" required>
        </div>

        </div>

        <hr class="hr-divider">

        <div class="form-grid">

          <div>
            <label>Full Name</label>
            <input name="fullname" value="<%= s.getFullname() %>" required>
          </div>

          <div>
            <label>Email</label>
            <input name="email" value="<%= s.getEmail() %>" required>
          </div>

          <div>
            <label>Phone</label>
            <input name="phone" value="<%= s.getPhone() %>" required>
          </div>

          <div>
            <label>Password</label>
            <input name="password" value="<%= s.getPassword() %>" required>
          </div>

        </div>

        <br>

        <button class="btn primary">Save Changes</button>
        <a href="AdminStudentServlet" class="btn secondary">Cancel</a>

      </form>
    </div>

  </main>
</div>
</body>
</html>
