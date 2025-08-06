package com.electricity.servlet;

import com.electricity.dao.SMEDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SMESearchComplaintServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String customerID = request.getParameter("customerID");
        String complaintType = request.getParameter("complaintType");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        SMEDao dao = new SMEDao();
        var complaints = dao.searchComplaints(customerID, complaintType, fromDate, toDate);

        if (complaints.isEmpty()) {
            request.setAttribute("error", "No complaints found for given criteria.");
        } else {
            request.setAttribute("complaints", complaints);
        }

        request.getRequestDispatcher("smeSearchComplaints.jsp").forward(request, response);
    }
}
