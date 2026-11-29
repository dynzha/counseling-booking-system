/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import dao.AdminDashboardDao;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("adminId") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        AdminDashboardDao dao = new AdminDashboardDao();

        request.setAttribute("appointments", dao.getAllAppointments());
        request.setAttribute("counselors", dao.getAllCounselors());
        request.setAttribute("students", dao.getAllStudents());
        
        request.setAttribute("appointmentTypeData",
        dao.getAppointmentCountByType());

        request.getRequestDispatcher("adminDashboard.jsp")
               .forward(request, response);
    }
}
