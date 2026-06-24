<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AgriConnect | Connecting Farmers & Buyers</title>
	<link rel="stylesheet" href="css/style.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body> 

    <header class="navbar">
        <div class="container">
           <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="index.jsp" class="active">Home</a></li>
                    <li><a href="about.jsp">About Us</a></li>
                    <li><a href="features.jsp">Features</a></li> 
                    <li><a href="contact.jsp">Contact</a></li> 
                    <li><a href="MarketPlace.jsp" class="btn-outline">Marketplace</a></li>   
                    <li><a href="register.jsp" class="btn-filled">Register</a></li>  
                </ul>
            </nav>
        </div>
    </header>
 
<section class="hero-section">
        <div class="hero-overlay"></div> 
        <div class="hero-content">
            <div class="hero-badge">   
                <i class="fas fa-check-circle"></i> India's Most Trusted Agri-Marketplace
            </div>
            
            <h1>Freshness from <span class="text-highlight">Farm</span>,<br> Straight to your <span class="text-highlight">Home</span></h1>
            
            <p>Empowering 5000+ Farmers with a direct digital platform. 
               Whether you want to sell your harvest or buy fresh organic produce, 
               AgriConnect is your one-stop solution.</p>
            
            <div class="hero-btns">
                <a href="MarketPlace.jsp" class="cta-button shop-btn">
                    Shop Fresh Produce <i class="fas fa-shopping-basket"></i>
                </a>
                <a href="register.jsp" class="cta-button sell-btn">
                    Join as a Farmer <i class="fas fa-tractor"></i>
                </a>
            </div>

            <div class="hero-trust">
                <span><i class="fas fa-leaf"></i> 100% Organic</span>
                <span><i class="fas fa-hand-holding-usd"></i> Fair Trade</span>
                <span><i class="fas fa-truck"></i> Fast Delivery</span>
            </div>
         </div>
    </section>

    <section class="purpose-section">
        <div class="container">
            <h2 class="section-title">Our Purpose</h2>
            <div class="purpose-grid">
                <div class="purpose-card">
                    <div class="p-icon"><i class="fas fa-leaf"></i></div>
                    <h3>True Value</h3>
                    <p>Ensuring every farmer gets the real market price without losing money to middlemen.</p>
                </div>
                <div class="purpose-card">
                    <div class="p-icon"><i class="fas fa-shield-alt"></i></div>
                    <h3>Build Trust</h3>
                    <p>Creating a transparent platform where quality meets honesty in every transaction.</p>
                </div>
                <div class="purpose-card">
                    <div class="p-icon"><i class="fas fa-globe-asia"></i></div>
                    <h3>Digital Reach</h3>
                    <p>Taking local agriculture to a national level through our easy-to-use digital tools.</p>
                </div>
            </div>
        </div>
    </section>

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
    
    
    

    
    
    <section class="contact-container">
        <div class="container">
            <h2 class="section-title">Get in Touch</h2>
            
            <div class="contact-wrapper">
                <div class="contact-info">
                    <h3>Contact Information</h3>
                    <p style="margin-bottom: 30px;">Have questions or feedback? We'd love to hear from you!</p>
                    
                    <div class="info-item">
                        <i class="fas fa-phone-alt"></i>
                        <span>+91 98765 43210</span>
                    </div>
                    <div class="info-item">
                        <i class="fas fa-envelope"></i>
                        <span>support@agriconnect.com</span>
                    </div>
                    <div class="info-item">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>Maharashtra, India</span>
                    </div>

                    <div class="s-icons" style="margin-top: 50px;">
                        <a href="#"><i class="fab fa-facebook" style="color: white; margin-right: 15px;"></i></a>
                        <a href="#"><i class="fab fa-instagram" style="color: white; margin-right: 15px;"></i></a>
                        <a href="#"><i class="fab fa-linkedin" style="color: white;"></i></a>
                    </div>
                </div>

                <div class="contact-form">
                    <h3>Send us a Feedback</h3>
                    <form action="mailto:support@agriconnect.com" method="post" enctype="text/plain">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="Name" placeholder="Enter your name" required>
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email" name="Email" placeholder="Enter your email" required>
                        </div>
                        <div class="form-group">
                            <label>Subject</label>
                            <input type="text" name="Subject" placeholder="Feedback/Inquiry">
                        </div>
                        <div class="form-group">
                            <label>Your Message / Feedback</label>
                            <textarea name="Message" rows="5" placeholder="Write your feedback here..." required></textarea>
                        </div>
                        <button type="submit" class="submit-btn">Send Message <i class="fas fa-paper-plane"></i></button>
                    </form>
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
                    <a href="https://www.youtube.com/" class="social-icon"><i class="fab fa-twitter"></i></a>
                    <a href="https://www.instragram.com/" class="social-icon"><i class="fab fa-instagram"></i></a>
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