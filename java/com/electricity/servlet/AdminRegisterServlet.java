package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class AdminRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("adminRegister.jsp").forward(req, resp);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // Check if username/email exists
            PreparedStatement check = con.prepareStatement("SELECT 1 FROM Admin WHERE Email=? OR Username=?");
            check.setString(1, email);
            check.setString(2, username);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                req.setAttribute("error", "Email or Username already exists.");
                req.getRequestDispatcher("adminRegister.jsp").forward(req, resp);
                return;
            }

            PreparedStatement ps = con.prepareStatement("INSERT INTO Admin (Name, Email, Username, Password) VALUES (?, ?, ?, ?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, username);
            ps.setString(4, password);
            ps.executeUpdate();

            resp.sendRedirect("adminLogin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Registration failed.");
            req.getRequestDispatcher("adminRegister.jsp").forward(req, resp);
        }
    }
}
