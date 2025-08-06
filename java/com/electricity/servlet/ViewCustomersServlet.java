package com.electricity.servlet;

import com.electricity.dao.CustomerDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class ViewCustomersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("adminUsername") == null) {
            resp.sendRedirect("adminLogin.jsp");
            return;
        }

        CustomerDAO dao = new CustomerDAO();
        List<Map<String, String>> customers = dao.getAllCustomers();
        req.setAttribute("customers", customers);

        RequestDispatcher rd = req.getRequestDispatcher("viewCustomers.jsp");
        rd.forward(req, resp);
    }
}
