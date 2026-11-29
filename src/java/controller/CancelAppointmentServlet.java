/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import dao.CancelAppointmentDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CancelAppointmentServlet")
public class CancelAppointmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = Integer.parseInt(session.getAttribute("studentId").toString());

        CancelAppointmentDao dao = new CancelAppointmentDao();
        request.setAttribute("appointments", dao.getByStudent(studentId));

        request.getRequestDispatcher("studentCancelAppointment.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        String appointmentId = request.getParameter("appointmentId");

        CancelAppointmentDao dao = new CancelAppointmentDao();
        boolean success = dao.cancel(appointmentId);

        if (!success) {
            request.setAttribute("error", "Unable to cancel this appointment");
        }

        int studentId = Integer.parseInt(session.getAttribute("studentId").toString());
        request.setAttribute("appointments", dao.getByStudent(studentId));

        request.getRequestDispatcher("studentCancelAppointment.jsp")
               .forward(request, response);
    }
}
