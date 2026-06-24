package com.agri;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // 1. Session Check (Khup Garjeche ahe)
        Object userObj = session.getAttribute("userId");
        if (userObj == null) {
            response.sendRedirect("login.jsp"); // Login nase tar login page la pathva
            return;
        }
        
        int buyerId = (Integer) userObj;
        
        // 2. Form Data Fetch
        String pIdStr = request.getParameter("productId");
        String fIdStr = request.getParameter("farmerId");
        String orderQuantity = request.getParameter("orderQuantity");
        String buyerAddress = request.getParameter("address");
        String contactNo = request.getParameter("contact");

        // Null Check for parameters
        if (pIdStr == null || fIdStr == null) {
            response.getWriter().println("Error: Missing product or farmer information.");
            return;
        }

        int productId = Integer.parseInt(pIdStr);
        int farmerId = Integer.parseInt(fIdStr);
        
        // Date Formatting
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String orderDate = dtf.format(now);

        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
            
            String sql = "INSERT INTO orders (product_id, order_quantity, buyer_id, farmer_id, buyer_address, contact_no, status, order_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, productId);
            pstmt.setString(2, orderQuantity);
            pstmt.setInt(3, buyerId);
            pstmt.setInt(4, farmerId);
            pstmt.setString(5, buyerAddress);
            pstmt.setString(6, contactNo);
            pstmt.setString(7, "Pending");
            pstmt.setString(8, orderDate);
            
            int res = pstmt.executeUpdate();
            
            if(res > 0) {
                // REDIRECT TO SUCCESS PAGE (Ata Success Card Disel)
                response.sendRedirect("orderSuccess.jsp"); 
            } else {
                response.getWriter().println("Failed to place order.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
        } finally {
            try { if(conn != null) conn.close(); } catch(SQLException se) { se.printStackTrace(); }
        }
    }
}