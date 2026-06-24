<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security Check: Only farmers can access
    if(session.getAttribute("userRole") == null || !"farmer".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String farmerName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product | AgriConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary-green: #2e7d32; --harvest-gold: #fbc02d; --white: #ffffff; --light-bg: #f8f9fa; --dark-footer: #1b3022; }
        body { margin: 0; font-family: 'Segoe UI', sans-serif; background-color: var(--light-bg); display: flex; flex-direction: column; min-height: 100vh; }
        

        /* Form Styling */
        .form-section { padding: 120px 0 60px; flex: 1; }
        .form-container { background: var(--white); max-width: 600px; margin: 0 auto; padding: 35px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); border-top: 5px solid var(--primary-green); }
        .form-container h2 { color: var(--primary-green); text-align: center; margin-bottom: 25px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #444; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; font-size: 1rem; }
        .submit-btn { width: 100%; background: var(--primary-green); color: white; padding: 14px; border: none; border-radius: 8px; font-size: 1.1rem; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .submit-btn:hover { background: #1b5e20; transform: translateY(-2px); }
 </style>
</head>
<body>


    <header class="navbar scrolled">
        <div class="container">
           <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                	<li><a href="farmer_dashboard.jsp" >Home</a></li>
                    <li><a href="addProduct.jsp" class="active">Add Product</a></li>
                    <li><a href="myProduct.jsp">My Products</a></li>
                    <li><a href="buyerOrder.jsp">Orders</a></li>  
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <section class="form-section">
        <div class="container">
            <div class="form-container">
                <h2><i class="fas fa-plus-circle"></i> Add New Product</h2>
                <form action="UploadProductServlet" method="post" enctype="multipart/form-data">
                    <div class="form-group">
                        <label>Product Name</label>
                        <input type="text" name="productName" placeholder="e.g. Organic Tomatoes" required>
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <select name="category" required>
                            <option value="" disabled selected>Select Category</option>
                            <option value="Vegetables">Vegetables</option>
                            <option value="Fruits">Fruits</option>
                            <option value="Grains">Grains</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Price (per Unit)</label>
                        <input type="number" name="price" step="0.01" placeholder="e.g. 40.00" required>
                    </div>
                    <div class="form-group">
                        <label>Quantity</label>
                        <input type="text" name="quantity" placeholder="e.g. 50 KG" required>
                    </div>
                    <div class="form-group">
                        <label>Location (Pickup Point)</label>
                        <input type="text" name="location" placeholder="e.g. Jalgaon, Maharashtra" required>
                    </div>
                    <div class="form-group">
                        <label>Description</label>
                        <textarea name="description" rows="3" placeholder="Describe your harvest..."></textarea>
                    </div>
                    <div class="form-group">
                        <label>Product Image</label>
                        <input type="file" name="productImage" accept="image/*" required>
                    </div>
                    <button type="submit" class="submit-btn">Publish Product</button>
                </form>
            </div>
        </div>
    </section>

  

  
    <footer class="fancy-footer">

    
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