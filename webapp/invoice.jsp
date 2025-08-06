<%@ page import="java.sql.*, com.electricity.dao.DBConnection" %>
<html><head><title>Invoice</title></head><body>
<h2>Payment Receipt</h2>
<%
  String pid = request.getParameter("paymentId");
  String tid = request.getParameter("transactionId");
  try (Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement(
      "SELECT p.PaymentID, t.TransactionID, p.CustomerID, p.BillID, p.Amount, p.PaymentMethod, p.PaymentDate " +
      "FROM Payment p JOIN PaymentTransaction t ON p.PaymentID = t.PaymentID WHERE p.PaymentID = ?"
    );
    ps.setInt(1, Integer.parseInt(pid));
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
%>
<p>Payment ID: <%=rs.getInt("PaymentID")%></p>
<p>Transaction ID: <%=rs.getInt("TransactionID")%></p>
<p>Receipt Number: RCPT<%=rs.getInt("TransactionID")%></p>
<p>Consumer Number: <%=rs.getString("CustomerID")%></p>
<p>Bill Number: <%=rs.getInt("BillID")%></p>
<p>Transaction Date: <%=rs.getDate("PaymentDate")%></p>
<p>Transaction Method: <%=rs.getString("PaymentMethod")%></p>
<p>Amount Paid: ₹ <%=rs.getBigDecimal("Amount")%></p>
<p>Status: Success</p>
<a href="generateInvoicePDF?paymentId=<%=pid%>">Download Invoice</a>
<a href="usageHistory.jsp">View Bill History</a>
<%
    } else {
      out.println("<p>Invoice details not found.</p>");
    }
  } catch(Exception e){ e.printStackTrace(); }
%>
</body></html>
