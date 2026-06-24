<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String pid = request.getParameter("id");
    if(pid == null) { response.sendRedirect("myProduct.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Product | AgriConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .form-container { max-width: 500px; margin: 100px auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; color: #2e7d32; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px; }
        .btn-update { background: #2e7d32; color: white; border: none; width: 100%; padding: 12px; border-radius: 8px; font-weight: 800; cursor: pointer; }
    </style>
</head>
<body style="background: #f4f7f6;">


    <header class="navbar scrolled">
        <div class="container">
<h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="farmer_dashboard.jsp">Home</a></li>
                    <li><a href="addProduct.jsp">Add Product</a></li>
                    <li><a href="myProduct.jsp">My Products</a></li>
                    <li><a href="buyerOrder.jsp" class="active">Orders</a></li>  
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>
    <div class="form-container">
        <h2 style="color: #2e7d32; text-align: center;">Update Product</h2>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                String sql = "SELECT * FROM products WHERE id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(pid));
                ResultSet rs = pstmt.executeQuery();
                if(rs.next()) {
        %>
        <form action="UpdateProductServlet" method="post">
            <input type="hidden" name="productId" value="<%= rs.getInt("id") %>">
            
            <div class="form-group">
                <label>Product Name</label>
                <input type="text" name="pName" value="<%= rs.getString("product_name") %>" required>
            </div>
            
            <div class="form-group">
                <label>Category</label>
                <select name="category">
                    <option value="Vegetables" <%= "Vegetables".equals(rs.getString("category")) ? "selected" : "" %>>Vegetables</option>
                    <option value="Fruits" <%= "Fruits".equals(rs.getString("category")) ? "selected" : "" %>>Fruits</option>
                    <option value="Grains" <%= "Grains".equals(rs.getString("category")) ? "selected" : "" %>>Grains</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Price (₹)</label>
                <input type="number" name="price" value="<%= rs.getDouble("price") %>" required>
            </div>

            <div class="form-group">
                <label>Quantity</label>
                <input type="text" name="quantity" value="<%= rs.getString("quantity") %>" required>
            </div>
            
            <button type="submit" class="btn-update">SAVE CHANGES</button>
        </form>
        <%
                }
                conn.close();
            } catch(Exception e) { out.println(e.getMessage()); }
        %>
    </div>
    
       

  
    <footer class="fancy-footer">
    <div class="footer-waves">
        <div class="wave" id="wave1"></div>
        <div class="wave" id="wave2"></div>
        <div class="wave" id="wave3"></div>
        <div class="wave" id="wave4"></div>
    </div>
    
    <div class="container footer-content">
        <div class="footer-grid">
            <div class="footer-card brand-box">
                <h2 class="footer-logo">Agri<span>Connect</span></h2>
                <p>Empowering the roots of our nation with next-gen smart farming solutions. Bridging the gap between farmers and the global market.</p>
                <div class="social-glass">
                    <a href="#" class="social-icon"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>

            <div class="footer-card links-box">
                <h3>Quick Explore</h3>
                <ul class="fancy-menu">
                    <li><a href="index.jsp"><span>Home</span></a></li>
                    <li><a href="MarketPlace.jsp"><span>Marketplace</span></a></li>
                    <li><a href="contact.jsp"><span>Help Center</span></a></li>
                </ul>
            </div>

            <div class="footer-card contact-box">
                <h3>Get In Touch</h3>
                <div class="contact-item">
                    <div class="icon-pulse"><i class="fas fa-phone"></i></div>
                    <span>+91 98765 43210</span>
                </div>
                <div class="contact-item">
                    <div class="icon-pulse"><i class="fas fa-envelope"></i></div>
                    <span>support@agriconnect.com</span>
                </div>
                <div class="contact-item">
                    <div class="icon-pulse"><i class="fas fa-map-marker-alt"></i></div>
                    <span>Pune, MH, India</span>
                </div>
            </div>

            <div class="footer-card newsletter-box">
                <h3>Newsletter</h3>
                <p>Stay updated with the latest harvest trends.</p>
                <form class="newsletter-form">
                    <input type="email" placeholder="Your Email..." required>
                    <button type="submit" class="btn-glow">Subscribe</button>
                </form>
            </div>
        </div>
    </div>

    <div class="footer-bottom-bar">
        <p>&copy; 2026 AgriConnect. All Rights Reserved. Crafted for the Modern Farmer.</p>
    </div>
</footer>
</body>
</html>