<%-- 
    Document   : counselorDashboard
    Created on : Jan 19, 2026, 9:43:06 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, bean.Appointment, bean.Counselor, java.text.SimpleDateFormat" %>

<%
    // ===== SESSION CHECK =====
    Counselor counselor = (Counselor) session.getAttribute("counselor");
    if (counselor == null) {
        response.sendRedirect("counselorLogin.jsp");
        return;
    }

    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    SimpleDateFormat sdfDate = new SimpleDateFormat("yyyy-MM-dd");
    SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Counselor – View Appointments</title>
<style>
/* ===== BASE STYLE ===== */
* { margin:0; padding:0; box-sizing:border-box; font-family:-apple-system, BlinkMacSystemFont, "Segoe UI", Arial; }
body { background: linear-gradient(180deg, #f5f6f7, #e9ebee); color:#1c1c1e; }
.wrapper { display:flex; min-height:100vh; }
.sidebar { width:230px; padding:20px; background:rgba(255,255,255,0.75); backdrop-filter: blur(20px); border-right:1px solid rgba(0,0,0,0.08); }
.sidebar a:hover { background: rgba(0,0,0,0.06); }
.logo { font-size:22px; font-weight:600; margin-bottom:25px; }
.sidebar a { display:block; padding:10px 14px; margin-bottom:6px; border-radius:10px; color:#1c1c1e; text-decoration:none; }
.sidebar a.active { background: rgba(0,122,255,0.15); color:#007aff; font-weight:500; }
.main-content { flex:1; padding:30px; }
.header { display:flex; justify-content:space-between; align-items:center; margin-bottom:25px; }
.avatar { width:36px; height:36px; border-radius:50%; background: linear-gradient(135deg,#0a84ff,#5ac8fa); color:white; display:flex; align-items:center; justify-content:center; font-weight:600; user-select:none; }
.card { background: rgba(255,255,255,0.9); border-radius:16px; padding:18px 24px; margin-bottom:20px; box-shadow:0 10px 25px rgba(0,0,0,0.08); }
.grid { display:grid; grid-template-columns: repeat(auto-fit,minmax(280px,1fr)); gap:20px; }
.card-title { font-weight:600; font-size:18px; margin-bottom:8px; }
.appointment-list { margin-top:10px; }
.appointment-item { background:#fff; border-radius:12px; padding:16px 20px; margin-bottom:15px; box-shadow:0 5px 15px rgba(0,0,0,0.05); display:flex; justify-content:space-between; align-items:center; gap:20px; flex-wrap:wrap; }
.appointment-info { flex:1 1 60%; }
.appointment-info p { margin-bottom:6px; font-size:15px; color:#333; user-select:none; }
.appointment-info b { font-weight:600; }
.appointment-actions { flex:1 1 30%; display:flex; gap:10px; justify-content:flex-end; flex-wrap:wrap; }
button { padding:10px 16px; border-radius:10px; border:none; cursor:pointer; font-weight:600; font-size:14px; transition: background-color 0.2s ease; user-select:none; }
button.edit-btn { background:#007aff; color:white; }
button.edit-btn:hover { background:#005ecb; }
.form-control { padding:10px 14px; border-radius:10px; border:1px solid rgba(0,0,0,0.15); background: rgba(245,246,247,0.9); font-size:14px; font-weight:500; color:#1c1c1e; outline:none; transition:0.2s; }
.form-control:focus { border-color:#007aff; background:#fff; box-shadow:0 0 0 3px rgba(0,122,255,0.2); }
select.form-control { appearance:none; background-image: linear-gradient(45deg, transparent 50%, #555 50%), linear-gradient(135deg, #555 50%, transparent 50%); background-position: calc(100% - 18px) 50%, calc(100% - 12px) 50%; background-size:6px 6px; background-repeat:no-repeat; padding-right:32px; }
</style>
</head>

<body>
<div class="wrapper">
  <nav class="sidebar">
    <h2 class="logo">Counselor</h2>
    <a class="active" href="CounselorDashboardServlet">Appointments</a>
    <a href="CounselorProfileServlet">Profile</a>
    <a href="LogoutServlet">Logout</a>
  </nav>

  <main class="main-content">
    <header class="header">
      <h1>Your Appointments</h1>
      <div class="avatar"><%= counselor.getName().substring(0,1).toUpperCase() %></div>
    </header>

    <div class="card grid" style="grid-template-columns: 1fr; max-width: 280px;">
      <div>
        <div class="card-title">Total Appointments</div>
        <div id="total-appointments" style="font-size:28px; font-weight:700;">
          <%= (appointments != null) ? appointments.size() : 0 %>
        </div>
      </div>
    </div>

    <div class="appointment-list">
      <%
        if (appointments != null && !appointments.isEmpty()) {
            for (Appointment appt : appointments) {
                String dateStr = (appt.getAppointmentDate() != null) ? sdfDate.format(appt.getAppointmentDate()) : "";
                String timeStr = (appt.getAppointmentTime() != null) ? sdfTime.format(appt.getAppointmentTime()) : "";
                boolean isExpired = "Expired".equalsIgnoreCase(appt.getStatus());
      %>
        <div class="appointment-item">
          <div class="appointment-info">
            <p><b>Type:</b> <%= appt.getCounselingType() %></p>
            <p><b>Date:</b> <%= dateStr %></p>
            <p><b>Time:</b> <%= timeStr %></p>
            <p><b>Student ID:</b> <%= appt.getStudentId() %></p>
            <p><b>Status:</b> <%= appt.getStatus() %></p>
          </div>
          <div class="appointment-actions">
            <form method="post" action="CounselorDashboardServlet" style="display:flex; gap:8px; flex-wrap:wrap;">
              <input type="hidden" name="appointmentId" value="<%= appt.getAppointmentId() %>" />

              <select name="status" class="form-control" required <%= isExpired ? "disabled" : "" %>>
                <option value="Pending" <%= "Pending".equalsIgnoreCase(appt.getStatus())?"selected":"" %>>Pending</option>
                <option value="Completed" <%= "Completed".equalsIgnoreCase(appt.getStatus())?"selected":"" %>>Completed</option>
                <option value="Cancelled" <%= "Cancelled".equalsIgnoreCase(appt.getStatus())?"selected":"" %>>Cancelled</option>
              </select>

              <input type="date" name="appointmentDate" class="form-control" value="<%= dateStr %>" required <%= isExpired ? "disabled" : "" %> />

              <select name="appointmentTime" class="form-control" required <%= isExpired ? "disabled" : "" %>>
                <option value="08:00" <%= "08:00".equals(timeStr)?"selected":"" %>>08:00</option>
                <option value="10:00" <%= "10:00".equals(timeStr)?"selected":"" %>>10:00</option>
                <option value="14:00" <%= "14:00".equals(timeStr)?"selected":"" %>>14:00</option>
                <option value="16:00" <%= "16:00".equals(timeStr)?"selected":"" %>>16:00</option>
              </select>

              <button type="submit" class="edit-btn" <%= isExpired ? "disabled" : "" %>>Save</button>
            </form>
          </div>
        </div>
      <%
            }
        } else {
      %>
        <p>No appointments found.</p>
      <%
        }
      %>
    </div>
  </main>
</div>

<% if (request.getAttribute("success") != null) { %>
<script>alert("<%= request.getAttribute("success") %>");</script>
<% } %>
<% if (request.getAttribute("error") != null) { %>
<script>alert("<%= request.getAttribute("error") %>");</script>
<% } %>

</body>
</html>
