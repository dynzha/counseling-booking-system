/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Appointment;
import bean.Counselor;
import dao.BookAppointmentDao;
import dao.StudentCounselorDao;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object sid = session.getAttribute("studentId");
        if (sid == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }
        int studentId = (int) sid;

        String cType = request.getParameter("ctype");
        String dateStr = request.getParameter("date");
        String timeStr = request.getParameter("time");

        if (cType == null || cType.isEmpty() || dateStr == null || timeStr == null || timeStr.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
            return;
        }

        try {
            LocalDate selectedDate = LocalDate.parse(dateStr);
            LocalTime selectedTime = LocalTime.parse(timeStr);
            LocalDate today = LocalDate.now();
            LocalTime now = LocalTime.now();

            if (selectedDate.isBefore(today)) {
                request.setAttribute("error", "You cannot book an appointment in the past.");
                request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
                return;
            }

            if (selectedDate.equals(today) && selectedTime.isBefore(now)) {
                request.setAttribute("error", "You cannot book an appointment at a past time.");
                request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
                return;
            }

            Date appointmentDate = Date.valueOf(selectedDate);
            Time appointmentTime = Time.valueOf(selectedTime);

            BookAppointmentDao dao = new BookAppointmentDao();
            String appointmentId = dao.generateId();

            if (appointmentId == null) {
                request.setAttribute("error", "Unable to generate appointment ID. Try again.");
                request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
                return;
            }

            StudentCounselorDao cDao = new StudentCounselorDao();
            List<Counselor> available =
                    cDao.getAvailableCounselors(cType, appointmentDate, appointmentTime);

            if (available.isEmpty()) {
                request.setAttribute("error", "No counselors available at this time. Please choose another slot.");
                request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
                return;
            }

            Appointment appointment = new Appointment();
            appointment.setAppointmentId(appointmentId);
            appointment.setStudentId(studentId);
            appointment.setCounselingType(cType);
            appointment.setAppointmentDate(appointmentDate);
            appointment.setAppointmentTime(appointmentTime);
            appointment.setCounselorId(available.get(0).getCounselorId());
            appointment.setStatus("Upcoming");

            boolean success = dao.insert(appointment);

            if (success) {
                request.setAttribute("appointmentId", appointmentId);
            } else {
                request.setAttribute("error", "Booking failed. Please try again.");
            }

            request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Invalid date or time.");
            request.getRequestDispatcher("studentBookAppointment.jsp").forward(request, response);
        }
    }
}
