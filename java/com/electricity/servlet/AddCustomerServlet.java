package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class AddCustomerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("adminUsername") == null) {
            resp.sendRedirect("adminLogin.jsp");
            return;
        }

        String customerID = req.getParameter("customerID");
        String title = req.getParameter("title");
        String customerName = req.getParameter("customerName");
        String email = req.getParameter("email");
        String mobileNumber = req.getParameter("mobileNumber");
        String userID = req.getParameter("userID");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("addCustomer.jsp").forward(req, resp);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // Check uniqueness
            PreparedStatement check = con.prepareStatement(
                "SELECT 1 FROM Customer WHERE Email=? OR CustomerID=? OR UserID=?"
            );
            check.setString(1, email);
            check.setString(2, customerID);
            check.setString(3, userID);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                req.setAttribute("error", "Email, Consumer Number, or User ID already exists.");
                req.getRequestDispatcher("addCustomer.jsp").forward(req, resp);
                return;
            }

            // Insert new customer
            PreparedStatement ps = con.prepareStatement("""
                INSERT INTO Customer (CustomerID, Title, CustomerName, Email, MobileNumber, UserID, Password)
                VALUES (?, ?, ?, ?, ?, ?, ?)
            """);
            ps.setString(1, customerID);
            ps.setString(2, title);
            ps.setString(3, customerName);
            ps.setString(4, email);
            ps.setString(5, mobileNumber);
            ps.setString(6, userID);
            ps.setString(7, password);

            ps.executeUpdate();
            req.setAttribute("success", "Customer added successfully.");
            req.getRequestDispatcher("addCustomer.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error adding customer. Please try again.");
            req.getRequestDispatcher("addCustomer.jsp").forward(req, resp);
        }
    }
}
