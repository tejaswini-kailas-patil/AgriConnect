<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("userRole") == null || !"buyer".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String buyerName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buyer Dashboard | AgriConnect</title>
    
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root { 
            --primary: #2e7d32; 
            --accent: #fdd835; 
            --white: #ffffff; 
            --glass: rgba(255, 255, 255, 0.15);
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #f4f9f4;
            color: #333;
        }

        /* --- Hero Section with Fresh Market Image --- */
        .hero-section {
            height: 500px;
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
                        url('https://images.unsplash.com/photo-1488459716781-31db52582fe9?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80'); 
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            padding-top: 80px;
        }

        .hero-content h1 { font-size: 3.5rem; font-weight: 800; margin-bottom: 10px; }
        .hero-content p { font-size: 1.2rem; opacity: 0.9; margin-bottom: 30px; max-width: 700px; margin-left: auto; margin-right: auto; }
        
        .badge-status {
            background: var(--accent);
            color: #1b5e20;
            padding: 5px 20px;
            border-radius: 50px;
            font-weight: 800;
            font-size: 0.9rem;
            text-transform: uppercase;
        }

        /* --- Dashboard Grid --- */
        .dashboard-container {
            max-width: 1200px;
            margin: -80px auto 60px;
            padding: 0 20px;
            position: relative;
            z-index: 10;
        }

        .action-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            padding: 40px 30px;
            border-radius: 30px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            transition: 0.4s ease;
            text-decoration: none;
            color: #333;
        }

        .glass-card:hover {
            transform: translateY(-15px);
            background: var(--white);
            box-shadow: 0 30px 60px rgba(46, 125, 50, 0.15);
        }

        .icon-box {
            width: 80px;
            height: 80px;
            background: #e1f5fe;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2.2rem;
            color: #0288d1; /* Blue for Buyer Actions */
            transition: 0.3s;
        }

        .glass-card:hover .icon-box {
            background: #0288d1;
            color: white;
            transform: rotate(-10deg);
        }

        /* Farmer Theme matching for Farmer actions within Buyer Dashboard */
        .farmer-icon { color: var(--primary); background: #e8f5e9; }
        .glass-card:hover .farmer-icon { background: var(--primary); color: white; }

        .glass-card h3 { font-size: 1.5rem; margin-bottom: 15px; color: #333; }
        .glass-card p { font-size: 0.95rem; color: #666; line-height: 1.6; }

        /* --- Call to Action Section --- */
        .cta-section {
            background: var(--white);
            border-radius: 30px;
            padding: 40px;
            margin-top: 50px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border-left: 8px solid var(--accent);
        }

        .cta-text h2 { color: var(--primary); font-size: 2rem; margin-bottom: 10px; }
        .btn-main {
            background: var(--primary);
            color: white;
            padding: 15px 40px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 700;
            transition: 0.3s;
            box-shadow: 0 10px 20px rgba(46, 125, 50, 0.2);
        }
        .btn-main:hover { background: #1b5e20; transform: scale(1.05); }

        @media (max-width: 992px) {
            .action-grid { grid-template-columns: 1fr; }
            .cta-section { flex-direction: column; text-align: center; gap: 20px; }
        }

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

    <section class="hero-section">
        <div class="hero-content">
            <span class="badge-status">Premium Buyer</span>
            <h1>Welcome back, <%= buyerName %>!</h1>
            <p>Fresh from the farm to your doorstep. Support your local farmers and enjoy healthy living.</p>
            <a href="viewProducts.jsp" class="btn-main" style="background: var(--accent); color: #1b5e20;">
               <i class="fas fa-search"></i> Browse Marketplace
            </a>
        </div>
    </section>
    <br>

    <div class="dashboard-container">
        <div class="action-grid">
            <a href="viewProducts.jsp" class="glass-card">
                <div class="icon-box"><i class="fas fa-shopping-basket"></i></div>
                <h3>Shop Fresh</h3>
                <p>Explore seasonal fruits, fresh vegetables, and organic grains directly from the source.</p>
            </a>

            <a href="MyOrder.jsp" class="glass-card">
                <div class="icon-box"><i class="fas fa-box-open"></i></div>
                <h3>My Orders</h3>
                <p>Track your current deliveries, view order history, and manage your purchases.</p>
            </a>

            <a href="profile.jsp" class="glass-card">
                <div class="icon-box"><i class="fas fa-user-cog"></i></div>
                <h3>Settings</h3>
                <p>Update your delivery addresses, contact details, and account preferences.</p>
            </a>
        </div>

        <div class="cta-section">
            <div class="cta-text">
                <h2>Healthy Eating Starts Here</h2>
                <p>Did you know? Products on AgriConnect are on average 48 hours fresher than retail stores.</p>
            </div>
            <a href="viewProducts.jsp" class="btn-main">Start Shopping</a>
        </div>
    </div>

   

  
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