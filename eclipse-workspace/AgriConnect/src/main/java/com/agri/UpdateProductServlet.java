package com.agri;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("productId"));
        String name = request.getParameter("pName");
        String cat = request.getParameter("category");
        double price = Double.parseDouble(request.getParameter("price"));
        String qty = request.getParameter("quantity");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
            
            String sql = "UPDATE products SET product_name=?, category=?, price=?, quantity=? WHERE id=?";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, cat);
            pstmt.setDouble(3, price);
            pstmt.setString(4, qty);
            pstmt.setInt(5, id);
            
            pstmt.executeUpdate();
            conn.close();
            response.sendRedirect("myProduct.jsp?status=updated");
        } catch (Exception e) {
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}