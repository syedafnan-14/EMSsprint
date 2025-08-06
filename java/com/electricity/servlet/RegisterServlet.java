package com.electricity.servlet;

import com.electricity.dao.CustomerDAO;
import com.electricity.model.Customer;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String customerID = req.getParameter("customerID");
        String title = req.getParameter("title");
        String customerName = req.getParameter("customerName");
        String email = req.getParameter("email");
        String mobileNumber = req.getParameter("mobileNumber");
        String userID = req.getParameter("userID");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        String error = null;
        CustomerDAO dao = new CustomerDAO();

        // Validations
        if (customerID == null || customerID.trim().isEmpty() || customerID.equalsIgnoreCase("none"))
            error = "Please enter a valid Consumer Number.";
        else if (!dao.isUnique("CustomerID", customerID))
            error = "Consumer Number already exists.";
        else if (userID == null || userID.trim().isEmpty() || userID.equalsIgnoreCase("none"))
            error = "Please enter a valid User ID.";
        else if (!dao.isUnique("UserID", userID))
            error = "User ID already exists.";
        else if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@(.+)$"))
            error = "Incorrect email format.";
        else if (!dao.isUnique("Email", email))
            error = "Email already exists.";
        else if (mobileNumber == null || !mobileNumber.matches("^[6-9]\\d{9}$"))
            error = "Mobile number is invalid.";
        else if (password == null || !password.matches("^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=]).{8,}$"))
            error = "Password must be at least 8 chars with upper, lower, digit, special char.";
        else if (!password.equals(confirmPassword))
            error = "Passwords do not match.";

        if (error != null) {
            req.setAttribute("error", error);
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        Customer c = new Customer();
        c.setCustomerID(customerID);
        c.setTitle(title);
        c.setCustomerName(customerName);
        c.setEmail(email);
        c.setMobileNumber(mobileNumber);
        c.setUserID(userID);
        c.setPassword(password);

        if (dao.registerCustomer(c)) {
            req.setAttribute("message", "Registration successful! Please login.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Registration failed. Try again.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }
}
