<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // १. फॉर्ममधून आलेला डेटा मिळवणे
    String orderIdStr = request.getParameter("orderId");
    String newStatus = request.getParameter("newStatus");

    if (orderIdStr != null && newStatus != null) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            // २. डेटाबेस कनेक्शन (तुमच्या कडे असलेल्या डिटेल्स नुसार)
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");

            // ३. SQL UPDATE Query
            String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setInt(2, Integer.parseInt(orderIdStr));

            // ४. क्वेरी एक्झिक्युट करणे
            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
            // एरर आल्यास तुम्ही इथे मेसेज दाखवू शकता
        } finally {
            // ५. कनेक्शन बंद करणे
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    }

    // ६. काम झाल्यावर पुन्हा BuyerOrder.jsp वर रिडायरेक्ट करणे
    response.sendRedirect("buyerOrder.jsp");
%>