package com.agri;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/updateStatus")   // ⭐ IMPORTANT LINE
public class UpdateStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdStr = request.getParameter("orderId");
        String newStatus = request.getParameter("newStatus");

        if (orderIdStr != null && newStatus != null) {
            try {
                int orderId = Integer.parseInt(orderIdStr);

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");

                String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);

                pstmt.setString(1, newStatus);
                pstmt.setInt(2, orderId);

                int result = pstmt.executeUpdate();

                conn.close();

                if (result > 0) {
                    response.sendRedirect("buyerOrder.jsp?update=success");
                } else {
                    response.sendRedirect("buyerOrder.jsp?update=fail");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("Error: " + e.getMessage());
            }
        }
    }
}