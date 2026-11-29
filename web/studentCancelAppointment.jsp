<%-- 
    Document   : studentCancelAppointment
    Created on : Jan 19, 2026
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.Date" %>
<%@ page import="bean.Appointment" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Cancel Appointment</title>

<style>
* { box-sizing: border-box; margin: 0; padding: 0; }

body {
    min-height: 100vh;
    background: #f4f6f5;
    font-family: Arial, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;

    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 0;
}

.booking-wrapper {
    width: 640px;
    padding: 52px;
    background: rgba(255,255,255,0.95);
    border-radius: 28px;
    box-shadow: 0 30px 60px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    margin-bottom: 18px;
    color: #101828;
    font-size: 30px;
}

p {
    color: #475467;
    font-size: 16px;
    text-align: center;
    margin-bottom: 20px;
}

.appointment-item {
    background: #f2f4f7;
    padding: 18px;
    border-radius: 16px;
    margin-bottom: 14px;
}

.appointment-item.clickable {
    cursor: pointer;
    transition: 0.15s;
}

.appointment-item.clickable:hover {
    background: #e4e7ec;
    transform: scale(1.02);
}

.disabled { opacity: 0.6; }

.status { font-weight: 600; }

.cancelled { color: #d9534f; }
.past { color: #6b7280; }
.upcoming { color: #16a34a; }
.complete { color: #0ea5e9; font-weight: 600; }

button, a.btn {
    width: 100%;
    padding: 18px;
    border-radius: 18px;
    border: none;
    font-weight: 600;
    font-size: 16px;
    margin-top: 14px;
    cursor: pointer;
    text-align: center;
    text-decoration: none;
    display: block;
}

.cancel { background: #d9534f; color: white; }

.secondary {
    background: #e4e7ec;
    color: #344054;
}

.error {
    color: #d9534f;
    font-weight: 600;
    text-align: center;
    margin-bottom: 16px;
}
</style>
</head>

<body>

<div class="booking-wrapper">

<h2>Cancel Appointment</h2>
<p>Select an appointment to cancel</p>

<%
    List<Appointment> list = (List<Appointment>) request.getAttribute("appointments");
    String error = (String) request.getAttribute("error");
    java.sql.Date today = java.sql.Date.valueOf(java.time.LocalDate.now());
%>

<% if (error != null) { %>
    <div class="error"><%= error %></div>
<% } %>

<% if (list == null || list.isEmpty()) { %>

<p>No appointments found.</p>

<% } else { 
   for (Appointment a : list) {

        boolean isExpired   = "Expired".equalsIgnoreCase(a.getStatus());
        boolean isCancelled = "Cancelled".equalsIgnoreCase(a.getStatus());
        boolean isCompleted = "Completed".equalsIgnoreCase(a.getStatus());
        boolean isPast      = a.getAppointmentDate().before(today);

        boolean canCancel = !isExpired && !isCancelled && !isCompleted && !isPast;
%>

<div class="appointment-item <%= canCancel ? "clickable" : "disabled" %>">

<p><strong>ID:</strong> <%= a.getAppointmentId() %></p>
<p><strong>Type:</strong> <%= a.getCounselingType() %></p>
<p><strong>Date:</strong> <%= a.getAppointmentDate() %></p>
<p><strong>Time:</strong> <%= a.getAppointmentTime() %></p>

<p class="status
    <%= isCancelled ? "cancelled" :
        isCompleted ? "complete" :
        isExpired ? "past" :
        "upcoming" %>">
    Status: <%= a.getStatus() %>
</p>

<% if (canCancel) { %>
<form method="post" action="CancelAppointmentServlet">
    <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
    <button type="submit" class="cancel">Cancel Appointment</button>
</form>
<% } %>

</div>

<% } } %>

<a href="studentDashboard.jsp" class="btn secondary">Back</a>

</div>
</body>
</html>
