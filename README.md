# Counseling Booking System

A web application that lets university students book counseling sessions online. It has separate portals for **students**, **counselors** and **admins**, and was built with **Java Servlets, JSP and JDBC** in an MVC / DAO structure.

Built as a **group project** for the Bachelor of Computer Science (Hons.) programme at Universiti Teknologi MARA (UiTM).

---

## Features

**Student portal**
- Register, log in and update their profile
- Browse counselors by specialization (Academic, Career, Mental Health, Personal), sorted by experience
- Book an appointment by type, date and time slot. Only counselors who are free in that slot are shown
- View and cancel their own appointments

**Counselor portal**
- Log in and see their upcoming and past appointments
- Reschedule sessions, mark them as completed or cancelled, and update their profile
- Past appointments that were never completed or cancelled are automatically marked **Expired**

**Admin portal**
- Dashboard with totals and appointment statistics by counseling type (SQL `GROUP BY`), shown as a chart
- Manage students, counselors and appointments (add, edit, delete, filter by status or type)

All portals use session-based login, and every query uses `PreparedStatement` parameters.

---

## Tech stack

| Layer | Technology |
|---|---|
| Frontend | JSP, HTML, CSS, JavaScript |
| Backend | Java Servlets (Java EE 7, `@WebServlet` annotations) |
| Data access | JDBC with DAO classes |
| Database | Apache Derby (Java DB) |
| Server / IDE | GlassFish, NetBeans |

## Project structure

```
src/java/
  bean/        Student, Counselor, Admin, Appointment (model classes)
  controller/  15 servlets (login, booking, cancel, profile, admin CRUD, dashboards, logout)
  dao/         14 DAO classes holding the SQL
  util/        DBConnection
web/           19 JSP pages, landing page and images
sql/           01_schema.sql, 02_sample_data.sql
```

---

## How to run

1. Open the project in **NetBeans** (with GlassFish and Java DB installed).
2. In the **Services** tab, start Java DB and create a database called `counseling_db` with user `app` and password `app`.
3. Run `sql/01_schema.sql` and then `sql/02_sample_data.sql` against it.
4. Run the project. It opens at `http://localhost:8080/CounselingBooking1/`.

To use a different database, set the `DB_URL`, `DB_USER` and `DB_PASSWORD` environment variables (see `src/java/util/DBConnection.java`).

**Demo accounts** (from the sample data)

| Role | Email | Password |
|---|---|---|
| Admin | admin@counsel.test | admin123 |
| Counselor | aina@counsel.test | counsel123 |
| Student | alya@student.test | student123 |

---

## What I would improve next

- Hash passwords (e.g. BCrypt) instead of storing them as plain text
- Prevent double booking at the database level with a unique constraint on counselor, date and time
- Send email reminders before an appointment

## Team

Group project.

**My part (Masdiana Mahasim):** the system itself, which covers the database, the servlets and DAO classes, and all the JSP pages for the three portals. My teammates handled the documentation and report.
