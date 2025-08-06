package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.Random;

public class PaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] billIds = req.getParameterValues("billId");
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("customerId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        if (billIds == null || billIds.length == 0) {
            resp.sendRedirect("viewPayBill.jsp");
            return;
        }

        String customerId = (String) session.getAttribute("customerId");

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            for (String billId : billIds) {
                PreparedStatement ps = con.prepareStatement(
                        "UPDATE Bill SET IsPaid = true WHERE BillID = ?");
                ps.setInt(1, Integer.parseInt(billId));
                ps.executeUpdate();
            }

            int paymentId = new Random().nextInt(1000000);
            req.setAttribute("paymentId", paymentId);
            con.commit();

            req.getRequestDispatcher("paymentSuccess.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Payment failed.");
            req.getRequestDispatcher("viewPayBill.jsp").forward(req, resp);
        }
    }
}
