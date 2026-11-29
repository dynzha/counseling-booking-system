/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Student;
import dao.StudentRegisterDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String studentNo = request.getParameter("studentNo");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirmPassword");

        if (!password.equals(confirm)) {
            request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("studentRegister.jsp")
                   .forward(request, response);
            return;
        }

        Student s = new Student();
        s.setFullname(fullname);
        s.setEmail(email);
        s.setStudentNo(studentNo);
        s.setPhone(phone);
        s.setPassword(password);

        StudentRegisterDao dao = new StudentRegisterDao();

        if (dao.registerStudent(s)) {
            request.setAttribute("success", "Registration successful! Please login.");
            request.getRequestDispatcher("studentLogin.jsp")
                   .forward(request, response);
        } else {
            request.setAttribute("error",
                "Registration failed. Email or Student ID may already exist.");
            request.getRequestDispatcher("studentRegister.jsp")
                   .forward(request, response);
        }
    }
}
