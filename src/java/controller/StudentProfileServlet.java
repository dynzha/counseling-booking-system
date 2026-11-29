/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Student;
import dao.StudentProfileDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentProfileServlet")
public class StudentProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = Integer.parseInt(session.getAttribute("studentId").toString());

        StudentProfileDao dao = new StudentProfileDao();
        Student student = dao.getById(studentId);

        request.setAttribute("student", student);
        request.getRequestDispatcher("studentProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("studentId") == null) {
            response.sendRedirect("studentLogin.jsp");
            return;
        }

        int studentId = Integer.parseInt(session.getAttribute("studentId").toString());

        Student student = new Student();
        student.setStudentId(studentId);
        student.setFullname(request.getParameter("fullname"));
        student.setEmail(request.getParameter("email"));
        student.setPhone(request.getParameter("phone"));
        student.setPassword(request.getParameter("password"));

        StudentProfileDao dao = new StudentProfileDao();

        if (dao.update(student)) {
            request.setAttribute("success", "Profile updated successfully");
        } else {
            request.setAttribute("error", "Profile update failed");
        }

        request.setAttribute("student", dao.getById(studentId));
        request.getRequestDispatcher("studentProfile.jsp").forward(request, response);
    }
}
