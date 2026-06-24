<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | AgriConnect - Welcome Back</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Login Specific Modern Styles */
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
            max-width: 900px; /* Login साठी थोडं लहान कार्ड छान दिसतं */
            width: 100%;
            overflow: hidden;
            box-shadow: 0 25px 50px rgba(0,0,0,0.08);
        }

        /* Left Side Panel (Matches Register) */
        .side-panel {
            background: var(--primary);
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('image/fair-price.jpg');
            background-size: cover;
            background-position: center;
            padding: 60px 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            text-align: center;
        }

        .side-panel i.main-icon { font-size: 4rem; color: var(--accent); margin-bottom: 20px; }
        .side-panel h2 { font-size: 2.2rem; font-weight: 800; }
        .side-panel p { opacity: 0.9; font-size: 1rem; margin-top: 15px; line-height: 1.6; }

        /* Form Area */
        .form-area { padding: 60px; background: white; }
        .form-area h3 { font-size: 2rem; color: var(--primary); margin-bottom: 10px; font-weight: 800; }
        .form-area p.lead { color: #777; margin-bottom: 35px; }

        .input-group { position: relative; margin-bottom: 25px; }
        .input-group label { display: block; font-weight: 700; font-size: 0.85rem; margin-bottom: 8px; color: #444; }
        .input-group i { position: absolute; left: 15px; top: 40px; color: var(--primary); }
        
        .input-group input {
            width: 100%; padding: 14px 15px 14px 45px; border: 2px solid #f0f0f0;
            border-radius: 12px; transition: 0.3s; font-size: 1rem; outline: none;
        }
        .input-group input:focus { border-color: var(--primary); background: #f9fff9; }

        .submit-btn {
            width: 100%; padding: 16px; background: var(--primary);
            color: white; border: none; border-radius: 15px;
            font-size: 1.1rem; font-weight: 800; cursor: pointer;
            margin-top: 10px; transition: 0.3s;
            box-shadow: 0 10px 20px rgba(46, 125, 50, 0.2);
        }
        .submit-btn:hover { background: var(--primary-dark); transform: translateY(-3px); box-shadow: 0 15px 30px rgba(46, 125, 50, 0.3); }

        .footer-text { text-align: center; margin-top: 30px; color: #888; font-weight: 500; }
        .footer-text a { color: var(--primary); font-weight: 700; text-decoration: none; }

        .error-alert {
            background: #fee2e2; color: #dc2626; padding: 12px; border-radius: 10px; 
            margin-bottom: 25px; text-align: center; font-size: 0.9rem; border: 1px solid #fecaca;
        }

        @media (max-width: 768px) {
            .glass-card { grid-template-columns: 1fr; }
            .side-panel { display: none; }
            .form-area { padding: 40px 25px; }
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
                <i class="fas fa-user-circle main-icon"></i>
                <h2>Welcome Back!</h2>
                <p>Login to manage your listings, track orders, and stay connected with the farming community.</p>
            </div>

            <div class="form-area">
                <h3>Login</h3>
                <p class="lead">Great to see you again.</p>

                <% if("invalid".equals(request.getParameter("error"))) { %>
                    <div class="error-alert">
                        <i class="fas fa-exclamation-triangle"></i> Invalid Email or Password!
                    </div>
                <% } %>

                <form action="LoginServlet" method="post">
                    <div class="input-group">
                        <label>Email Address</label>
                        <i class="fas fa-envelope"></i>
                        <input type="email" name="email" placeholder="Enter your email" required>
                    </div>

                    <div class="input-group">
                        <label>Password</label>
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" placeholder="••••••••" required>
                    </div>

                    <button type="submit" class="submit-btn">Login to Account</button>
                    
                    <p class="footer-text">
                        New to AgriConnect? <a href="register.jsp">Create Account</a>
                    </p>
                </form>
            </div>
        </div>
    </div>

</body>
</html>