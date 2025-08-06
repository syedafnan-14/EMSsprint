package com.electricity.servlet;

import com.electricity.dao.CustomerDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userID = req.getParameter("userID");
        String password = req.getParameter("password");

        CustomerDAO dao = new CustomerDAO();

        if (dao.validateLogin(userID, password)) {
            HttpSession session = req.getSession();
            session.setAttribute("userID", userID);
            resp.sendRedirect("home.jsp");
        } else {
            req.setAttribute("error", "Invalid User ID or Password.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}
