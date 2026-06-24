<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Security Check: फक्त बायरलाच प्रवेश मिळावा
    if(session.getAttribute("userRole") == null || !"buyer".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer buyerId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | AgriConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary-green: #2e7d32; --harvest-gold: #fbc02d; --white: #ffffff; --light-bg: #f8f9fa; --dark-footer: #1b3022; }
        body { margin: 0; font-family: 'Segoe UI', sans-serif; background-color: var(--light-bg); display: flex; flex-direction: column; min-height: 100vh; }

        .orders-section { padding: 120px 0 60px; flex: 1; }
        .orders-card { background: var(--white); padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .orders-card h2 { color: var(--primary-green); margin-bottom: 25px; display: flex; align-items: center; gap: 10px; }
        
        table { width: 100%; border-collapse: collapse; margin-top: 20px; background: white; }
        th { background-color: #f1f8e9; color: var(--primary-green); padding: 15px; text-align: left; border-bottom: 2px solid var(--primary-green); }
        td { padding: 15px; border-bottom: 1px solid #eee; color: #444; }
        
        /* Status Badges - शेतकरी बदलतो तसे येथे दिसतील */
        .status-badge { padding: 6px 12px; border-radius: 20px; font-size: 0.85rem; font-weight: bold; text-transform: uppercase; }
        .status-pending { background: #fff3e0; color: #ef6c00; }
        .status-shipped { background: #e3f2fd; color: #1565c0; }
        .status-delivered { background: #e8f5e9; color: #2e7d32; }

        .no-orders { text-align: center; padding: 50px; color: #777; }
        .btn-shop { background: var(--primary-green); color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; }
        
        .footer { background-color: var(--dark-footer); color: white; padding: 20px; text-align: center; margin-top: auto; }
    </style>
</head>
<body>

    <header class="navbar scrolled">
        <div class="container">
            <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="buyer_dashboard.jsp">Home</a></li>
                    <li><a href="viewProducts.jsp">Market</a></li>
                    <li><a href="MyOrder.jsp" class="active">My Orders</a></li>
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <section class="orders-section">
        <div class="container">
            <div class="orders-card">
                <h2><i class="fas fa-shopping-bag"></i> My Order History</h2>
                
                <% if("success".equals(request.getParameter("status"))) { %>
                    <div style="background: #d4edda; color: #155724; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                        <i class="fas fa-check-circle"></i> Your order has been placed successfully!
                    </div>
                <% } %>

                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Product Name</th>
                            <th>Quantity</th>
                            <th>Order Date</th>
                            <th>Current Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                                
                                // SQL Join: बायरला त्याचे ऑर्डर्स आणि उत्पादनांची नावे दिसतील
                                String sql = "SELECT o.order_id, p.product_name, o.order_quantity, o.order_date, o.status " +
                                             "FROM orders o " +
                                             "JOIN products p ON o.product_id = p.id " +
                                             "WHERE o.buyer_id = ? ORDER BY o.order_id DESC";
                                             
                                PreparedStatement pstmt = conn.prepareStatement(sql);
                                pstmt.setInt(1, buyerId);
                                ResultSet rs = pstmt.executeQuery();

                                boolean hasOrders = false;
                                while(rs.next()) {
                                    hasOrders = true;
                                    String status = rs.getString("status");
                                    String badgeClass = "status-pending";
                                    if("Shipped".equalsIgnoreCase(status)) badgeClass = "status-shipped";
                                    if("Delivered".equalsIgnoreCase(status)) badgeClass = "status-delivered";
                        %>
                        <tr>
                            <td>#ORD-<%= rs.getInt("order_id") %></td>
                            <td><strong><%= rs.getString("product_name") %></strong></td>
                            <td><%= rs.getString("order_quantity") %></td>
                            <td><%= rs.getString("order_date") %></td>
                            <td><span class="status-badge <%= badgeClass %>"><%= status %></span></td>
                        </tr>
                        <%
                                }
                                if(!hasOrders) {
                        %>
                        <tr>
                            <td colspan="5" class="no-orders">
                                <p>You haven't placed any orders yet.</p>
                                <a href="viewProducts.jsp" class="btn-shop">Shop Now</a>
                            </td>
                        </tr>
                        <%
                                }
                                conn.close();
                            } catch(Exception e) {
                                out.println("Error: " + e.getMessage());
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </section>

    
    
  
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

</body>
</html>