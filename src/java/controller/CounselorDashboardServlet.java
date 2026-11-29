/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Counselor;
import bean.Appointment;
import dao.CounselorDashboardDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

@WebServlet("/CounselorDashboardServlet")
public class CounselorDashboardServlet extends HttpServlet {

    private CounselorDashboardDao dao = new CounselorDashboardDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Counselor counselor = (Counselor) session.getAttribute("counselor");

        if (counselor == null) {
            response.sendRedirect("counselorLogin.jsp");
            return;
        }

        dao.expirePastAppointments(counselor.getCounselorId());

        List<Appointment> appointments =
                dao.getAppointmentsByCounselor(counselor.getCounselorId());
        request.setAttribute("appointments", appointments);

        request.setAttribute("success", session.getAttribute("success"));
        request.setAttribute("error", session.getAttribute("error"));
        session.removeAttribute("success");
        session.removeAttribute("error");

        request.getRequestDispatcher("counselorDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Counselor counselor = (Counselor) session.getAttribute("counselor");
        if (counselor == null) {
            response.sendRedirect("counselorLogin.jsp");
            return;
        }

        try {
            String id = request.getParameter("appointmentId");
            String status = request.getParameter("status");
            Date date = Date.valueOf(request.getParameter("appointmentDate"));
            Time time = Time.valueOf(request.getParameter("appointmentTime") + ":00");

            // ❌ Prevent editing expired appointments
            String currentStatus = dao.getStatus(id);
            if ("Expired".equalsIgnoreCase(currentStatus)) {
                session.setAttribute("error", "Cannot edit an expired appointment.");
                response.sendRedirect("CounselorDashboardServlet");
                return;
            }

            boolean statusUpdated = dao.updateStatus(id, status);
            boolean dateTimeUpdated = dao.updateDateTime(id, date, time);

            if (statusUpdated && dateTimeUpdated) {
                session.setAttribute("success", "Appointment updated successfully.");
            } else {
                session.setAttribute("error", "Failed to update appointment.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "An error occurred: " + e.getMessage());
        }

        response.sendRedirect("CounselorDashboardServlet");
    }
}
