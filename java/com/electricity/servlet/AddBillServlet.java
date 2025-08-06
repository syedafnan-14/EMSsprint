package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.math.BigDecimal;

public class AddBillServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String customerID = req.getParameter("customerID").trim(); // Trim to avoid spaces
        String billNumber = req.getParameter("billNumber").trim();
        String billDate = req.getParameter("billDate").trim();
        String amount = req.getParameter("amount").trim();

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Validate customer exists
            PreparedStatement checkCust = con.prepareStatement(
                "SELECT CustomerID FROM Customer WHERE CustomerID = ?"
            );
            checkCust.setString(1, customerID);
            ResultSet rc = checkCust.executeQuery();
            if (!rc.next()) {
                req.setAttribute("error", "Invalid Consumer No. This customer does not exist.");
                req.getRequestDispatcher("addBill.jsp").forward(req, resp);
                return;
            }

            // 2️⃣ Prevent duplicate Bill Number for same customer
            PreparedStatement checkDup = con.prepareStatement(
                "SELECT 1 FROM Bill WHERE CustomerID = ? AND BillNumber = ?"
            );
            checkDup.setString(1, customerID);
            checkDup.setInt(2, Integer.parseInt(billNumber));
            ResultSet rd = checkDup.executeQuery();
            if (rd.next()) {
                req.setAttribute("error", "Bill already exists for this Consumer and Bill Number.");
                req.getRequestDispatcher("addBill.jsp").forward(req, resp);
                return;
            }

            // 3️⃣ Insert bill as unpaid
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO Bill (BillID, CustomerID, BillNumber, Amount, IsPaid, BillDate) " +
                "VALUES (?, ?, ?, ?, FALSE, ?)"
            );

            // Generate BillID (safe unique number)
            int billID = (int) (System.currentTimeMillis() % Integer.MAX_VALUE);

            ps.setInt(1, billID);
            ps.setString(2, customerID);
            ps.setInt(3, Integer.parseInt(billNumber));
            ps.setBigDecimal(4, new BigDecimal(amount));
            ps.setDate(5, java.sql.Date.valueOf(billDate));

            ps.executeUpdate();

            req.setAttribute("success", "Bill successfully added for Customer ID: " + customerID);
            req.getRequestDispatcher("addBill.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error saving bill. Please check details and try again.");
            req.getRequestDispatcher("addBill.jsp").forward(req, resp);
        }
    }
}
