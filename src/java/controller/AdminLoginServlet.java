/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Admin;
import dao.AdminLoginDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        AdminLoginDao dao = new AdminLoginDao();
        Admin admin = dao.loginAdmin(email, password);

        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("adminId", admin.getAdminId());

            response.sendRedirect("AdminDashboardServlet");
        } else {
            request.setAttribute("error", "Invalid login");
            request.getRequestDispatcher("adminLogin.jsp")
                   .forward(request, response);
        }
    }
}
