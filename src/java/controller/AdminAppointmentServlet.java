/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Appointment;
import dao.AdminAppointmentDao;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.List;

@WebServlet("/AdminAppointmentServlet")
public class AdminAppointmentServlet extends HttpServlet {

    private AdminAppointmentDao dao = new AdminAppointmentDao();

    @Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String action = request.getParameter("action");
    String appointmentId = request.getParameter("appointmentId");

    if ("edit".equalsIgnoreCase(action) && appointmentId != null) {

        Appointment appointment = dao.getAppointmentById(appointmentId);
        if (appointment != null) {
            request.setAttribute("appointment", appointment);
            request.getRequestDispatcher("adminEditAppointment.jsp").forward(request, response);
            return;
        } else {

            HttpSession session = request.getSession();
            session.setAttribute("error", "Appointment not found.");
            response.sendRedirect("AdminAppointmentServlet");
            return;
        }
    }

    List<Appointment> appointments = dao.getAllAppointments();

    String searchIdStr = request.getParameter("searchStudentId");
    String filterStatus = request.getParameter("filterStatus");
    String filterType = request.getParameter("filterType");

    List<Appointment> filtered = new java.util.ArrayList<>();
    for (Appointment a : appointments) {
        boolean match = true;
        if (searchIdStr != null && !searchIdStr.isEmpty()) {
            match = a.getStudentId() == Integer.parseInt(searchIdStr);
        }
        if (filterStatus != null && !filterStatus.isEmpty()
                && !filterStatus.equalsIgnoreCase(a.getStatus())) {
            match = false;
        }
        if (filterType != null && !filterType.isEmpty()
                && !filterType.equalsIgnoreCase(a.getCounselingType())) {
            match = false;
        }
        if (match) filtered.add(a);
    }

    request.setAttribute("appointments", filtered);

    HttpSession session = request.getSession();
    request.setAttribute("success", session.getAttribute("success"));
    request.setAttribute("error", session.getAttribute("error"));
    session.removeAttribute("success");
    session.removeAttribute("error");

    request.getRequestDispatcher("adminManageAppointment.jsp").forward(request, response);
}


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String id = request.getParameter("appointmentId");

        HttpSession session = request.getSession();

        try {
            if ("complete".equalsIgnoreCase(action)) {
                dao.updateStatus(id, "Completed");
                session.setAttribute("success", "Appointment completed successfully.");
            } else if ("cancel".equalsIgnoreCase(action)) {
                dao.updateStatus(id, "Cancelled");
                session.setAttribute("success", "Appointment cancelled successfully.");
            } else if ("delete".equalsIgnoreCase(action)) {
                dao.deleteAppointment(id);
                session.setAttribute("success", "Appointment deleted successfully.");
            } else if ("add".equalsIgnoreCase(action)) {
                String type = request.getParameter("ctype");
                String date = request.getParameter("date");
                String time = request.getParameter("time");
                int studentId = Integer.parseInt(request.getParameter("studentId"));
                dao.addAppointment(type, date, time, studentId);
                session.setAttribute("success", "Appointment added successfully.");
            } else {
                session.setAttribute("error", "Invalid action.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Operation failed: " + e.getMessage());
        }

        response.sendRedirect("AdminAppointmentServlet");
    }
}
