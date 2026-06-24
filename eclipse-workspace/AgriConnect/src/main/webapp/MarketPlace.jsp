<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String role = (session.getAttribute("userRole") != null) ? (String) session.getAttribute("userRole") : "guest";
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Marketplace | AgriConnect</title>
    
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        /* --- Modern Marketplace Theme (Matches Register/Login) --- */
        body { background: #f4f9f4; }
        
        .market-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 100px 20px 50px;
            /* ग्रे ऐवजी फ्रेश नॅचरल ग्रेडियंट */
            background: linear-gradient(135deg, rgba(46, 125, 50, 0.1) 0%, rgba(253, 216, 53, 0.1) 100%);
                background: url('image/market.jpeg') center/cover no-repeat fixed; /* तुझी इमेज */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            position: relative;
        }

        /* इमेजवर हलका हिरवा आणि गडद ओव्हरले जेणेकरून कार्ड्स उठून दिसतील */
        .market-wrapper::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(to bottom, rgba(0,0,0,0.5), rgba(27, 94, 32, 0.4));
            z-index: 1;
        }

        .container-box {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 1000px;
            text-align: center;
        }

        .welcome-text {
            color: white;
            margin-bottom: 40px;
            animation: fadeIn 1s ease;
        }
        .welcome-text h1 { font-size: 3rem; font-weight: 800; }
        .welcome-text span { color: var(--accent); }

        /* Glass Cards Grid */
        .market-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }

        .glass-selection-card {
            background: rgba(255, 255, 255, 0.15); /* Glass Effect */
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 30px;
            padding: 50px 30px;
            color: white;
            transition: all 0.4s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        }

        .glass-selection-card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.25);
            border-color: var(--accent);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .icon-circle {
            width: 90px;
            height: 90px;
            background: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin-bottom: 25px;
            color: var(--primary);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        .buyer-icon { color: #0288d1; } /* Blue for Buyer */
        .farmer-icon { color: var(--primary); } /* Green for Farmer */

        .glass-selection-card h2 {
            font-size: 1.8rem;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .glass-selection-card p {
            font-size: 1rem;
            line-height: 1.6;
            margin-bottom: 30px;
            opacity: 0.9;
        }

        /* Buttons matching Register Theme */
        .action-btn {
            width: 100%;
            padding: 15px;
            border-radius: 15px;
            text-decoration: none;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
            text-align: center;
        }

        .btn-buy {
            background: var(--accent);
            color: var(--primary-dark);
        }

        .btn-sell {
            background: var(--primary);
            color: white;
        }

        .action-btn:hover {
            transform: scale(1.05);
            filter: brightness(1.1);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .market-grid { grid-template-columns: 1fr; }
            .welcome-text h1 { font-size: 2.2rem; }
        }
    </style>
</head>
<body>


     <header class="navbar">
        <div class="container"><h2 class="footer-logo">Agri<span>Connect</span></h2>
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

    <div class="market-wrapper">
        <div class="container-box">
            
            <div class="welcome-text">
                <p style="font-size: 1.2rem; margin-top: 10px; opacity: 0.9;">Choose how you want to interact with the market today.</p>
            </div>

            <div class="market-grid">
                <div class="glass-selection-card">
                    <div class="icon-circle">
                        <i class="fas fa-shopping-basket buyer-icon"></i>
                    </div>
                    <h2>I am a Buyer</h2>
                    <p>I want to explore and purchase fresh, organic produce directly from local farms.</p>
                    <a href="buyer_dashboard.jsp" class="action-btn btn-buy">Go to Shop <i class="fas fa-arrow-right"></i></a>
                </div>

                <div class="glass-selection-card">
                    <div class="icon-circle">
                        <i class="fas fa-tractor farmer-icon"></i>
                    </div>
                    <h2>I am a Farmer</h2>
                    <p>I want to list my harvest and connect with buyers to sell my products at fair prices.</p>
                    <a href="farmer_dashboard.jsp" class="action-btn btn-sell">Manage Store <i class="fas fa-store"></i></a>
                </div>
            </div>

        </div>
    </div>

</body>
</html>