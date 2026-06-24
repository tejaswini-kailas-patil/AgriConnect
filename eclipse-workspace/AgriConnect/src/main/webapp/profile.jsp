<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("userRole") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer userId = (Integer) session.getAttribute("userId");
    String userRole = (String) session.getAttribute("userRole");
    
    // डॅशबोर्ड लिंक ठरवण्यासाठी
    String dashboardLink = "farmer_dashboard.jsp";
    if("buyer".equals(userRole)) {
        dashboardLink = "buyer_dashboard.jsp";
    }
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | AgriConnect</title>
    
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        /* --- Profile Specific Modern Styles --- */
        body { background: #f4f9f4; }
        
        .profile-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 120px 20px 60px;
            background: linear-gradient(135deg, rgba(46, 125, 50, 0.05) 0%, rgba(253, 216, 53, 0.05) 100%);
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 30px;
            display: grid;
            grid-template-columns: 0.8fr 1.2fr;
            max-width: 950px;
            width: 100%;
            overflow: hidden;
            box-shadow: 0 25px 50px rgba(0,0,0,0.1);
        }

        /* Left Side Panel (Matches Login/Register Theme) */
        .side-panel {
            background: var(--primary);
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('css/image/MarketPlace.jpg');
            background-size: cover;
            background-position: center;
            padding: 60px 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            text-align: center;
        }

        .side-panel i.main-icon { font-size: 4.5rem; color: var(--accent); margin-bottom: 20px; }
        .side-panel h2 { font-size: 2.2rem; font-weight: 800; }
        .side-panel .role-badge {
            display: inline-block;
            background: var(--accent);
            color: var(--primary-dark);
            padding: 6px 20px;
            border-radius: 20px;
            font-weight: 800;
            font-size: 0.8rem;
            text-transform: uppercase;
            margin-top: 15px;
            letter-spacing: 1px;
        }

        /* Form Area */
        .form-area { padding: 50px 60px; background: white; }
        .form-area h3 { font-size: 2rem; color: var(--primary); margin-bottom: 10px; font-weight: 800; }
        .form-area p.lead { color: #777; margin-bottom: 30px; }

        .input-group { position: relative; margin-bottom: 20px; }
        .input-group label { display: block; font-weight: 700; font-size: 0.85rem; margin-bottom: 8px; color: #444; }
        .input-group i { position: absolute; left: 15px; top: 40px; color: var(--primary); z-index: 5; }
        
        .input-group input {
            width: 100%; padding: 14px 15px 14px 45px; border: 2px solid #f0f0f0;
            border-radius: 12px; transition: 0.3s; font-size: 1rem; outline: none;
            box-sizing: border-box;
        }
        .input-group input:focus { border-color: var(--primary); background: #f9fff9; }

        .save-btn {
            width: 100%; padding: 16px; background: var(--primary);
            color: white; border: none; border-radius: 15px;
            font-size: 1.1rem; font-weight: 800; cursor: pointer;
            margin-top: 10px; transition: 0.3s;
            box-shadow: 0 10px 20px rgba(46, 125, 50, 0.2);
        }
        .save-btn:hover { background: var(--primary-dark); transform: translateY(-3px); }

        /* Logout Section */
        .logout-box {
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #eee;
            text-align: center;
        }
        .logout-btn {
            display: inline-block;
            color: #dc2626;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.95rem;
            transition: 0.3s;
        }
        .logout-btn:hover { color: #b91c1c; text-decoration: underline; }

        .alert-success {
            background: #ecfdf5; color: #059669; padding: 12px; border-radius: 10px; 
            margin-bottom: 25px; text-align: center; font-size: 0.9rem; border: 1px solid #a7f3d0;
        }

        @media (max-width: 850px) {
            .glass-card { grid-template-columns: 1fr; }
            .side-panel { padding: 40px 20px; }
            .form-area { padding: 40px 25px; }
        }
    </style>
</head>
<body>

    <header class="navbar">
        <div class="container">
            <a href="<%= dashboardLink %>" class="logo">Agri<span>Connect</span></a>
            <nav class="nav-links">
                <ul>
                    <li><a href="<%= dashboardLink %>">Dashboard</a></li>
                    <li><a href="MarketPlace.jsp">Marketplace</a></li>
                    <li><a href="profile.jsp" class="active" style="color:var(--accent) !important;"><i class="fas fa-user-circle"></i> Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="profile-wrapper">
        <div class="glass-card">
            <div class="side-panel">
                <i class="fas fa-id-card main-icon"></i>
                <h2>Account Profile</h2>
                <p>Keep your information up to date to ensure seamless transactions and communication.</p>
                <div class="role-badge"><%= userRole %></div>
            </div>

            <div class="form-area">
                <h3>My Details</h3>
                <p class="lead">View or update your account information.</p>

                <% if(request.getParameter("status") != null) { %>
                    <div class="alert-success">
                        <i class="fas fa-check-circle"></i> Profile updated successfully!
                    </div>
                <% } %>

                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                        PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM users WHERE id = ?");
                        pstmt.setInt(1, userId);
                        ResultSet rs = pstmt.executeQuery();

                        if(rs.next()) {
                %>
                <form action="UpdateProfileServlet" method="post">
                    <div class="input-group">
                        <label>Full Name</label>
                        <i class="fas fa-user"></i>
                        <input type="text" name="fullname" value="<%= rs.getString("fullname") %>" required>
                    </div>

                    <div class="input-group">
                        <label>Email Address</label>
                        <i class="fas fa-envelope"></i>
                        <input type="email" name="email" value="<%= rs.getString("email") %>" required>
                    </div>

                    <div class="input-group">
                        <label>Password</label>
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" value="<%= rs.getString("password") %>" required>
                    </div>

                    <button type="submit" class="save-btn">Save Changes</button>
                </form>

                <div class="logout-box">
                    <a href="logout.jsp" class="logout-btn">
                        <i class="fas fa-sign-out-alt"></i> Logout from AgriConnect
                    </a>
                </div>
                <%
                        }
                        conn.close();
                    } catch(Exception e) { 
                        out.print("<p style='color:red;'>Error: " + e.getMessage() + "</p>"); 
                    }
                %>
            </div>
        </div>
    </div>

</body>
</html>