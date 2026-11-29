<%-- 
    Document   : adminManageStudent
    Created on : Jan 21, 2026, 9:49:12 PM
    Author     : VIVOBOOK GAMING
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, bean.Student" %>
<%
    List<Student> students = (List<Student>) request.getAttribute("students");
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Manage Students</title>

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

.actions { display:flex; flex-wrap:wrap; gap:12px; margin-top:12px; }
.button-group { display:flex; gap:8px; }

button.btn { padding:10px 14px; border-radius:10px; border:none; cursor:pointer; font-weight:500; font-size:14px; min-width:90px; transition:0.2s; }
button.btn.primary { background:#007aff; color:white; }
button.btn.danger { background:#ff3b30; color:white; }
button.btn:hover { opacity:0.85; }

.form-inline { display:flex; gap:10px; margin-top:12px; flex-wrap:wrap; width:100%; }
input { padding:10px 12px; border-radius:10px; border:1px solid rgba(0,0,0,0.15); font-size:14px; }

details.card summary { font-weight:600; font-size:16px; cursor:pointer; padding:12px 18px; list-style:none; user-select:none; border-radius:16px; background:rgba(0,122,255,0.15); color:#007aff; margin-bottom:8px; display:inline-block; width:fit-content; }
details.card summary::-webkit-details-marker { display:none; }
details.card summary::before { content:"▶"; margin-right:8px; transition: transform 0.3s ease; }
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
  <a href="AdminCounselorServlet">Counselors</a>
  <a href="AdminStudentServlet" class="active">Students</a>
  <a href="LogoutServlet">Logout</a>
</nav>

<main class="main-content">

<header class="header">
  <h1>Students</h1>
  <div class="avatar">A</div>
</header>

<% if(success!=null){ %><div class="success"><%=success%></div><% } %>
<% if(error!=null){ %><div class="error"><%=error%></div><% } %>

<form method="get" action="AdminStudentServlet" class="form-inline">

  <input type="text" name="search"
         placeholder="Search by Student ID or Student No"
         value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">

  <button class="btn primary" type="submit">Search</button>

  <a href="AdminStudentServlet">
    <button class="btn danger" type="button">Reset</button>
  </a>

</form>
<br>

<details class="card">
<summary>Add New Student</summary>
<form method="post" action="AdminStudentServlet" class="form-inline">
  <input type="hidden" name="action" value="add">
  <input name="fullname" placeholder="Full Name" required>
  <input type="email" name="email" placeholder="Email" required>
  <input name="studentNo" placeholder="Student No" required>
  <input name="phone" placeholder="Phone" required>
  <input name="password" placeholder="Password" required>
  <button class="btn primary">Add Student</button>
</form>
</details>

<% if(students!=null && !students.isEmpty()){
   for(Student s:students){ %>

<div class="card">
  <p><b>ID:</b> <%=s.getStudentId()%></p>
  <p><b>Name:</b> <%=s.getFullname()%></p>
  <p><b>Email:</b> <%=s.getEmail()%></p>
  <p><b>Student No:</b> <%=s.getStudentNo()%></p>
  <p><b>Phone:</b> <%=s.getPhone()%></p>

  <div class="actions">
    <div class="button-group">
      <form method="get" action="AdminStudentServlet">
        <input type="hidden" name="action" value="edit">
        <input type="hidden" name="studentId" value="<%=s.getStudentId()%>">
        <button class="btn primary">Edit</button>
      </form>

      <form method="post" action="AdminStudentServlet" onsubmit="return confirm('Delete student?');">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="studentId" value="<%=s.getStudentId()%>">
        <button class="btn danger">Delete</button>
      </form>
    </div>
  </div>
</div>

<% }} else { %>
<div class="card"><p>No students found.</p></div>
<% } %>

</main>
</div>
</body>
</html>
