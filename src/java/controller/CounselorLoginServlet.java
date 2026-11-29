/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Counselor;
import dao.CounselorLoginDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CounselorLoginServlet")
public class CounselorLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        CounselorLoginDao dao = new CounselorLoginDao();
        Counselor counselor = dao.loginCounselor(email, password);

        if (counselor != null) {
            HttpSession session = request.getSession();
            session.setAttribute("counselor", counselor);
            response.sendRedirect("CounselorDashboardServlet");
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("counselorLogin.jsp").forward(request, response);
        }
    }
}
