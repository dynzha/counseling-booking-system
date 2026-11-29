/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Student;
import dao.StudentLoginDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        StudentLoginDao dao = new StudentLoginDao();
        Student student = dao.loginStudent(email, password);

        if (student != null) {

            HttpSession session = request.getSession();

            session.setAttribute("student", student);
            session.setAttribute("studentId", student.getStudentId());
            response.sendRedirect("studentDashboard.jsp");

        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("studentLogin.jsp")
                   .forward(request, response);
        }
    }
}
