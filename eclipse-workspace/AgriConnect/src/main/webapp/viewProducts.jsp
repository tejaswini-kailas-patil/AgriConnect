<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Premium Market | AgriConnect</title>
    
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-bold: #1b5e20;
            --primary-light: #2e7d32;
            --accent-gold: #fdd835;
            --white: #ffffff;
            --bg-soft: #f4f7f6;
            --text-dark: #1a1a1a;
            --shadow-bold: 0 20px 45px rgba(0,0,0,0.15);
        }

        /* --- Global Reset --- */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--bg-soft); color: var(--text-dark); overflow-x: hidden; }
        .container { max-width: 1250px; margin: 0 auto; padding: 0 20px; }



        /* --- Compact Hero Section --- */
        .filter-hero {
            padding: 40px 0 80px; 
            background: linear-gradient(135deg, var(--primary-bold) 0%, var(--primary-light) 100%);
            border-bottom-left-radius: 40px;
            border-bottom-right-radius: 40px;
            position: relative;
            text-align: center;
        }

        .hero-badge {
            background: rgba(253, 216, 253, 0.15);
            color: var(--accent-gold);
            padding: 5px 15px;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: inline-block;
            margin-bottom: 10px;
            border: 1px solid rgba(253, 216, 53, 0.3);
        }

        .premium-title {
            color: white;
            font-size: 2.2rem;
            font-weight: 900;
            line-height: 1.1;
        }
        .premium-title .highlight { color: var(--accent-gold); }
        .premium-title small { font-size: 1rem; font-weight: 400; opacity: 0.8; display: block; margin-top: 5px; }

        /* --- Filter Panel --- */
        .filter-panel {
            background: var(--white);
            padding: 15px;
            border-radius: 30px;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            max-width: 1100px;
            margin: 0 auto;
            position: absolute;
            bottom: -35px; 
            left: 50%;
            transform: translateX(-50%);
            width: 90%;
            z-index: 50;
            border: 4px solid var(--accent-gold);
        }

        .filter-item { 
            position: relative; 
            display: flex; 
            align-items: center; 
            flex: 1; 
            background: #f8f9fa;
            border-radius: 15px;
            padding: 5px 15px;
        }
        .filter-item i { color: var(--primary-bold); font-size: 1.1rem; margin-right: 10px; }
        .filter-item input, .filter-item select {
            width: 100%; border: none; outline: none; background: transparent; padding: 12px 5px;
            font-weight: 600; font-size: 0.95rem;
        }

        .btn-go {
            background: var(--primary-bold);
            color: var(--white);
            border: none;
            padding: 15px 35px;
            border-radius: 20px;
            font-weight: 800;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-go:hover { background: #000; transform: translateY(-3px); }

        /* --- Market Grid Section (Fixed 3 Cards per Row) --- */
        main.market-content {
            margin-top: 70px; 
            padding-bottom: 80px;
        }

        .market-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr); 
            gap: 30px;
        }

        /* --- Premium Cards Design --- */
        .card-bold {
            background: var(--white);
            border-radius: 25px;
            overflow: hidden;
            transition: 0.4s;
            border: 1px solid #eee;
            display: flex;
            flex-direction: column;
        }

        .card-bold:hover { 
            transform: translateY(-10px); 
            box-shadow: var(--shadow-bold); 
            border-color: var(--accent-gold); 
        }

        .img-area { height: 200px; position: relative; }
        .img-area img { width: 100%; height: 100%; object-fit: cover; }
        
        .price-badge {
            position: absolute; top: 15px; right: 15px;
            background: var(--accent-gold); color: #000;
            padding: 6px 12px; border-radius: 12px; font-weight: 900; font-size: 1.1rem;
        }

        .card-body { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; }
        .p-cat { color: var(--primary-bold); font-weight: 800; font-size: 0.75rem; text-transform: uppercase; }
        .p-name { font-size: 1.4rem; margin: 8px 0; font-weight: 900; color: #111; }
        
        .p-meta { font-size: 0.85rem; color: #666; margin-bottom: 20px; }
        .p-meta div { display: flex; align-items: center; gap: 8px; margin-bottom: 5px; }
        .p-meta i { color: var(--accent-gold); width: 18px; }

        .btn-buy {
            display: flex; align-items: center; justify-content: center; gap: 10px;
            background: var(--primary-bold); color: var(--white);
            text-decoration: none; padding: 15px; border-radius: 15px;
            font-weight: 800; transition: 0.3s;
            margin-top: auto; /* Ensures button stays at bottom */
        }
        .btn-buy:hover { background: var(--accent-gold); color: #000; }

        /* Responsive Fixes */
        @media (max-width: 1024px) {
            .market-grid { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 768px) {
            .filter-panel { flex-direction: column; bottom: -180px; border-radius: 20px; }
            main.market-content { margin-top: 200px; }
            .market-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <header class="navbar scrolled">
        <div class="container">
           <h2 class="footer-logo">Agri<span>Connect</span></h2>
            <nav class="nav-links">
                <ul>
                    <li><a href="buyer_dashboard.jsp">Home</a></li>
                    <li><a href="viewProducts.jsp" class="active">Market</a></li>
                    <li><a href="MyOrder.jsp">My Orders</a></li>
                    <li><a href="profile.jsp" class="btn-outline">Profile</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <section class="filter-hero">
        <div class="container">
            <div class="hero-text-wrapper">
                <span class="hero-badge"><i class="fas fa-leaf"></i> Fresh & Direct</span>
                <h1 class="premium-title">
                    The <span class="highlight">Purest Harvest</span>
                    <small>Directly from local farms</small>
                </h1>
            </div>
            
            <form action="Market.jsp" method="get" class="filter-panel">
                <div class="filter-item">
                    <i class="fas fa-search"></i>
                    <input type="text" name="search" id="liveSearch" placeholder="Search produce..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                </div>
                
                <div class="filter-item">
                    <i class="fas fa-tags"></i>
                    <select name="category" id="catFilter">
                        <option value="">Categories</option>
                        <option value="Vegetables" <%= "Vegetables".equals(request.getParameter("category")) ? "selected" : "" %>>Vegetables</option>
                        <option value="Fruits" <%= "Fruits".equals(request.getParameter("category")) ? "selected" : "" %>>Fruits</option>
                        <option value="Grains" <%= "Grains".equals(request.getParameter("category")) ? "selected" : "" %>>Grains</option>
                    </select>
                </div>

                <div class="filter-item">
                    <i class="fas fa-indian-rupee-sign"></i>
                    <select name="priceRange" id="priceFilter">
                        <option value="">Price: Any</option>
                        <option value="0-50">Economy (Under 50)</option>
                        <option value="50-100">Mid (50-100)</option>
                        <option value="100+">Premium (100+)</option>
                    </select>
                </div>

                <button type="submit" class="btn-go">EXPLORE</button>
            </form>
        </div>
    </section>

    <main class="container market-content">
        <div class="market-grid" id="productGrid">
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/agriconnect_db", "root", "root123");
                    
                    String search = request.getParameter("search");
                    String category = request.getParameter("category");
                    String sql = "SELECT * FROM products WHERE 1=1";
                    
                    if(search != null && !search.isEmpty()) sql += " AND product_name LIKE ?";
                    if(category != null && !category.isEmpty()) sql += " AND category = ?";
                    
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    int idx = 1;
                    if(search != null && !search.isEmpty()) pstmt.setString(idx++, "%" + search + "%");
                    if(category != null && !category.isEmpty()) pstmt.setString(idx++, category);

                    ResultSet rs = pstmt.executeQuery();
                    while(rs.next()) {
                        double price = rs.getDouble("price");
            %>
            <div class="card-bold" 
                 data-name="<%= rs.getString("product_name").toLowerCase() %>" 
                 data-cat="<%= rs.getString("category") %>"
                 data-price="<%= price %>">
                <div class="img-area">
                    <img src="uploads/<%= rs.getString("image_path") %>" alt="Product">
                    <div class="price-badge">₹<%= (int)price %></div>
                </div>
                <div class="card-body">
                    <span class="p-cat"><%= rs.getString("category") %></span>
                    <h3 class="p-name"><%= rs.getString("product_name") %></h3>
                    <div class="p-meta">
                        <div><i class="fas fa-location-dot"></i> <%= rs.getString("location") %></div>
                        <div><i class="fas fa-warehouse"></i> Stock: <%= rs.getString("quantity") %> kg</div>
                    </div>
                    <a href="checkout.jsp?id=<%= rs.getInt("id") %>" class="btn-buy">
                        <i class="fas fa-shopping-basket"></i> BUY NOW
                    </a>
                </div>
            </div>
            <%
                    }
                    conn.close();
                } catch(Exception e) { out.println("<p>Error loading products.</p>"); }
            %>
        </div>
    </main>

    <script>
        const liveSearch = document.getElementById('liveSearch');
        const catFilter = document.getElementById('catFilter');
        const priceFilter = document.getElementById('priceFilter');

        function applyFilters() {
            const query = liveSearch.value.toLowerCase();
            const cat = catFilter.value;
            const priceRange = priceFilter.value;
            const cards = document.querySelectorAll('.card-bold');

            cards.forEach(card => {
                const name = card.getAttribute('data-name');
                const pCat = card.getAttribute('data-cat');
                const pPrice = parseFloat(card.getAttribute('data-price'));
                
                let show = name.includes(query);
                if(cat && pCat !== cat) show = false;
                
                if(priceRange === "0-50" && pPrice > 50) show = false;
                else if(priceRange === "50-100" && (pPrice < 50 || pPrice > 100)) show = false;
                else if(priceRange === "100+" && pPrice < 100) show = false;

                card.style.display = show ? "block" : "none";
            });
        }

        liveSearch.addEventListener('input', applyFilters);
        catFilter.addEventListener('change', applyFilters);
        priceFilter.addEventListener('change', applyFilters);
    </script>
    
    
    
    
        
    
  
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
 </body>
 </html>