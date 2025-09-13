<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userEmail = (String) session.getAttribute("userEmail");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shop Home</title>
    <!-- ✅ Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        /* Global Styles */
        body {
            font-family: 'Roboto', sans-serif;
            margin: 0;
            padding: 0;
            background: #f3f4f6;
            color: #1f2937;
        }

        /* Header */
        header {
            background: linear-gradient(90deg, #1e293b, #0f172a);
            color: white;
            padding: 16px 0;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        .container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 20px;
        }

        h1 {
            font-size: 1.6rem;
            font-weight: 700;
            display: inline-block;
        }

        /* Navigation */
        nav {
            float: right;
        }

        nav a, nav span {
            color: white;
            margin-left: 18px;
            font-weight: 500;
            text-decoration: none;
            font-size: 0.95rem;
            transition: color 0.2s ease;
        }

        nav a:hover {
            color: #3b82f6;
        }

        /* Hero Section */
        .hero {
            background: white;
            padding: 32px;
            margin-top: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            text-align: center;
        }

        .hero h2 {
            font-size: 1.8rem;
            margin-bottom: 12px;
            color: #111827;
        }

        .hero p {
            font-size: 1rem;
            line-height: 1.6;
            color: #374151;
        }

        .hero a {
            display: inline-block;
            margin-top: 20px;
            background: #3b82f6;
            color: white;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .hero a:hover {
            background: #2563eb;
            transform: scale(1.05);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            nav {
                float: none;
                display: block;
                text-align: center;
                margin-top: 10px;
            }

            nav a, nav span {
                display: inline-block;
                margin: 6px 10px;
            }
        }
    </style>
</head>
<body>
<header>
    <div class="container">
        <h1>🛒 My Amazon Clone</h1>
        <nav>
            <a href="products.jsp">Products</a>
            <a href="cart">Cart</a>
            <% if (userEmail == null) { %>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
            <% } else { %>
                <span>Welcome, <%= userEmail %></span>
                <a href="user/logout">Logout</a>
            <% } %>
            <a href="admin">Admin</a>
        </nav>
    </div>
</header>

<div class="container">
    <div class="hero">
        <h2>Welcome to the Demo E-Commerce Site</h2>
        <p>Browse products, add them to your cart, and place orders — all powered by JSP, Servlets, and MySQL.</p>
        <a href="products.jsp">Start Shopping →</a>
    </div>
</div>
</body>
</html>
