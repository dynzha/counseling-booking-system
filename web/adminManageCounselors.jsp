<%-- 
    Document   : adminManageCounselors
    Created on : Jan 19, 2026, 9:51:34 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, bean.Counselor" %>

<%
    List<Counselor> counselors = (List<Counselor>) request.getAttribute("counselors");
    String success = (String) request.getAttribute("success");
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Manage Counselors</title>

<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:-apple-system,BlinkMacSystemFont,"SF Pro Text","Segoe UI",Helvetica,Arial,sans-serif; }

body { background: linear-gradient(180deg,#f5f6f7,#e9ebee); color:#1c1c1e; }
.wrapper { display:flex; min-height:100vh; }

.sidebar {
  width:230px;
  padding:20px;
  background: rgba(255,255,255,0.75);
  backdrop-filter: blur(20px);
  border-right:1px solid rgba(0,0,0,0.08);
}

.logo {
  font-size:22px;
  font-weight:600;
  margin-bottom:25px;
}

.sidebar a {
  display:block;
  padding:10px 14px;
  margin-bottom:6px;
  border-radius:10px;
  text-decoration:none;
  color:#1c1c1e;
}

.sidebar a:hover {
  background: rgba(0,0,0,0.06);
}

.sidebar a.active {
  background: rgba(0,122,255,0.15);
  color:#007aff;
  font-weight:500;
}

.main-content { flex:1; padding:30px; }

.header {
  display:flex; justify-content:space-between; align-items:center;
  margin-bottom:25px;
}
.avatar {
  width:36px; height:36px; border-radius:50%;
  background:linear-gradient(135deg,#0a84ff,#5ac8fa);
  color:white; display:flex; align-items:center; justify-content:center;
  font-weight:600;
}

.card {
  background:rgba(255,255,255,0.9);
  border-radius:16px;
  padding:18px;
  margin-bottom:20px;
  box-shadow:0 10px 25px rgba(0,0,0,0.08);
}
.card p { margin-bottom:8px; }

.actions {
  display:flex;
  flex-wrap:wrap;
  gap:12px;
  margin-top:12px;
}
.button-group {
  display:flex;
  gap:8px;
}

button.btn {
  padding:10px 14px;
  border-radius:10px;
  border:none;
  cursor:pointer;
  font-weight:500;
  font-size:14px;
  min-width:90px;
  transition:0.2s;
}
button.btn.primary { background:#007aff; color:white; }
button.btn.secondary { background:#e5e7eb; color:#1c1c1e; }
button.btn.danger { background:#ff3b30; color:white; }
button.btn:hover { opacity:0.85; }

.form-inline {
  display:flex;
  gap:10px;
  margin-top:12px;
  flex-wrap:wrap;
}
input, select {
  padding:10px 12px;
  border-radius:10px;
  border:1px solid rgba(0,0,0,0.15);
  font-size:14px;
}

details.card summary {
  font-weight:600;
  font-size:16px;
  cursor:pointer;
  padding:12px 18px;
  list-style:none;
  border-radius:16px;
  background:rgba(0,122,255,0.15);
  color:#007aff;
  margin-bottom:8px;
  display:inline-block;
}
details.card summary::-webkit-details-marker { display:none; }
details.card summary::before {
  content:"▶";
  margin-right:8px;
  transition:transform 0.3s ease;
}
details.card[open] summary::before { transform:rotate(90deg); }

.success { color:#16a34a; font-weight:600; margin-bottom:12px; }
.error { color:#d9534f; font-weight:600; margin-bottom:12px; }
</style>

</head>

<body>
<div class="wrapper">

<nav class="sidebar">
  <h2 class="logo">Admin</h2>
  <a href="AdminDashboardServlet">Dashboard</a>
  <a href="AdminAppointmentServlet">Appointments</a>
  <a href="AdminCounselorServlet" class="active">Counselors</a>
  <a href="AdminStudentServlet">Students</a>
  <a href="LogoutServlet">Logout</a>
</nav>

<main class="main-content">

<header class="header">
  <h1>Counselors</h1>
  <div class="avatar">A</div>
</header>

<% if (success != null) { %>
  <div class="success"><%= success %></div>
<% } %>
<% if (error != null) { %>
  <div class="error"><%= error %></div>
<% } %>

<form method="get" action="AdminCounselorServlet" class="form-inline">

  <input type="number" name="searchCounselorId"
         placeholder="Search by Counselor ID"
         value="<%= request.getParameter("searchCounselorId") != null ? request.getParameter("searchCounselorId") : "" %>">

  <select name="filterSpecialization">
    <option value="">All Counseling Types</option>
    <option value="Academic" <%= "Academic".equals(request.getParameter("filterSpecialization")) ? "selected" : "" %>>Academic</option>
    <option value="Career" <%= "Career".equals(request.getParameter("filterSpecialization")) ? "selected" : "" %>>Career</option>
    <option value="Personal" <%= "Personal".equals(request.getParameter("filterSpecialization")) ? "selected" : "" %>>Personal</option>
    <option value="Mental Health" <%= "Mental Health".equals(request.getParameter("filterSpecialization")) ? "selected" : "" %>>Mental Health</option>
  </select>

  <button class="btn primary" type="submit">Filter</button>

  <a href="AdminCounselorServlet">
    <button class="btn danger" type="button">Reset</button>
  </a>

</form>
<br>

<details class="card">
<summary>Add New Counselor</summary>

<form method="post" action="AdminCounselorServlet" class="form-inline">
  <input type="hidden" name="action" value="add">

  <input type="text" name="name" placeholder="Full Name" required />
  <input type="email" name="email" placeholder="Email" required />
  <input type="password" name="password" placeholder="Password" required />

  <select name="specialization" required>
    <option value="">Select Specialization</option>
    <option value="Academic">Academic</option>
    <option value="Career">Career</option>
    <option value="Personal">Personal</option>
    <option value="Mental Health">Mental Health</option>
  </select>

  <input type="number" name="experience" placeholder="Years of Experience" min="0" required />

  <button type="submit" class="btn primary">Add Counselor</button>
</form>
</details>

<% if (counselors != null && !counselors.isEmpty()) {
   for (Counselor c : counselors) { %>

<div class="card">
  <p><b>ID:</b> <%= c.getCounselorId() %></p>
  <p><b>Name:</b> <%= c.getName() %></p>
  <p><b>Email:</b> <%= c.getEmail() %></p>
  <p><b>Specialization:</b> <%= c.getSpecialization() %></p>
  <p><b>Experience:</b> <%= c.getExperience() %> years</p>

  <div class="actions">
  <div class="button-group">
    <form method="get" action="AdminCounselorServlet">
      <input type="hidden" name="action" value="edit">
      <input type="hidden" name="counselorId" value="<%= c.getCounselorId() %>">
      <button class="btn primary">Edit</button>
    </form>

    <form method="post" action="AdminCounselorServlet"
          onsubmit="return confirm('Delete this counselor?');">
      <input type="hidden" name="action" value="delete">
      <input type="hidden" name="counselorId" value="<%= c.getCounselorId() %>">
      <button class="btn danger">Delete</button>
    </form>
  </div>
</div>


</div>

<% }} else { %>
<div class="card"><p>No counselors available.</p></div>
<% } %>

</main>
</div>
</body>
</html>
