<%-- 
    Document   : counselor
    Created on : Jan 19, 2026, 9:22:11 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="bean.Counselor" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Counselors</title>
<style>
* { box-sizing:border-box; margin:0; padding:0; }

body {
    min-height: 100vh;
    background: #f4f6f5;
    font-family: Arial,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 0;
}

.booking-wrapper {
    width: 90%;
    max-width: 900px;
    padding: 40px;
    background: rgba(255,255,255,0.95);
    border-radius: 28px;
    box-shadow: 0 30px 60px rgba(0,0,0,0.15);
}

h2 { text-align: center; margin-bottom: 18px; color: #101828; font-size: 32px; }
p { color: #475467; font-size: 16px; text-align: center; margin-bottom: 24px; }

.counselor-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
}

.counselor-card {
    background: #f2f4f7;
    padding: 22px;
    border-radius: 18px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    box-shadow: 0 10px 20px rgba(0,0,0,0.08);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.counselor-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 15px 25px rgba(0,0,0,0.12);
}

.counselor-card p {
    margin-bottom: 10px;
    font-size: 16px;
    color: #344054;
}

button.primary {
    width: 100%;
    padding: 16px;
    border-radius: 14px;
    border: none;
    font-weight: 600;
    font-size: 16px;
    margin-top: 12px;
    cursor: pointer;
    background: linear-gradient(90deg,#9ed2ff,#5aaeff);
    color: #fff;
    transition: transform 0.15s ease;
}

button.primary:hover { transform: scale(1.05); }

.btn.secondary {
    display: block;
    width: 100%;
    text-align: center;
    padding: 16px;
    margin-top: 24px;
    border-radius: 14px;
    background: #e4e7ec;
    color: #344054;
    text-decoration: none;
    font-weight: 600;
}
</style>
</head>
<body>

<div class="booking-wrapper">

<h2>Meet Our Counselors</h2>

<%
    List<Counselor> counselors = (List<Counselor>) request.getAttribute("counselors");
%>

<% if (counselors == null || counselors.isEmpty()) { %>
    <p>No counselors found.</p>
<% } else { %>

<div class="counselor-grid">
    <% for (Counselor c : counselors) { %>
    <div class="counselor-card">
        <p><strong>Name:</strong> <%= c.getName() %></p>
        <p><strong>Specialization:</strong> <%= c.getSpecialization() %></p>
        <p><strong>Experience:</strong> <%= c.getExperience() %>+ Years</p>

        <form method="get" action="studentBookAppointment.jsp">
            <input type="hidden" name="counselorId" value="<%= c.getCounselorId() %>">
            <button type="submit" class="primary">Select Counselor</button>
        </form>
    </div>
    <% } %>
</div>

<% } %>

<a href="studentDashboard.jsp" class="btn secondary">Back</a>

</div>

</body>
</html>
