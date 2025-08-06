package com.electricity.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;


public class ConfirmBillsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] billIds = req.getParameterValues("billId");
        String totalAmount = req.getParameter("totalAmount");

        if (billIds == null || billIds.length == 0) {
            resp.sendRedirect("viewPayBill.jsp");
            return;
        }

        req.setAttribute("billIds", billIds);
        req.setAttribute("totalAmount", totalAmount);
        RequestDispatcher rd = req.getRequestDispatcher("payment.jsp");
        rd.forward(req, resp);
    }
}
