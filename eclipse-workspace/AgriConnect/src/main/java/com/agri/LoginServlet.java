package com.agri;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    
    // डेटाबेस तपशील
    private static final String DB_URL = "jdbc:mysql://localhost:3306/agriconnect_db";
    private static final String DB_USER = "root";       // तुमचा MySQL युजरनेम
    private static final String DB_PASS = "root123";   // तुमचा MySQL पासवर्ड

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // १. JDBC Driver लोड करणे
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // २. SQL क्वेरी - PreparedStatement वापरणे सुरक्षित आहे
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

         // ३. रिझल्ट चेक करा
            if (rs.next()) {
                // लॉगिन यशस्वी: Session तयार करा
                HttpSession session = request.getSession();
                
                // --- हा महत्त्वाचा बदल आहे ---
                session.setAttribute("userId", rs.getInt("id")); // डेटाबेस मधील 'id' सेशनमध्ये सेव्ह करा
                // ----------------------------

                session.setAttribute("userName", rs.getString("fullname"));
                session.setAttribute("userRole", rs.getString("role")); 

                // ४. रोलनुसार रीडायरेक्ट करा
                String role = rs.getString("role");
                if ("farmer".equals(role)) {
                    response.sendRedirect("farmer_dashboard.jsp");
                } else if ("buyer".equals(role)) {
                    response.sendRedirect("buyer_dashboard.jsp");
                }
            }else {
                // लॉगिन फेल: परत लॉगिन पेजवर पाठवा
                response.sendRedirect("login.jsp?error=invalid");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=system_error");
        }
    }
}