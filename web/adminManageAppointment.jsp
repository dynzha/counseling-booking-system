<%-- 
    Document   : adminManageAppointment
    Created on : Jan 21, 2026, 12:57:15 AM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, bean.Appointment" %>

<%
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Manage Appointments</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system,BlinkMacSystemFont,"SF Pro Text","Segoe UI",Helvetica,Arial,sans-serif; }
body { background: linear-gradient(180deg, #f5f6f7, #e9ebee); color:#1c1c1e; }
.wrapper { display:flex; min-height:100vh; }
.sidebar { width:230px; padding:20px; background: rgba(255,255,255,0.75); backdrop-filter: blur(20px); border-right:1px solid rgba(0,0,0,0.08); }
.sidebar a:hover { background: rgba(0,0,0,0.06); }
.logo { font-size:22px; font-weight:600; margin-bottom:25px; }
.sidebar a { display:block; padding:10px 14px; margin-bottom:6px; border-radius:10px; text-decoration:none; color:#1c1c1e; }
.sidebar a.active { background: rgba(0,122,255,0.15); color:#007aff; font-weight:500; }
.main-content { flex:1; padding:30px; }
.header { display:flex; justify-content:space-between; align-items:center; margin-bottom:25px; }
.avatar { width:36px; height:36px; border-radius:50%; background:linear-gradient(135deg,#0a84ff,#5ac8fa); color:white; display:flex; align-items:center; justify-content:center; font-weight:600; }
.card { background: rgba(255,255,255,0.9); border-radius:16px; padding:18px; margin-bottom:20px; box-shadow:0 10px 25px rgba(0,0,0,0.08); }
.card p { margin-bottom:8px; }

.actions { 
    display: flex; 
    flex-wrap: wrap; 
    gap: 12px; 
    margin-top: 12px; 
}

.button-group {
    display: flex; 
    gap: 8px; 
}

button.btn { 
    padding:10px 14px; 
    border-radius:10px; 
    border:none; 
    cursor:pointer; 
    font-weight:500; 
    font-size:14px; 
    min-width:90px; 
    text-align:center;
    transition: 0.2s;
}

button.btn.primary { background:#007aff; color:white; }
button.btn.secondary { background:#16a34a; color:white; } /* darker green for complete */
button.btn.danger { background:#ff3b30; color:white; }

button.btn:hover { opacity:0.85; }

.form-inline { display:flex; gap:10px; margin-top:12px; flex-wrap:wrap; width:100%; }
input, select { padding:10px 12px; border-radius:10px; border:1px solid rgba(0,0,0,0.15); font-size:14px; }

details.card summary { font-weight:600; font-size:16px; cursor:pointer; padding:12px 18px; list-style:none; user-select:none; border-radius:16px; background:rgba(0,122,255,0.15); color:#007aff; margin-bottom:8px; display:inline-block; width:fit-content; }
details.card summary::-webkit-details-marker { display:none; }
details.card summary::before { content:"▶"; display:inline-block; margin-right:8px; transition: transform 0.3s ease; }
details.card[open] summary::before { transform:rotate(90deg); }
.success { color: #16a34a; font-weight: 600; margin-bottom: 12px; }
.error { color: #d9534f; font-weight: 600; margin-bottom: 12px; }
</style>
<script>
window.onload = function() {
    <% if(success != null){ %>
        alert("<%= success.replace("\"","\\\"") %>");
    <% } %>
    <% if(error != null){ %>
        alert("Error: <%= error.replace("\"","\\\"") %>");
    <% } %>
};
</script>
</head>
<body>
<div class="wrapper">

<nav class="sidebar">
  <h2 class="logo">Admin</h2>
  <a href="AdminDashboardServlet">Dashboard</a>
  <a href="AdminAppointmentServlet" class="active">Appointments</a>
  <a href="AdminCounselorServlet">Counselors</a>
  <a href="AdminStudentServlet">Students</a>
  <a href="LogoutServlet">Logout</a>
</nav>

<main class="main-content">

<header class="header">
  <h1>Appointments</h1>
  <div class="avatar">A</div>
</header>

<form method="get" action="AdminAppointmentServlet" class="form-inline">
    <input type="number" name="searchStudentId" placeholder="Search by Student ID" value="<%= request.getParameter("searchStudentId") != null ? request.getParameter("searchStudentId") : "" %>">
    <select name="filterType">
        <option value="">All Types</option>
        <option value="Academic" <%= "Academic".equals(request.getParameter("filterType"))?"selected":"" %>>Academic</option>
        <option value="Personal" <%= "Personal".equals(request.getParameter("filterType"))?"selected":"" %>>Personal</option>
        <option value="Career" <%= "Career".equals(request.getParameter("filterType"))?"selected":"" %>>Career</option>
        <option value="Mental Health" <%= "Mental Health".equals(request.getParameter("filterType"))?"selected":"" %>>Mental Health</option>
    </select>
    <select name="filterStatus">
        <option value="">All Status</option>
        <option value="Pending" <%= "Pending".equals(request.getParameter("filterStatus"))?"selected":"" %>>Pending</option>
        <option value="Completed" <%= "Completed".equals(request.getParameter("filterStatus"))?"selected":"" %>>Completed</option>
        <option value="Cancelled" <%= "Cancelled".equals(request.getParameter("filterStatus"))?"selected":"" %>>Cancelled</option>
        <option value="Expired" <%= "Expired".equals(request.getParameter("filterStatus"))?"selected":"" %>>Expired</option>
    </select>
    <button class="btn primary" type="submit">Filter</button>
    <button class="btn danger" type="button" onclick="window.location='AdminAppointmentServlet'">Reset</button>
</form>

<br>

<details class="card">
<summary>Add New Appointment</summary>
<form method="post" action="AdminAppointmentServlet" class="form-inline">
  <input type="hidden" name="action" value="add">
  <select name="ctype" required>
    <option disabled selected>Type</option>
    <option>Academic</option>
    <option>Personal</option>
    <option>Career</option>
    <option>Mental Health</option>
  </select>
  
  <input type="date" name="date" required>
  
  <select name="time" required>
    <option disabled selected>Time</option>
    <option>08:00</option>
    <option>10:00</option>
    <option>14:00</option>
    <option>16:00</option>
  </select>
  
  <input type="number" name="studentId" placeholder="Student ID" required>
  <button class="btn primary">Add Appointment</button>
</form>
</details>

<% if (appointments != null && !appointments.isEmpty()) {
   for (Appointment a : appointments) { %>

<div class="card">
<p><b>ID:</b> <%= a.getAppointmentId() %></p>
<p><b>Student:</b> <%= a.getStudentId() %></p>
<p><b>Counselor:</b> <%= a.getCounselorId() %></p>
<p><b>Type:</b> <%= a.getCounselingType() %></p>
<p><b>Date:</b> <%= a.getAppointmentDate() %></p>
<p><b>Time:</b> <%= a.getAppointmentTime() %></p>
<p><b>Status:</b> <%= a.getStatus() != null ? a.getStatus().substring(0,1).toUpperCase() + a.getStatus().substring(1).toLowerCase() : "" %></p>

<div class="actions">
  <div class="button-group">
    <form method="get" action="AdminAppointmentServlet">
      <input type="hidden" name="action" value="edit">
      <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
      <button class="btn primary">Edit</button>
    </form>

    <form method="post" action="AdminAppointmentServlet" onsubmit="return confirm('Delete appointment?');">
      <input type="hidden" name="action" value="delete">
      <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
      <button class="btn danger">Delete</button>
    </form>
  </div>

  <% if (!"Completed".equalsIgnoreCase(a.getStatus()) && !"Cancelled".equalsIgnoreCase(a.getStatus())) { %>
  <div class="button-group">
    <form method="post" action="AdminAppointmentServlet" onsubmit="return confirm('Mark this appointment as COMPLETED?');">
      <input type="hidden" name="action" value="complete">
      <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
      <button class="btn secondary">Complete</button>
    </form>

    <form method="post" action="AdminAppointmentServlet" onsubmit="return confirm('Cancel this appointment?');">
      <input type="hidden" name="action" value="cancel">
      <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
      <button class="btn danger">Cancel</button>
    </form>
  </div>
  <% } %>
</div>
</div>

<% }} else { %>
<div class="card"><p>No appointments found.</p></div>
<% } %>

</main>
</div>
</body>
</html>
