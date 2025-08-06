package com.electricity.servlet;

import com.electricity.dao.ComplaintDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class ComplaintUpdateServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String complaintID = req.getParameter("complaintID");
        String newStatus = req.getParameter("newStatus");
        String notes = req.getParameter("notes");

        ComplaintDAO dao = new ComplaintDAO();
        boolean updated = dao.updateComplaintStatus(complaintID, newStatus, notes);

        if (updated) {
            req.setAttribute("success", "Complaint status updated successfully.");
        } else {
            req.setAttribute("error", "Failed to update complaint status.");
        }

        // Refresh search results
        req.getRequestDispatcher("adminSearchComplaints.jsp").forward(req, resp);
    }
}
