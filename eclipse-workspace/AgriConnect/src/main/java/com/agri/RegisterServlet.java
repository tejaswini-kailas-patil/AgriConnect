package com.agri;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    
    // तुमच्या डेटाबेसचे तपशील येथे भरा
    private static final String DB_URL = "jdbc:mysql://localhost:3306/agriconnect_db";
    private static final String DB_USER = "root";       // तुमचा MySQL युजरनेम
    private static final String DB_PASS = "root123";   // तुमचा MySQL पासवर्ड

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        
        // १. फॉर्ममधून येणारा डेटा गेट करा
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String role = request.getParameter("role");
        String Location = request.getParameter("Location");

        try 
        {
            // २. डेटाबेस कनेक्शन
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // ३. ईमेल आधीपासून अस्तित्वात आहे का ते तपासा (Validation)
            PreparedStatement checkStmt = con.prepareStatement("SELECT * FROM users WHERE email=?");
            checkStmt.setString(1, email);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) 
            {
                // जर ईमेल आधीच रजिस्टर असेल तर पुन्हा रजिस्टर पेजवर पाठवा
                response.sendRedirect("register.jsp?error=exists");
            } 
            else {
                // ४. डेटा इन्सर्ट (Insert) करा
                String sql = "INSERT INTO users (fullname, email, password, mobile, role, location) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, fullname);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, mobile);
                ps.setString(5, role);
                ps.setString(6, Location);
                
                int result = ps.executeUpdate();

                if (result > 0) 
                {
                    // यशस्वी झाल्यास लॉगिन पेजवर पाठवा
                    response.sendRedirect("login.jsp?msg=registered");
                }
            }
            con.close();
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=system_error");
        }
    }
}