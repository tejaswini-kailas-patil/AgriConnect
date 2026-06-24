<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join AgriConnect | Digital Revolution</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Modern Registration Styles */
        body { background: #f4f9f4; }
        
        .auth-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 100px 20px;
            background: linear-gradient(135deg, rgba(46, 125, 50, 0.05) 0%, rgba(253, 216, 53, 0.05) 100%);
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 30px;
            display: grid;
            grid-template-columns: 0.8fr 1.2fr;
            max-width: 1100px;
            width: 100%;
            overflow: hidden;
            box-shadow: 0 25px 50px rgba(0,0,0,0.08);
        }

        /* Side Panel */
        .side-panel {
            background: var(--primary);
            background-image: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('image/fresh-veg.jpg');
            background-size: cover;
            background-position: center;
            padding: 60px 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .side-panel h2 { font-size: 2.5rem; font-weight: 800; line-height: 1.2; }
        .side-panel p { opacity: 0.9; font-size: 1.1rem; margin-top: 20px; }
        
        .feature-mini { margin-top: 40px; }
        .feature-mini div { display: flex; align-items: center; gap: 15px; margin-bottom: 20px; font-weight: 500; }
        .feature-mini i { color: var(--accent); font-size: 1.2rem; }

        /* Form Area */
        .form-area { padding: 50px 60px; background: white; }
        .form-area h3 { font-size: 2rem; color: var(--primary); margin-bottom: 10px; font-weight: 800; }
        .form-area p.lead { color: #777; margin-bottom: 30px; }

        .input-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .full { grid-column: span 2; }

        .input-group { position: relative; }
        .input-group label { display: block; font-weight: 700; font-size: 0.85rem; margin-bottom: 8px; color: #444; }
        .input-group input {
            width: 100%; padding: 14px 15px; border: 2px solid #f0f0f0;
            border-radius: 12px; transition: 0.3s; font-size: 1rem; outline: none;
        }
        .input-group input:focus { border-color: var(--primary); background: #f9fff9; }

        /* Role Selection Styling (Innovative) */
        .role-selector { display: flex; gap: 15px; margin-top: 5px; }
        .role-option { flex: 1; position: relative; }
        .role-option input { position: absolute; opacity: 0; cursor: pointer; }
        .role-box {
            display: block; padding: 12px; border: 2px solid #f0f0f0;
            border-radius: 12px; text-align: center; cursor: pointer;
            font-weight: 700; transition: 0.3s; font-size: 0.9rem;
        }
        .role-option input:checked + .role-box {
            border-color: var(--primary); background: var(--primary); color: white;
            box-shadow: 0 5px 15px rgba(46, 125, 50, 0.2);
        }

        .submit-btn {
            width: 100%; padding: 16px; background: var(--primary);
            color: white; border: none; border-radius: 15px;
            font-size: 1.1rem; font-weight: 800; cursor: pointer;
            margin-top: 30px; transition: 0.3s;
            box-shadow: 0 10px 20px rgba(46, 125, 50, 0.2);
        }
        .submit-btn:hover { background: var(--primary-dark); transform: translateY(-3px); box-shadow: 0 15px 30px rgba(46, 125, 50, 0.3); }


        @media (max-width: 992px) {
            .glass-card { grid-template-columns: 1fr; border-radius: 20px; }
            .side-panel { display: none; }
            .form-area { padding: 40px 30px; }
        }
    </style>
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
                    <li><a href="contact.jsp">Contact</a></li> 
                    <li><a href="MarketPlace.jsp" class="btn-outline" >Marketplace</a></li>   
                    <li><a href="register.jsp" class="btn-filled" class="active">Register</a></li>  
                </ul>
            </nav>
        </div>
    </header>

    <div class="auth-wrapper">
        <div class="glass-card">
            <div class="side-panel">
                <div>
                    <h2>Start Your <br><span style="color:var(--accent)">Digital Farm</span> Journey</h2>
                    <p>Connecting the hands that grow with the hearts that value freshness.</p>
                </div>
                <div class="feature-mini">
                    <div><i class="fas fa-certificate"></i> Verified Community</div>
                    <div><i class="fas fa-shield-alt"></i> Secure Transactions</div>
                    <div><i class="fas fa-bolt"></i> Real-time Trading</div>
                </div>
            </div>

            <div class="form-area">
                <h3>Create Account</h3>
                <p class="lead">Join the ecosystem of fair agricultural trade.</p>

                <% if("exists".equals(request.getParameter("error"))) { %>
                    <div style="color:#d32f2f; background:#ffebee; padding:12px; border-radius:10px; margin-bottom:20px; text-align:center; font-size:0.9rem;">
                        <i class="fas fa-info-circle"></i> This email is already registered!
                    </div>
                <% } %>

                <form action="RegisterServlet" method="post">
                
                    <div class="input-grid">
                        <div class="input-group full">
                            <label>Full Name</label>
                            <input type="text" name="fullname" placeholder="Enter your full name" required>
                        </div>
                        <div class="input-group">
                            <label>Email Address</label>
                            <input type="email" name="email" placeholder="name@mail.com" required>
                        </div>
                        <div class="input-group">
                            <label>Mobile Number</label>
                            <input type="tel" name="mobile" placeholder="+91 XXXXX XXXXX" required>
                        </div>
                        <div class="input-group">
                            <label>Password</label>
                            <input type="password" name="password" placeholder="••••••••" required>
                        </div>
                        <div class="input-group">
                            <label>Register As</label>
                            <div class="role-selector">
                                <label class="role-option">
                                    <input type="radio" name="role" value="farmer" checked>
                                    <span class="role-box"><i class="fas fa-tractor"></i> Farmer</span>
                                </label>
                                <label class="role-option">
                                    <input type="radio" name="role" value="buyer">
                                    <span class="role-box"><i class="fas fa-shopping-bag"></i> Buyer</span>
                                </label>
                            </div>
                        </div>
                        <div class="input-group full">
                            <label>Location (City / District)</label>
                            <input type="text" name="Location" placeholder="e.g. Pune, Maharashtra" required>
                        </div>
                    </div>

                    <button type="submit" class="submit-btn">Create Free Account</button>
                    
                    <p class="footer-text">
                        Already a member? <a href="login.jsp">Sign In</a>
                    </p>
                </form>
            </div>
        </div>
    </div>

</body>
</html>

