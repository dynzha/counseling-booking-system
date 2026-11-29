/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Student;
import dao.AdminStudentDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.List;

@WebServlet("/AdminStudentServlet")
public class AdminStudentServlet extends HttpServlet {

    private AdminStudentDao dao = new AdminStudentDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("studentId"));
            Student s = dao.getStudentById(id);
            req.setAttribute("student", s);
            req.getRequestDispatcher("adminEditStudent.jsp").forward(req, res);
            return;
        }

        List<Student> students = dao.getAllStudents();

        String search = req.getParameter("search");

        if (search == null || search.trim().isEmpty()) {
            req.setAttribute("students", students);
        } else {
            List<Student> filtered = new java.util.ArrayList<>();

            for (Student s : students) {
                boolean match = false;

                try {
                    int id = Integer.parseInt(search);
                    if (s.getStudentId() == id) {
                        match = true;
                    }
                } catch (NumberFormatException e) {
                }

                if (s.getStudentNo() != null &&
                    s.getStudentNo().equalsIgnoreCase(search)) {
                    match = true;
                }

                if (match) {
                    filtered.add(s);
                }
            }

            req.setAttribute("students", filtered);
        }


        HttpSession session = req.getSession();
        req.setAttribute("success", session.getAttribute("success"));
        req.setAttribute("error", session.getAttribute("error"));
        session.removeAttribute("success");
        session.removeAttribute("error");

        req.getRequestDispatcher("adminManageStudent.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        try {
            String action = req.getParameter("action");

            if ("add".equals(action)) {
                Student s = new Student();
                s.setFullname(req.getParameter("fullname"));
                s.setEmail(req.getParameter("email"));
                s.setStudentNo(req.getParameter("studentNo"));
                s.setPhone(req.getParameter("phone"));
                s.setPassword(req.getParameter("password"));

                boolean inserted = dao.insert(s);
                req.getSession().setAttribute(
                        inserted ? "success" : "error",
                        inserted ? "Student added" : "Failed to add student"
                );
            }

            if ("update".equals(action)) {
                Student s = new Student();
                s.setStudentId(Integer.parseInt(req.getParameter("studentId")));
                s.setFullname(req.getParameter("fullname"));
                s.setEmail(req.getParameter("email"));
                s.setPhone(req.getParameter("phone"));
                s.setPassword(req.getParameter("password"));
                s.setStudentNo(req.getParameter("studentNo"));


                boolean updated = dao.update(s);

                req.getSession().setAttribute(
                        updated ? "success" : "error",
                        updated ? "Student updated" : "Update failed"
                );
            }

            if ("delete".equals(action)) {
                boolean deleted = dao.delete(
                        Integer.parseInt(req.getParameter("studentId"))
                );
                req.getSession().setAttribute(
                        deleted ? "success" : "error",
                        deleted ? "Student deleted" : "Delete failed"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("error", "Error: " + e.getMessage());
        }

        res.sendRedirect("AdminStudentServlet");
    }
}
