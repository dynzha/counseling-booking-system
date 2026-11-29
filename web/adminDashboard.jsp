<%-- 
    Document   : adminDashboard
    Created on : Jan 19, 2026, 9:43:55 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="bean.Appointment" %>
<%@ page import="bean.Counselor" %>
<%@ page import="bean.Student" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Admin Dashboard</title>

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

.sidebar a:hover {
  background: rgba(0,0,0,0.06);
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
  color: #1c1c1e;
  text-decoration: none;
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
  margin-bottom: 25px;
  align-items: center;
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
  user-select: none;
}

.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(260px,1fr));
  gap: 20px;
}

.card {
  background: rgba(255,255,255,0.9);
  border-radius: 16px;
  padding: 24px 30px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.08);
  display: flex;
  align-items: center;
  gap: 18px;
  min-height: 110px;
}

.card-icon {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  font-size: 24px;
  opacity: 0.9;
}

.icon-appointments { background: #d6d8ff; color: #6366f1; }
.icon-counselors { background: #d4f1dc; color: #22c55e; }
.icon-students { background: #ffe5cc; color: #f97316; }

.card-text {
  display: flex;
  flex-direction: column;
  user-select: none;
}

.card-text .label {
  font-size: 15px;
  color: #5b6475;
  margin-bottom: 6px;
  font-weight: 500;
}

.card-text .value {
  font-size: 28px;
  font-weight: 700;
}

.chart-card {
  margin-top: 30px;
  background: rgba(255,255,255,0.9);
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

.chart-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 15px;
}

.chart-container {
  max-width: 420px;
}
</style>

<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
</head>

<body>
<div class="wrapper">

<nav class="sidebar">
  <h2 class="logo">Admin</h2>
  <a class="active" href="AdminDashboardServlet">Dashboard</a>
    <!-- IMPORTANT: Navigation links to different servlets -->
  <a href="AdminAppointmentServlet">Appointments</a>
  <a href="AdminCounselorServlet">Counselors</a>
  <a href="AdminStudentServlet">Students</a>
  <a href="LogoutServlet">Logout</a>
</nav>

<main class="main-content">
<header class="header">
  <h1>Dashboard</h1>
  <div class="avatar">A</div>
</header>

<%
    List<Appointment> appointments =
        (List<Appointment>) request.getAttribute("appointments");
    List<Counselor> counselors =
        (List<Counselor>) request.getAttribute("counselors");
    List<Student> students =
        (List<Student>) request.getAttribute("students");
    //getting chart data for pie char
    List<Object[]> appointmentTypeData =
        (List<Object[]>) request.getAttribute("appointmentTypeData");
%>

<div class="grid">

  <div class="card">
    <div class="card-icon icon-appointments">
      <span class="material-icons">event_note</span>
    </div>
    <div class="card-text">
      <div class="label">Total Appointments</div>
      <div class="value"><%= appointments != null ? appointments.size() : 0 %></div>
    </div>
  </div>

  <div class="card">
    <div class="card-icon icon-counselors">
      <span class="material-icons">person</span>
    </div>
    <div class="card-text">
      <div class="label">Total Counselors</div>
      <div class="value"><%= counselors != null ? counselors.size() : 0 %></div>
    </div>
  </div>

  <div class="card">
    <div class="card-icon icon-students">
      <span class="material-icons">school</span>
    </div>
    <div class="card-text">
      <div class="label">Total Students</div>
      <div class="value"><%= students != null ? students.size() : 0 %></div>
    </div>
  </div>

</div>

<div class="chart-card">
  <div class="chart-title">Appointments by Counseling Type</div>
  <div class="chart-container">
    <canvas id="appointmentPie"></canvas>
  </div>
</div>

</main>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
new Chart(document.getElementById('appointmentPie'), {
  type: 'pie',
  data: {
    labels: [
      <% if (appointmentTypeData != null) {
           for (Object[] row : appointmentTypeData) { %>
             "<%= row[0] %>",
      <% }} %>
    ],
    datasets: [{
      data: [
        <% if (appointmentTypeData != null) {
             for (Object[] row : appointmentTypeData) { %>
               <%= row[1] %>,
        <% }} %>
      ],
      backgroundColor: [
        '#6366f1','#22c55e','#f97316','#ef4444','#14b8a6','#a855f7'
      ]
    }]
  },
  options: {
    responsive: true,
    plugins: {
      legend: { position: 'bottom' }
    }
  }
});
</script>

</body>
</html>