<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us | AgriConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

</head>
<body>

     <header class="navbar">
        <div class="container">
            <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="index.jsp" >Home</a></li>
                    <li><a href="about.jsp">About Us</a></li>
                    <li><a href="features.jsp">Features</a></li> 
                    <li><a href="contact.jsp" class="active">Contact</a></li> 
                    <li><a href="MarketPlace.jsp" class="btn-outline">Marketplace</a></li>   
                    <li><a href="register.jsp" class="btn-filled">Register</a></li>  
                </ul>
            </nav>
        </div>
    </header>

       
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