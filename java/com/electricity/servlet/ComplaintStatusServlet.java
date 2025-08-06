package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class ComplaintStatusServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String complaintID = req.getParameter("complaintID");
        String status = req.getParameter("status");

        List<Map<String, Object>> complaints = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            StringBuilder sql = new StringBuilder("SELECT * FROM Complaint WHERE 1=1");

            if (complaintID != null && !complaintID.trim().isEmpty()) {
                sql.append(" AND ComplaintID = ?");
            }
            if (status != null && !status.trim().isEmpty()) {
                sql.append(" AND Status = ?");
            }

            PreparedStatement ps = con.prepareStatement(sql.toString());

            int paramIndex = 1;
            if (complaintID != null && !complaintID.trim().isEmpty()) {
                ps.setString(paramIndex++, complaintID);
            }
            if (status != null && !status.trim().isEmpty()) {
                ps.setString(paramIndex++, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> complaint = new HashMap<>();
                complaint.put("ComplaintID", rs.getString("ComplaintID"));
                complaint.put("ComplaintDate", rs.getDate("ComplaintDate"));
                complaint.put("ComplaintType", rs.getString("ComplaintType"));
                complaint.put("Status", rs.getString("Status"));
                complaint.put("ProblemDescription", rs.getString("ProblemDescription"));
                complaints.add(complaint);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("complaints", complaints);

        // If called from status search page
        if (req.getRequestURI().contains("complaintStatus")) {
            req.getRequestDispatcher("complaintStatus.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("complaintHistory.jsp").forward(req, resp);
        }
    }
}
