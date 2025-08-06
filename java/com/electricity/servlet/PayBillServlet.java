package com.electricity.servlet;

import com.electricity.dao.BillDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;

public class PayBillServlet extends HttpServlet {
    private BillDAO billDAO = new BillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        String customerId = (String) session.getAttribute("customerId");

        if (customerId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Fetch unpaid bills
        List<Map<String, Object>> unpaidBills = billDAO.getUnpaidBillsByCustomer(customerId);
        request.setAttribute("unpaidBills", unpaidBills);

        // Add current date for receipt
        String today = new SimpleDateFormat("dd-MM-yyyy").format(new Date());
        request.setAttribute("paymentDate", today);

        request.getRequestDispatcher("paybill.jsp").forward(request, response);
    }
}
