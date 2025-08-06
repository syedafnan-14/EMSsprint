package com.electricity.dao;

import com.electricity.model.Customer;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class CustomerDAO {

	public List<Map<String, String>> getAllCustomers() {
        List<Map<String, String>> list = new ArrayList<>();
        String sql = "SELECT CustomerID, Title, CustomerName, Email, MobileNumber, UserID FROM Customer";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, String> customer = new HashMap<>();
                customer.put("CustomerID", rs.getString("CustomerID"));
                customer.put("Title", rs.getString("Title"));
                customer.put("CustomerName", rs.getString("CustomerName"));
                customer.put("Email", rs.getString("Email"));
                customer.put("MobileNumber", rs.getString("MobileNumber"));
                customer.put("UserID", rs.getString("UserID"));
                list.add(customer);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public boolean isUnique(String field, String value) {
        String query = "SELECT COUNT(*) FROM Customer WHERE " + field + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, value);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) == 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean registerCustomer(Customer c) {
        String sql = "INSERT INTO Customer (CustomerID, Title, CustomerName, Email, MobileNumber, UserID, Password) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getCustomerID());
            ps.setString(2, c.getTitle());
            ps.setString(3, c.getCustomerName());
            ps.setString(4, c.getEmail());
            ps.setString(5, c.getMobileNumber());
            ps.setString(6, c.getUserID());
            ps.setString(7, c.getPassword());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean validateLogin(String userID, String password) {
        String sql = "SELECT COUNT(*) FROM Customer WHERE UserID=? AND Password=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, userID);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}
