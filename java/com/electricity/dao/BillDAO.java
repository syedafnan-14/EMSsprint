package com.electricity.dao;

import java.sql.*;
import java.util.*;

public class BillDAO {

    // Fetch all bills for the logged-in customer
	public List<Map<String, Object>> getUnpaidBillsByCustomer(String customerId) {
	    List<Map<String, Object>> bills = new ArrayList<>();
	    String sql = "SELECT * FROM Bill WHERE CustomerID = ? AND IsPaid = FALSE ORDER BY BillDate DESC";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, customerId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Map<String, Object> bill = new HashMap<>();
	            bill.put("BillID", rs.getInt("BillID"));
	            bill.put("BillNumber", rs.getInt("BillNumber"));
	            bill.put("Amount", rs.getBigDecimal("Amount"));
	            bill.put("BillDate", rs.getDate("BillDate"));
	            bills.add(bill);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return bills;
	}

}
