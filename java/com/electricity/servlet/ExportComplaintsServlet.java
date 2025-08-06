package com.electricity.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;

public class ExportComplaintsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String format = request.getParameter("format");
        List<Map<String, Object>> complaints = (List<Map<String, Object>>) request.getSession().getAttribute("complaints");

        if (complaints == null || complaints.isEmpty()) {
            response.sendRedirect("smeSearchComplaints.jsp");
            return;
        }

        if ("csv".equalsIgnoreCase(format)) {
            response.setContentType("text/csv");
            response.setHeader("Content-Disposition", "attachment; filename=complaints.csv");
            PrintWriter writer = response.getWriter();
            writer.println("ComplaintID,CustomerID,ComplaintType,ComplaintDate,Status,Description");
            for (Map<String, Object> c : complaints) {
                writer.printf("%s,%s,%s,%s,%s,%s\n",
                        c.get("ComplaintID"), c.get("CustomerID"), c.get("ComplaintType"),
                        c.get("ComplaintDate"), c.get("Status"), c.get("ProblemDescription"));
            }
            writer.flush();
        } 
        // PDF generation would go here using iText
    }
}
