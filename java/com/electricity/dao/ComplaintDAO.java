package com.electricity.dao;

import java.sql.*;
import java.util.*;

public class ComplaintDAO {

    // Search complaints
    public List<Map<String, Object>> searchComplaints(String customerID,
                                                      String complaintType,
                                                      String fromDate,
                                                      String toDate) {
        List<Map<String, Object>> complaints = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
            "SELECT ComplaintID, CustomerID, ComplaintType, ComplaintDate, Status, ProblemDescription " +
            "FROM Complaint WHERE 1=1"
        );

        if (customerID != null && !customerID.trim().isEmpty()) {
            sql.append(" AND CustomerID = ?");
        }
        if (complaintType != null && !complaintType.trim().isEmpty()) {
            sql.append(" AND ComplaintType = ?");
        }
        if (fromDate != null && !fromDate.trim().isEmpty()) {
            sql.append(" AND ComplaintDate >= ?");
        }
        if (toDate != null && !toDate.trim().isEmpty()) {
            sql.append(" AND ComplaintDate <= ?");
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            int index = 1;

            if (customerID != null && !customerID.trim().isEmpty()) {
                ps.setString(index++, customerID.trim());
            }
            if (complaintType != null && !complaintType.trim().isEmpty()) {
                ps.setString(index++, complaintType.trim());
            }
            if (fromDate != null && !fromDate.trim().isEmpty()) {
                ps.setDate(index++, java.sql.Date.valueOf(fromDate));
            }
            if (toDate != null && !toDate.trim().isEmpty()) {
                ps.setDate(index++, java.sql.Date.valueOf(toDate));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("ComplaintID", rs.getString("ComplaintID"));
                row.put("CustomerID", rs.getString("CustomerID"));
                row.put("ComplaintType", rs.getString("ComplaintType"));
                row.put("ComplaintDate", rs.getDate("ComplaintDate"));
                row.put("Status", rs.getString("Status"));
                row.put("ProblemDescription", rs.getString("ProblemDescription"));
                complaints.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return complaints;
    }

    // Update complaint status & notes
    public boolean updateComplaintStatus(String complaintID, String status, String notes) {
        String sql = "UPDATE Complaint SET Status = ?, ProblemDescription = ? WHERE ComplaintID = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);

            String updatedNotes = (notes != null && !notes.trim().isEmpty())
                    ? "Admin Note: " + notes.trim()
                    : "";

            ps.setString(2, updatedNotes);
            ps.setString(3, complaintID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
