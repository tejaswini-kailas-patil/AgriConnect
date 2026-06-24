<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("userRole") == null || !"buyer".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String productId = request.getParameter("id");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Checkout | AgriConnect</title>
        
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { 
            --primary-green: #2e7d32; 
            --harvest-gold: #fbc02d; 
            --white: #ffffff; 
            --light-bg: #f4f7f6; 
            --dark-footer: #1b3022; 
            --shadow: 0 10px 30px rgba(0,0,0,0.08);
        }

        body { 
            margin: 0; 
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif; 
            background-color: var(--light-bg); 
            display: flex; 
            flex-direction: column; 
            min-height: 100vh; 
        }

        .container { max-width: 1100px; margin: 0 auto; padding: 0 20px; }


        /* --- Checkout Layout --- */
        .checkout-section { padding: 120px 0 60px; flex: 1; }
        .checkout-grid { 
            display: grid; 
            grid-template-columns: 1.2fr 1.8fr; 
            gap: 30px; 
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        .card { 
            background: var(--white); 
            padding: 35px; 
            border-radius: 20px; 
            box-shadow: var(--shadow); 
            border: 1px solid rgba(0,0,0,0.02);
        }

        .card h2 { 
            color: var(--primary-green); 
            margin-bottom: 25px; 
            font-size: 1.5rem; 
            display: flex; 
            align-items: center; 
            gap: 12px;
        }

        /* --- Product Details --- */
        .prod-display { text-align: center; border-bottom: 1px solid #eee; padding-bottom: 20px; margin-bottom: 20px; }
        .prod-display img { width: 100%; max-height: 250px; object-fit: cover; border-radius: 15px; margin-bottom: 15px; }
        .price-badge { 
            display: inline-block; 
            background: #e8f5e9; 
            color: var(--primary-green); 
            padding: 8px 20px; 
            border-radius: 30px; 
            font-weight: 800; 
            font-size: 1.3rem; 
        }

        /* --- Form Styling --- */
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #444; font-size: 0.95rem; }
        
        .form-control { 
            width: 100%; 
            padding: 14px 18px; 
            border: 2px solid #edf2f0; 
            border-radius: 12px; 
            font-size: 1rem; 
            transition: 0.3s; 
            box-sizing: border-box; 
            background: #f9fbfb;
        }

        .form-control:focus { 
            border-color: var(--primary-green); 
            outline: none; 
            background: #fff; 
            box-shadow: 0 0 0 4px rgba(46, 125, 50, 0.1);
        }

        .total-box {
            background: var(--dark-footer);
            color: white;
            padding: 20px;
            border-radius: 12px;
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* --- Buttons --- */
        .confirm-btn { 
            background: var(--primary-green); 
            color: white; 
            border: none; 
            width: 100%; 
            padding: 18px; 
            border-radius: 12px; 
            font-size: 1.1rem; 
            font-weight: 800; 
            cursor: pointer; 
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); 
            margin-top: 15px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        .confirm-btn:hover { 
            transform: translateY(-3px); 
            box-shadow: 0 10px 20px rgba(46, 125, 50, 0.3); 
            background: #1b5e20;
        }

        .confirm-btn:active { transform: scale(0.97); }

        @media (max-width: 850px) { .checkout-grid { grid-template-columns: 1fr; } }
 </style>
</head>
<body>

    <header class="navbar scrolled">
        <div class="container">
            <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="buyer_dashboard.jsp" class="active">Home</a></li>
                    <li><a href="viewProducts.jsp">Market</a></li>
                    <li><a href="MyOrder.jsp" >My Orders</a></li>
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <section class="checkout-section">
        <div class="container">
            <div class="checkout-grid">
                
                <%
                    double unitPrice = 0;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                        String sql = "SELECT * FROM products WHERE id = ?";
                        PreparedStatement pstmt = conn.prepareStatement(sql);
                        pstmt.setString(1, productId);
                        ResultSet rs = pstmt.executeQuery();

                        if(rs.next()) {
                            unitPrice = rs.getDouble("price");
                %>
                <div class="card">
                    <h2><i class="fas fa-shopping-basket"></i> Product</h2>
                    <div class="prod-display">
                        <img src="uploads/<%= rs.getString("image_path") %>" alt="Product">
                        <h3><%= rs.getString("product_name") %></h3>
                        <div class="price-badge">₹<span id="unitPrice"><%= unitPrice %></span> /kg</div>
                    </div>
                    <p style="color:#666; font-size: 0.95rem;"><i class="fas fa-info-circle"></i> <%= rs.getString("description") %></p>
                    <p style="color:var(--primary-green); font-weight:700;"><i class="fas fa-truck-fast"></i> Ships from <%= rs.getString("location") %></p>
                </div>

                <div class="card">
                    <h2><i class="fas fa-location-arrow"></i> Delivery Info</h2>
                    <form action="PlaceOrderServlet" method="post" id="checkoutForm">
                        <input type="hidden" name="productId" value="<%= productId %>">
                        <input type="hidden" name="farmerId" value="<%= rs.getInt("farmer_id") %>">

                        <div class="form-group">
                            <label>Quantity Needed (Numeric only, e.g., 5)</label>
                            <input type="number" name="orderQuantity" id="orderQty" class="form-control" placeholder="How many KGs?" required min="1" oninput="calculateTotal()">
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <input type="tel" name="contact" class="form-control" placeholder="10-digit mobile number" required pattern="[0-9]{10}">
                        </div>

                        <div class="form-group">
                            <label>Full Delivery Address</label>
                            <textarea name="address" class="form-control" style="height:100px" placeholder="Enter your complete address..." required></textarea>
                        </div>

                        <div class="total-box">
                            <span style="font-weight: 600; opacity: 0.9;">Estimated Total:</span>
                            <span style="font-size: 1.4rem; font-weight: 800; color: var(--harvest-gold);" id="totalDisplay">₹0.00</span>
                        </div>

                        <button type="submit" class="confirm-btn" id="submitBtn">
                            <i class="fas fa-lock"></i> PLACE ORDER NOW
                        </button>
                    </form>
                </div>
                <%
                        }
                        conn.close();
                    } catch(Exception e) { out.println("<div class='card'>Error: " + e.getMessage() + "</div>"); }
                %>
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

    <script>
        // --- Live Price Calculation ---
        function calculateTotal() {
            const qty = document.getElementById('orderQty').value;
            const price = parseFloat(document.getElementById('unitPrice').innerText);
            const display = document.getElementById('totalDisplay');
            
            if(qty > 0) {
                const total = qty * price;
                display.innerText = "₹" + total.toLocaleString('en-IN', {minimumFractionDigits: 2});
            } else {
                display.innerText = "₹0.00";
            }
        }

        // --- Button Animation on Click ---
        document.getElementById('checkoutForm').onsubmit = function() {
            const btn = document.getElementById('submitBtn');
            btn.style.pointerEvents = 'none';
            btn.style.opacity = '0.7';
            btn.innerHTML = '<i class="fas fa-circle-notch fa-spin"></i> PROCESSING...';
        };
    </script>

</body>
</html>