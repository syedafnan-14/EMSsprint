package com.electricity.servlet;

import com.electricity.dao.SMEDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SMELoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");

        SMEDao dao = new SMEDao();
        String smeName = dao.loginSME(userId, password);

        if (smeName != null) {
            HttpSession session = request.getSession();
            session.setAttribute("smeName", smeName);
            response.sendRedirect("smeDashboard.jsp");
        } else {
            request.setAttribute("error", "Invalid credentials!");
            request.getRequestDispatcher("smeLogin.jsp").forward(request, response);
        }
    }
}
