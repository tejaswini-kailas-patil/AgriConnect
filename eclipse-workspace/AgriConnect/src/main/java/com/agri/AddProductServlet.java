package com.agri;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/UploadProductServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer farmerId = (Integer) session.getAttribute("userId"); // Login करताना userId session मध्ये असावा

        String productName = request.getParameter("productName");
        String category = request.getParameter("category");
        String price = request.getParameter("price");
        String quantity = request.getParameter("quantity");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        
        // Handling Image Upload
        Part filePart = request.getPart("productImage");
        String fileName = extractFileName(filePart);
        String savePath = getServletContext().getRealPath("/") + "uploads"; // 'uploads' फोल्डर प्रोजेक्टमध्ये असावा
        
        File fileSaveDir = new File(savePath);
        if (!fileSaveDir.exists()) fileSaveDir.mkdir();
        filePart.write(savePath + File.separator + fileName);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");

            String sql = "INSERT INTO products (product_name, category, price, quantity, location, farmer_id, image_path, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, productName);
            pstmt.setString(2, category);
            pstmt.setDouble(3, Double.parseDouble(price));
            pstmt.setString(4, quantity);
            pstmt.setString(5, location);
            pstmt.setInt(6, farmerId);
            pstmt.setString(7, fileName);
            pstmt.setString(8, description);

            int row = pstmt.executeUpdate();
            if (row > 0) {
                response.sendRedirect("myProduct.jsp?msg=success");
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
}