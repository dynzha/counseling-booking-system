/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import bean.Counselor;
import dao.AdminCounselorDao;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.List;

@WebServlet("/AdminCounselorServlet")
public class AdminCounselorServlet extends HttpServlet {

    private AdminCounselorDao dao = new AdminCounselorDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("counselorId"));
            Counselor c = dao.getCounselorById(id);
            request.setAttribute("counselor", c);
            request.getRequestDispatcher("adminEditCounselor.jsp").forward(request, response);
            return;
        }

        List<Counselor> counselors = dao.getAllCounselors();

String searchIdStr = request.getParameter("searchCounselorId");
String filterSpec = request.getParameter("filterSpecialization");

if (searchIdStr == null && filterSpec == null) {
    searchIdStr = "";
    filterSpec = "";
}

List<Counselor> filtered = new ArrayList<>();

for (Counselor c : counselors) {
    boolean match = true;

    if (searchIdStr != null && !searchIdStr.isEmpty()) {
        try {
            int searchId = Integer.parseInt(searchIdStr);
            if (c.getCounselorId() != searchId) match = false;
        } catch (NumberFormatException e) {
            match = false;
        }
    }

    if (filterSpec != null && !filterSpec.isEmpty()
            && !filterSpec.equals(c.getSpecialization())) {
        match = false;
    }

    if (match) filtered.add(c);
}

request.setAttribute("counselors", filtered);


        HttpSession session = request.getSession();
        request.setAttribute("success", session.getAttribute("success"));
        request.setAttribute("error", session.getAttribute("error"));
        session.removeAttribute("success");
        session.removeAttribute("error");

        request.getRequestDispatcher("adminManageCounselors.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {
                Counselor c = new Counselor();
                c.setName(request.getParameter("name"));
                c.setEmail(request.getParameter("email"));
                c.setPassword(request.getParameter("password"));
                c.setSpecialization(request.getParameter("specialization"));
                c.setExperience(Integer.parseInt(request.getParameter("experience")));

                boolean inserted = dao.insert(c);
                request.getSession().setAttribute(
                        inserted ? "success" : "error",
                        inserted ? "Counselor added successfully" : "Failed to add counselor"
                );
            }

            if ("update".equals(action)) {
                Counselor c = new Counselor();
                c.setCounselorId(Integer.parseInt(request.getParameter("counselorId")));
                c.setName(request.getParameter("name"));
                c.setEmail(request.getParameter("email"));
                c.setSpecialization(request.getParameter("specialization"));
                c.setExperience(Integer.parseInt(request.getParameter("experience")));

                boolean updated = dao.update(c);

                request.getSession().setAttribute(
                        updated ? "success" : "error",
                        updated ? "Counselor updated successfully" : "Update failed"
                );
            }

            if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("counselorId"));
                dao.delete(id);
                request.getSession().setAttribute("success", "Counselor deleted successfully");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Error: " + e.getMessage());
        }

        response.sendRedirect("AdminCounselorServlet");
    }
}
