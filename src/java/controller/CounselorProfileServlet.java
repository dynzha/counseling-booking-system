/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Counselor;
import dao.CounselorProfileDao;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CounselorProfileServlet")
public class CounselorProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Counselor counselor = (Counselor) session.getAttribute("counselor");

        if (counselor == null) {
            response.sendRedirect("counselorLogin.jsp");
            return;
        }

        CounselorProfileDao dao = new CounselorProfileDao();
        Counselor freshCounselor = dao.getById(counselor.getCounselorId());

        request.setAttribute("success", session.getAttribute("success"));
        request.setAttribute("error", session.getAttribute("error"));
        session.removeAttribute("success");
        session.removeAttribute("error");

        request.setAttribute("counselor", freshCounselor);
        request.getRequestDispatcher("counselorProfile.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Counselor sessionCounselor = (Counselor) session.getAttribute("counselor");

        if (sessionCounselor == null) {
            response.sendRedirect("counselorLogin.jsp");
            return;
        }

        try {
            Counselor counselor = new Counselor();
            counselor.setCounselorId(sessionCounselor.getCounselorId());
            counselor.setName(request.getParameter("name"));
            counselor.setEmail(request.getParameter("email"));
            counselor.setSpecialization(request.getParameter("specialization"));
            counselor.setExperience(
                    Integer.parseInt(request.getParameter("experience"))
            );

            CounselorProfileDao dao = new CounselorProfileDao();
            boolean updated = dao.update(counselor);

            if (updated) {
                session.setAttribute("success", "Profile updated successfully");
                session.setAttribute("counselor",
                        dao.getById(counselor.getCounselorId()));
            } else {
                session.setAttribute("error", "Profile update failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Error updating profile");
        }

        response.sendRedirect("CounselorProfileServlet");
    }
}
