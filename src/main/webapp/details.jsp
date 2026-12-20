<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.stylehub.model.Product" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StyleHub — Product Details</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; background-color: #fafafa; margin: 0; }
        .details-wrapper { max-width: 1000px; margin: 40px auto; padding: 0 20px; display: flex; gap: 50px; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); }
        .details-left { flex: 1; }
        .details-right { flex: 1; display: flex; flex-direction: column; justify-content: center; }
        .large-img { width: 100%; height: 450px; object-fit: cover; border-radius: 8px; border: 1px solid #e0e0e0; }
        .title { font-size: 2.2em; font-weight: bold; margin: 0 0 10px 0; color: #1a1a1a; }
        .price { font-size: 1.8em; color: #2ecc71; font-weight: 700; margin-bottom: 20px; }
        .desc { color: #555; line-height: 1.6; margin-bottom: 30px; font-size: 1.05em; }
        .buy-btn { background-color: #1a1a1a; color: white; border: none; padding: 14px 30px; border-radius: 4px; cursor: pointer; text-transform: uppercase; font-weight: bold; font-size: 1em; width: 100%; transition: opacity 0.2s; }
        .buy-btn:hover { opacity: 0.9; }
        .back-link { display: inline-block; margin-top: 20px; color: #666; text-decoration: none; font-weight: 500; }
        
        .cart-badge { background-color: #e74c3c; color: white; border-radius: 50%; padding: 2px 7px; font-size: 0.75em; font-weight: bold; margin-left: 4px; vertical-align: top; }
        .site-header { display: flex; justify-content: space-between; align-items: center; padding: 15px 40px; background-color: #1a1a1a; color: white; }
        .site-header a { color: white; text-decoration: none; margin-left: 20px; font-weight: 500; }
        .brand { font-size: 1.5em; font-weight: bold; letter-spacing: 1px; }
        .brand a { color: white; text-decoration: none; }
    </style>
</head>
<body>
    <%
        int totalCartItems = 0;
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart != null) {
            for (int qty : cart.values()) { totalCartItems += qty; }
        }
        Product product = (Product) request.getAttribute("product");
    %>

    <header class="site-header">
        <div class="brand"><a href="<%= request.getContextPath() %>/home">StyleHub</a></div>
        <nav>
            <a href="<%= request.getContextPath() %>/home">Home</a>
            <!-- FIXED: DB test link removed, and badge only displays if total items > 0 -->
            <a href="<%= request.getContextPath() %>/cart">
                🛒 Cart 
                <% if (totalCartItems > 0) { %>
                    <span class="cart-badge"><%= totalCartItems %></span>
                <% } %>
            </a>
        </nav>
    </header>

    <main class="details-wrapper">
        <div class="details-left">
            <img class="large-img" src="<%= request.getContextPath() + "/" + product.getImagePath() %>" alt="<%= product.getName() %>">
        </div>
        <div class="details-right">
            <h1 class="title"><%= product.getName() %></h1>
            <div class="price">₹<%= product.getPrice() %></div>
            <p class="desc"><%= product.getDescription() %></p>
            
            <form action="<%= request.getContextPath() %>/cart/add" method="POST" style="margin: 0;">
                <input type="hidden" name="productId" value="<%= product.getId() %>">
                <button type="submit" class="buy-btn">Add to Bag</button>
            </form>
            
            <a href="<%= request.getContextPath() %>/home" class="back-link">← Back to Catalog</a>
        </div>
    </main>
</body>
</html>
