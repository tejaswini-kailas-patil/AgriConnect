<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

     <header class="navbar">
        <div class="container">
           <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="about.jsp" >About Us</a></li>
                    <li><a href="features.jsp" class="active">Features</a></li> 
                    <li><a href="contact.jsp">Contact</a></li> 
                    <li><a href="MarketPlace.jsp" class="btn-outline">Marketplace</a></li>   
                    <li><a href="register.jsp" class="btn-filled">Register</a></li>  
                </ul>
            </nav>
        </div>
    </header>
     <section class="features-section">
        <div class="container">
            <h2 class="section-title">Key Features</h2>
            <div class="feature-grid">
                
                <div class="f-card">
                    <div class="f-image f-img-1"></div>
                    <div class="f-body">
                        <h3>Direct Sales</h3>
                        <p>Skip the middleman and sell directly to consumers at better rates.</p>
                    </div>
                </div>

                <div class="f-card">
                    <div class="f-image f-img-2"></div>
                    <div class="f-body">
                        <h3>Fair Pricing</h3>
                        <p>Dynamic pricing models that benefit both the farmer and the buyer.</p>
                    </div>
                </div>

                <div class="f-card">
                    <div class="f-image f-img-3"></div>
                    <div class="f-body">
                        <h3>Easy to Use</h3>
                        <p>A simple and user-friendly interface designed for everyone, from farmers to buyers.</p>
                    </div>
                </div>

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