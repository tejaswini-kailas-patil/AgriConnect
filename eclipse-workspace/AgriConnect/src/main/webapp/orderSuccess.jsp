<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed | AgriConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-green: #2e7d32;
            --deep-green: #1b3022;
            --harvest-gold: #fbc02d;
            --white: #ffffff;
            --light-bg: #f8f9fa;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background-color: var(--light-bg);
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            overflow: hidden; /* To prevent scrollbars during confetti animation */
        }

        /* --- Success Card Design --- */
        .success-card {
            background: var(--white);
            padding: 50px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 450px;
            width: 90%;
            z-index: 10;
            position: relative;
            animation: slideIn 0.7s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* --- Checkmark Animation --- */
        .icon-box {
            width: 100px;
            height: 100px;
            background: #e8f5e9;
            color: var(--primary-green);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 3.5rem;
            animation: popIn 0.8s ease;
        }

        @keyframes popIn {
            0% { transform: scale(0.5); opacity: 0; }
            70% { transform: scale(1.1); }
            100% { transform: scale(1); opacity: 1; }
        }

        h1 {
            color: var(--deep-green);
            margin-bottom: 12px;
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        p {
            color: #555;
            line-height: 1.6;
            margin-bottom: 35px;
            font-size: 1.1rem;
        }

        /* --- Action Buttons --- */
        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .btn {
            padding: 15px 25px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background-color: var(--primary-green);
            color: white;
            box-shadow: 0 6px 15px rgba(46, 125, 50, 0.2);
            border: none;
        }

        .btn-primary:hover {
            background-color: #1b5e20;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(46, 125, 50, 0.3);
        }

        .btn-outline {
            border: 2.5px solid var(--primary-green);
            color: var(--primary-green);
            background-color: transparent;
        }

        .btn-outline:hover {
            background-color: #f1f8e9;
            transform: translateY(-2px);
        }

        /* --- Info Note --- */
        .note {
            font-size: 0.9rem;
            color: #999;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }

        .note i {
            color: var(--harvest-gold);
            margin-right: 5px;
        }

        /* --- Confetti Elements --- */
        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            top: -20px;
            z-index: 1;
            animation: fall 3.5s linear infinite;
        }

        @keyframes fall {
            to { transform: translateY(110vh) rotate(720deg); }
        }
    </style>
</head>
<body>

    <div class="success-card">
        <div class="icon-box">
            <i class="fas fa-check-circle"></i>
        </div>
        
        <h1>Order Confirmed!</h1>
        <p>Your order has been placed successfully. The farmer will review your request and contact you shortly for fulfillment.</p>
        
        <div class="btn-group">
            <a href="MyOrder.jsp" class="btn btn-primary">
                <i class="fas fa-list-check"></i> View My Orders
            </a>
            <a href="viewProducts.jsp" class="btn btn-outline">
                <i class="fas fa-shopping-basket"></i> Continue Shopping
            </a>
        </div>

        <div class="note">
            <i class="fas fa-info-circle"></i>
            A digital copy of your receipt has been saved to your account.
        </div>
    </div>

    <script>
        // Confetti effect for a celebratory feel
        const colors = ['#2e7d32', '#fbc02d', '#4caf50', '#81c784', '#ffeb3b'];
        for(let i=0; i < 25; i++) {
            let conf = document.createElement('div');
            conf.className = 'confetti';
            conf.style.left = Math.random() * 100 + '%';
            conf.style.animationDelay = (Math.random() * 3) + 's';
            conf.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
            conf.style.opacity = Math.random();
            document.body.appendChild(conf);
        }
    </script>

</body>
</html>