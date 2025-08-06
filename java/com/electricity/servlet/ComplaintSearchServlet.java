package com.electricity.servlet;

import com.electricity.dao.ComplaintDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class ComplaintSearchServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String customerID = req.getParameter("customerID");
        String complaintType = req.getParameter("complaintType");
        String fromDate = req.getParameter("fromDate");
        String toDate = req.getParameter("toDate");

        ComplaintDAO dao = new ComplaintDAO();
        List<Map<String, Object>> complaints = dao.searchComplaints(customerID, complaintType, fromDate, toDate);

        if (complaints.isEmpty()) {
            req.setAttribute("error", "No complaints found for the given search criteria.");
        } else {
            req.setAttribute("complaints", complaints);
        }

        req.getRequestDispatcher("adminSearchComplaints.jsp").forward(req, resp);
    }
}
