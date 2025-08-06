package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.UUID;

public class ComplaintServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        String complaintType = req.getParameter("complaintType");
        String category = req.getParameter("category");
        String contactPerson = req.getParameter("contactPerson");
        String landmark = req.getParameter("landmark");
        String consumerNumber = req.getParameter("consumerNumber");
        String description = req.getParameter("description");
        String mobileNumber = req.getParameter("mobileNumber");
        String address = req.getParameter("address");
        String complaintDate = req.getParameter("complaintDate");
        String status = req.getParameter("status");

        String complaintID = UUID.randomUUID().toString().substring(0, 13);
        String customerID = consumerNumber; // Using Consumer Number as CustomerID

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("""
                INSERT INTO Complaint (
                    ComplaintID, CustomerID, ComplaintType, Category, ContactPerson, Landmark,
                    ConsumerNumber, ProblemDescription, MobileNumber, Address, ComplaintDate, Status
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """);
            ps.setString(1, complaintID);
            ps.setString(2, customerID);
            ps.setString(3, complaintType);
            ps.setString(4, category);
            ps.setString(5, contactPerson);
            ps.setString(6, landmark);
            ps.setString(7, consumerNumber);
            ps.setString(8, description);
            ps.setString(9, mobileNumber);
            ps.setString(10, address);
            ps.setDate(11, Date.valueOf(complaintDate));
            ps.setString(12, status);

            ps.executeUpdate();

            req.setAttribute("complaintID", complaintID);
            req.setAttribute("complaintType", complaintType);
            req.setAttribute("category", category);
            req.setAttribute("description", description);
            req.setAttribute("status", status);

            req.getRequestDispatcher("complaintConfirmation.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("complaintRegistration.jsp?error=Unable to submit complaint");
        }
    }
}
