package com.electricity.servlet;

import com.electricity.dao.SMEDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SMESignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("smeSignup.jsp").forward(request, response);
            return;
        }

        SMEDao dao = new SMEDao();
        if (dao.registerSME(name, email, mobile, userId, password)) {
            response.sendRedirect("smeLogin.jsp");
        } else {
            request.setAttribute("error", "Signup failed. UserID or Email may already exist.");
            request.getRequestDispatcher("smeSignup.jsp").forward(request, response);
        }
    }
}
