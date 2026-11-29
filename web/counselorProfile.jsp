<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="bean.Counselor" %>

<%
Counselor counselor = (Counselor) request.getAttribute("counselor");
if (counselor == null) {
    response.sendRedirect("CounselorDashboardServlet");
    return;
}
String success = (String) request.getAttribute("success");
String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>My Profile</title>

<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", Helvetica, Arial, sans-serif; }
body { background: linear-gradient(180deg, #f5f6f7, #e9ebee); color: #1c1c1e; }
.wrapper { display: flex; min-height: 100vh; }

.sidebar { width: 230px; padding: 20px; background: rgba(255,255,255,0.75); backdrop-filter: blur(20px); border-right: 1px solid rgba(0,0,0,0.08); }
.logo { font-size: 22px; font-weight: 600; margin-bottom: 25px; }
.sidebar a { display: block; padding: 10px 14px; margin-bottom: 6px; border-radius: 10px; text-decoration: none; color: #1c1c1e; }
.sidebar a.active { background: rgba(0,122,255,0.15); color: #007aff; font-weight: 500; }

.main-content { flex: 1; padding: 30px; }
.header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
.avatar { width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg,#0a84ff,#5ac8fa); color: white; display: flex; align-items: center; justify-content: center; font-weight: 600; }

.card { background: #fff; padding: 28px; border-radius: 16px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); width: 100%; max-width: 700px; margin: auto; }
.form-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 15px; }
label { font-size: 13px; opacity: 0.7; display: block; margin-bottom: 6px; }
input, select { width: 100%; padding: 10px 12px; border-radius: 10px; border: 1px solid rgba(0,0,0,0.15); }

.btn { padding: 10px 18px; border-radius: 10px; border: none; cursor: pointer; font-weight: 600; font-size: 14px; }
.primary { background: #007aff; color: #fff; }
.primary:hover { background: #0066d6; }
.secondary { background: #e5e5ea; color: #1c1c1e; text-decoration: none; }
.message { margin-top: 15px; font-weight: 600; text-align: center; }
.success { color: green; }
.error { color: red; }
</style>
</head>

<body>
<div class="wrapper">

  <nav class="sidebar">
    <h2 class="logo">Counselor</h2>
    <a href="CounselorDashboardServlet">Appointments</a>
    <a href="CounselorProfileServlet" class="active">Profile</a>
    <a href="LogoutServlet">Logout</a>
  </nav>

  <main class="main-content">

    <header class="header">
      <h1>My Profile</h1>
      <div class="avatar">C</div>
    </header>

    <div class="card">
      <form method="post" action="CounselorProfileServlet">

        <input type="hidden" name="id" value="<%= counselor.getCounselorId() %>">

        <div class="form-grid">

          <div>
            <label>Name</label>
            <input type="text" name="name" value="<%= counselor.getName() %>" required>
          </div>

          <div>
            <label>Email</label>
            <input type="email" name="email" value="<%= counselor.getEmail() %>" required>
          </div>

          <div>
            <label>Password</label>
            <input type="password" name="password" value="<%= counselor.getPassword() %>" required>
          </div>

          <div>
            <label>Specialization</label>
            <select name="specialization" required>
              <option <%= counselor.getSpecialization().equals("Academic")?"selected":"" %>>Academic</option>
              <option <%= counselor.getSpecialization().equals("Career")?"selected":"" %>>Career</option>
              <option <%= counselor.getSpecialization().equals("Personal")?"selected":"" %>>Personal</option>
              <option <%= counselor.getSpecialization().equals("Mental Health")?"selected":"" %>>Mental Health</option>
            </select>
          </div>

          <div>
            <label>Experience (Years)</label>
            <input type="number" name="experience" min="0" value="<%= counselor.getExperience() %>" required>
          </div>

        </div>

        <br>

        <button class="btn primary">Save Changes</button>
        <a href="CounselorDashboardServlet" class="btn secondary">Cancel</a>

        <% if (success != null) { %>
<script>
    alert("<%= success %>");
</script>
<% } %>

<% if (error != null) { %>
<script>
    alert("<%= error %>");
</script>
<% } %>


      </form>
    </div>

  </main>
</div>
</body>
</html>
