/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Counselor;
import dao.StudentCounselorDao;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/StudentCounselorServlet")
public class StudentCounselorServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if (session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        String specialization = request.getParameter("specialization");

        StudentCounselorDao dao = new StudentCounselorDao();
        List<Counselor> counselors;

        if (specialization != null && !specialization.trim().isEmpty()) {
            counselors = dao.getBySpecialization(specialization);
        } else {
            counselors = dao.getAll();
        }

        request.setAttribute("counselors", counselors);
        request.getRequestDispatcher("studentCounselors.jsp").forward(request, response);
    }
}
