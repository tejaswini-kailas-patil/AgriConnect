<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Security Check
    if(session.getAttribute("userRole") == null || !"farmer".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Integer farmerId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Inventory | AgriConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary-green: #2e7d32; --harvest-gold: #fbc02d; --white: #ffffff; --light-bg: #f8f9fa; }
        body { margin: 0; font-family: 'Segoe UI', sans-serif; background-color: var(--light-bg); }
        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }
        
        /* Table & Layout */
        .inventory-section { padding: 100px 0 50px; }
        .inventory-card { background: var(--white); padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { background-color: #f1f8e9; color: var(--primary-green); padding: 15px; text-align: left; border-bottom: 2px solid var(--primary-green); }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        
        .prod-img { width: 50px; height: 50px; border-radius: 5px; object-fit: cover; }
        
        /* Action Buttons */
        .action-btns { display: flex; gap: 15px; }
        .edit-btn { color: #1976d2; font-size: 1.2rem; transition: 0.3s; }
        .delete-btn { color: #d32f2f; font-size: 1.2rem; transition: 0.3s; border:none; background:none; cursor:pointer; }
        .edit-btn:hover { color: #0d47a1; transform: scale(1.2); }
        .delete-btn:hover { color: #b71c1c; transform: scale(1.2); }

        /* Success Message Alert */
        .alert-success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #c3e6cb; }
    </style>
</head>
<body>

    <header class="navbar scrolled">
        <div class="container">
            <nav class="nav-links">
                <ul>
                	<li><a href="farmer_dashboard.jsp"  >Home</a></li>
                    <li><a href="addProduct.jsp">Add Product</a></li>
                    <li><a href="myProduct.jsp" class="active">My Products</a></li>
                    <li><a href="buyerOrder.jsp">Orders</a></li>  
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>




    <section class="inventory-section">
        <div class="container">
            
            <%-- Delete zalyavar success message dakhvnyasathi --%>
            <% if("success".equals(request.getParameter("status"))) { %>
                <div class="alert-success">Product deleted successfully!</div>
            <% } %>

            <div class="inventory-card">
                <h2><i class="fas fa-boxes"></i> Your Listed Products</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Image</th>
                            <th>Product Name</th>
                            <th>Category</th>
                            <th>Price (₹)</th>
                            <th>Quantity</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                                String sql = "SELECT * FROM products WHERE farmer_id = ?";
                                PreparedStatement pstmt = conn.prepareStatement(sql);
                                pstmt.setInt(1, farmerId);
                                ResultSet rs = pstmt.executeQuery();

                                while(rs.next()) {
                                    int pid = rs.getInt("id");
                        %>
                        <tr>
                            <td><img src="uploads/<%= rs.getString("image_path") %>" class="prod-img" alt="product"></td>
                            <td><%= rs.getString("product_name") %></td>
                            <td><%= rs.getString("category") %></td>
                            <td><%= rs.getDouble("price") %></td>
                            <td><%= rs.getString("quantity") %></td>
                            <td>
                                <div class="action-btns">
                                    <a href="updateProduct.jsp?id=<%= pid %>" class="edit-btn" title="Edit Product">
                                        <i class="fas fa-edit"></i>
                                    </a>

                                    <a href="DeleteProductServlet?id=<%= pid %>" 
                                       onclick="return confirm('Are you sure you want to delete this product?')" 
                                       class="delete-btn" title="Delete Product">
                                        <i class="fas fa-trash-alt"></i>
                                    </a>
                                </div>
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
