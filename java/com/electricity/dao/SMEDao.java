package com.electricity.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

public class SMEDao {

    // SME Signup
    public boolean registerSME(String name, String email, String mobile, String userId, String password) {
        String sql = "INSERT INTO SME (Name, Email, MobileNumber, UserID, Password) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setString(4, userId);
            ps.setString(5, password);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // SME Login
    public String loginSME(String userId, String password) {
        String sql = "SELECT Name FROM SME WHERE UserID = ? AND Password = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("Name");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // Invalid login
    }

    // Search Complaints
    public List<Map<String, Object>> searchComplaints(String customerID, String complaintType, String fromDate, String toDate) {
        List<Map<String, Object>> complaints = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM Complaint WHERE 1=1");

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
                ps.setString(index++, customerID);
            }
            if (complaintType != null && !complaintType.trim().isEmpty()) {
                ps.setString(index++, complaintType);
            }
            if (fromDate != null && !fromDate.trim().isEmpty()) {
                ps.setDate(index++, Date.valueOf(fromDate));
            }
            if (toDate != null && !toDate.trim().isEmpty()) {
                ps.setDate(index++, Date.valueOf(toDate));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> complaint = new HashMap<>();
                complaint.put("ComplaintID", rs.getString("ComplaintID"));
                complaint.put("CustomerID", rs.getString("CustomerID"));
                complaint.put("ComplaintType", rs.getString("ComplaintType"));
                complaint.put("ComplaintDate", rs.getDate("ComplaintDate"));
                complaint.put("Status", rs.getString("Status"));
                complaint.put("ProblemDescription", rs.getString("ProblemDescription"));
                complaints.add(complaint);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return complaints;
    }

    // Update Complaint Status
    public boolean updateComplaintStatus(String complaintID, String newStatus, String notes) {
        String sql = "UPDATE Complaint SET Status = ?, ProblemDescription = CONCAT(ProblemDescription, '\nNotes: ', ?) WHERE ComplaintID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, notes);
            ps.setString(3, complaintID);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
