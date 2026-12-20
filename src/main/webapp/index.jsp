<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.stylehub.model.Product" %>
<%@ page import="com.stylehub.model.User" %>
<%@ page import="com.stylehub.model.User" %>
<%
    if (request.getAttribute("products") == null) {
        response.sendRedirect(request.getContextPath() + "/home");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StyleHub — Fashion Store Catalog</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
    <style>
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; 
            background-color: #fafafa; 
            margin: 0; 
            padding: 0; 
        }
        .catalog-container { display: flex; flex-wrap: wrap; gap: 25px; justify-content: center; max-width: 1200px; margin: 10px auto 30px auto; padding: 0 20px; }
        .product-card { background: white; border: 1px solid #e0e0e0; border-radius: 8px; width: 280px; padding: 15px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); text-align: center; display: flex; flex-direction: column; justify-content: space-between; transition: transform 0.2s ease; }
        .product-card:hover { transform: translateY(-4px); }
        .product-image { width: 100%; height: 280px; object-fit: cover; border-radius: 4px; background-color: #eaeaea; }
        .product-title { font-size: 1.2em; font-weight: bold; margin: 10px 0; color: #333; }
        .product-desc { color: #666; font-size: 0.9em; height: 40px; overflow: hidden; margin-bottom: 15px; }
        .product-price { font-size: 1.4em; color: #2ecc71; font-weight: 700; margin-bottom: 15px; letter-spacing: -0.5px;}
        .buy-btn { background-color: #1a1a1a; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; text-transform: uppercase; font-size: 0.85em; width: 100%; transition: opacity 0.2s; }
        .buy-btn:hover { opacity: 0.9; }
        
        .filter-nav { display: flex; justify-content: center; gap: 15px; margin: 20px auto; max-width: 800px; padding: 0 20px; }
        .filter-link { padding: 8px 18px; border: 1px solid #1a1a1a; border-radius: 20px; text-decoration: none; color: #1a1a1a; font-weight: 500; font-size: 0.9em; transition: all 0.2s ease; }
        .filter-link:hover, .filter-link.active { background-color: #1a1a1a; color: white; }
        
        .cart-badge { background-color: #e74c3c; color: white; border-radius: 50%; padding: 2px 7px; font-size: 0.75em; font-weight: bold; margin-left: 4px; vertical-align: top; }
        .site-header { display: flex; justify-content: space-between; align-items: center; padding: 15px 40px; background-color: #1a1a1a; color: white; }
        .site-header a { color: white; text-decoration: none; margin-left: 20px; font-weight: 500; }
        .brand { font-size: 1.5em; font-weight: bold; letter-spacing: 1px; }
        .brand a { color: white; text-decoration: none; margin: 0; }

        .search-form { display: flex; align-items: center; background: rgba(255,255,255,0.15); border-radius: 4px; padding: 4px 10px; margin-left: auto; margin-right: 20px; }
        .search-input { background: none; border: none; color: white; padding: 6px 10px; font-size: 0.9em; outline: none; width: 220px; }
        .search-input::placeholder { color: rgba(255,255,255,0.6); }
        .search-input::-webkit-search-cancel-button { -webkit-appearance: searchfield-cancel-button; cursor: pointer; filter: invert(1); }
        .search-btn { background: none; border: none; color: white; cursor: pointer; font-size: 1em; padding: 0 5px; }
    </style>
</head>
<body>
    <%
        int totalCartItems = 0;
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart != null) {
            for (int qty : cart.values()) { totalCartItems += qty; }
        }
        User userObj = (User) session.getAttribute("currentUser");
    %>

    <header class="site-header">
        <div class="brand"><a href="<%= request.getContextPath() %>/home">StyleHub</a></div>
        
        <form action="<%= request.getContextPath() %>/home" method="GET" class="search-form">
            <input type="search" name="search" class="search-input" id="storeSearchInput"
                   placeholder="Search products..." 
                   value="<%= (request.getAttribute("searchQuery") != null) ? request.getAttribute("searchQuery") : "" %>"
                   onsearch="handleSearchClear(this)">
            <button type="submit" class="search-btn">🔍</button>
        </form>

        <nav style="display: flex; align-items: center;">
            <a href="<%= request.getContextPath() %>/home">Home</a>
            
            <a href="<%= request.getContextPath() %>/cart">
                🛒 Cart 
                <% if (totalCartItems > 0) { %>
                    <span class="cart-badge"><%= totalCartItems %></span>
                <% } %>
            </a>
            
            <% if (userObj != null) { %>
                <span style="margin-left: 20px; font-size: 0.9em; color: #2ecc71; font-weight:bold;">👤 <%= userObj.getFullName() %></span>
                <a href="<%= request.getContextPath() %>/logout" style="color: #e74c3c;">Logout</a>
            <% } else { %>
                <a href="login.jsp" style="background: white; color: #1a1a1a; padding: 6px 15px; border-radius: 4px; font-weight: bold;">Login</a>
            <% } %>
        </nav>
    </header>

    <main style="padding: 20px 0;">
        <% if (request.getAttribute("searchQuery") != null) { %>
            <center style="margin-bottom: 20px;">
                <h2>Search Results for "<span style="color:#2ecc71;"><%= request.getAttribute("searchQuery") %></span>"</h2>
                <a href="<%= request.getContextPath() %>/home" style="color:#666; text-decoration:none; font-size:0.9em;">← Clear Search Filters</a>
            </center>
        <% } else { %>
            <center>
                <h1 style="margin-top: 0;">Our Collection</h1>
                <p class="lead" style="color: #444; max-width: 600px; margin: 0 auto 10px auto;">
                    Explore premium clothing styles mapped dynamically from your schema architecture.
                </p>
            </center>
        <% } %>

        <% String activeCat = (String) request.getAttribute("activeCategory"); %>
        <div class="filter-nav">
            <a href="<%= request.getContextPath() %>/home" class="filter-link <%= (activeCat == null) ? "active" : "" %>">All Products</a>
            <a href="<%= request.getContextPath() %>/home?category=Men" class="filter-link <%= ("Men".equals(activeCat)) ? "active" : "" %>">Men</a>
            <a href="<%= request.getContextPath() %>/home?category=Women" class="filter-link <%= ("Women".equals(activeCat)) ? "active" : "" %>">Women</a>
            <a href="<%= request.getContextPath() %>/home?category=Kids" class="filter-link <%= ("Kids".equals(activeCat)) ? "active" : "" %>">Kids</a>
            <a href="<%= request.getContextPath() %>/home?category=Footwear" class="filter-link <%= ("Footwear".equals(activeCat)) ? "active" : "" %>">Footwear</a>
            <a href="<%= request.getContextPath() %>/home?category=Accessories" class="filter-link <%= ("Accessories".equals(activeCat)) ? "active" : "" %>">Accessories</a>
        </div>

        <% if ("Kids".equals(activeCat)) { %>
            <div style="background: linear-gradient(135deg, #ff7675, #74b9ff); color: white; padding: 35px; border-radius: 12px; max-width: 1160px; margin: 15px auto 25px auto; text-align: center; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
                <h2 style="margin: 0 0 5px 0; font-size: 2em; letter-spacing: 1px;">🎈 The Kids Play Zone 🧸</h2>
                <p style="margin: 0; font-size: 1.1em; opacity: 0.95;">Premium, 100% organic cotton wear crafted for comfort and active daily adventures.</p>
            </div>
        <% } %>

        <div class="catalog-container">
            <% 
                List<Product> products = (List<Product>) request.getAttribute("products");
                if (products != null && !products.isEmpty()) {
                    for (Product product : products) {
            %>
                <div class="product-card">
                    <a href="<%= request.getContextPath() %>/product?id=<%= product.getId() %>" style="text-decoration: none; color: inherit; display: block; cursor: pointer;">
                        <img class="product-image" src="<%= (product.getImagePath() != null && !product.getImagePath().isEmpty()) ? request.getContextPath() + "/" + product.getImagePath() : "https://placeholder.com" %>" alt="<%= product.getName() %>">
                        <div class="product-title"><%= product.getName() %></div>
                        <div class="product-desc"><%= product.getDescription() %></div>
                        <div class="product-price">₹<%= product.getPrice() %></div>
                    </a>
                    
                    <form action="<%= request.getContextPath() %>/cart/add" method="POST" style="width: 100%; margin: 0;">
                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                        <button type="submit" class="buy-btn">Add to Cart</button>
                    </form>
                </div>
            <% 
                    }
                } else {
            %>
                <div style="text-align: center; color: #e74c3c; font-weight: bold; width: 100%; margin-top: 40px;">
                    <p style="font-size:1.3em; margin:0 0 10px 0;">🔍 No matching items found matching your key query fields.</p>
                    <p style="font-weight:normal; color:#666; font-size:0.95em; margin:0;">Try checking your spelling or looking through our department navigation menu.</p>
                </div>
            <% 
                } 
            %>
        </div>
    </main>

