<%-- 
    Document   : studentBookAppointment
    Created on : Jan 19, 2026, 9:27:44 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%@ page import="dao.StudentCounselorDao" %>
<%@ page import="bean.Counselor" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Book Appointment</title>

<style>
* { box-sizing: border-box; margin: 0; padding: 0; }

body {
    height: 100vh;
    background: #f4f6f5;
    font-family: Arial, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
}

.booking-wrapper {
    width: 560px;
    padding: 52px;
    background: rgba(255,255,255,0.95);
    border-radius: 28px;
    box-shadow: 0 30px 60px rgba(0,0,0,0.15);
}

h2 { text-align: center; margin-bottom: 22px; color: #101828; font-size: 30px; }
p { color: #475467; font-size: 17px; line-height: 1.6; text-align:center; }

.form-group { margin-bottom: 22px; }
label { font-weight: 600; font-size: 16px; color: #344054; display:block; margin-bottom:6px; }
input, select { width: 100%; padding: 16px; border-radius: 14px; border: 1px solid #d0d5dd; font-size: 16px; }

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

.success-id {
    font-size: 34px;
    font-weight: 700;
    color: #16a34a;
    margin: 20px 0 10px;
    text-align: center;
}

.error { color: #d9534f; font-weight: 600; text-align:center; margin-bottom: 18px; }
</style>
</head>
<body>

<div class="booking-wrapper">

<%
    String appointmentId = (String) request.getAttribute("appointmentId");
    String error = (String) request.getAttribute("error");

    String selectedCounselorId = request.getParameter("counselorId");
    String selectedCounselingType = null;

    if (selectedCounselorId != null && !selectedCounselorId.isEmpty()) {
        int cId = Integer.parseInt(selectedCounselorId);
        StudentCounselorDao cDao = new StudentCounselorDao();
        Counselor c = cDao.getById(cId);
        if (c != null) {
            selectedCounselingType = c.getSpecialization();
        }
    }
%>

<% if (appointmentId != null) { %>
    <h2>Appointment Confirmed!</h2>
    <p>Your Booking ID is</p>
    <div class="success-id"><%= appointmentId %></div>
    <a href="studentDashboard.jsp" class="btn primary">Return Home</a>
<% } else { %>

    <h2>Book a Counseling Session</h2>

    <% if (error != null) { %>
        <div class="error"><%= error %></div>
    <% } %>

    <form method="post" action="BookAppointmentServlet" onsubmit="return confirmBooking();">
        <div class="form-group">
            <label>Type of Counseling</label>
            <select name="ctype" id="ctype" required>
                <option value="" disabled <%= (selectedCounselingType==null) ? "selected" : "" %>>Select Type</option>
                <option value="Academic" <%= "Academic".equals(selectedCounselingType) ? "selected" : "" %>>Academic</option>
                <option value="Personal" <%= "Personal".equals(selectedCounselingType) ? "selected" : "" %>>Personal</option>
                <option value="Career" <%= "Career".equals(selectedCounselingType) ? "selected" : "" %>>Career</option>
                <option value="Mental Health" <%= "Mental Health".equals(selectedCounselingType) ? "selected" : "" %>>Mental Health</option>
            </select>
        </div>

        <div class="form-group">
            <label>Date</label>
            <input type="date" name="date" id="date" required />
        </div>

        <div class="form-group">
            <label>Time</label>
            <select name="time" id="time" required>
                <option value="" disabled selected>Select Time</option>
                <option value="08:00">08:00</option>
                <option value="10:00">10:00</option>
                <option value="14:00">14:00</option>
                <option value="16:00">16:00</option>
            </select>
        </div>

        <input type="hidden" name="counselorId" value="<%= selectedCounselorId != null ? selectedCounselorId : "" %>">

        <button type="submit" class="primary">Next</button>
        <a href="studentDashboard.jsp" class="btn secondary">Cancel</a>
    </form>

    <script>
        function confirmBooking() {
            const type = document.getElementById('ctype').value;
            const date = document.getElementById('date').value;
            const time = document.getElementById('time').value;

            if (!type || !date || !time) {
                alert("Please fill in all fields.");
                return false;
            }

            return confirm(
                "Please confirm your appointment details:\n\n" +
                "Type: " + type + "\n" +
                "Date: " + date + "\n" +
                "Time: " + time + "\n\n" +
                "Click OK to confirm or Cancel to go back."
            );
        }
    </script>

<% } %>

</div>
</body>
</html>
