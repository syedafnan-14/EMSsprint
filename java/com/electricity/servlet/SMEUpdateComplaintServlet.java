package com.electricity.servlet;

import com.electricity.dao.SMEDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SMEUpdateComplaintServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String complaintID = request.getParameter("complaintID");
        String newStatus = request.getParameter("newStatus");
        String notes = request.getParameter("notes");

        SMEDao dao = new SMEDao();
        if (dao.updateComplaintStatus(complaintID, newStatus, notes)) {
            request.setAttribute("success", "Complaint status updated successfully.");
        } else {
            request.setAttribute("error", "Failed to update complaint status.");
        }

        request.getRequestDispatcher("smeSearchComplaints.jsp").forward(request, response);
    }
}
