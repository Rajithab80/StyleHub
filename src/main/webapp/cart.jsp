<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.stylehub.model.Product" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StyleHub — Your Shopping Cart</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #fafafa;
            margin: 0;
            padding: 0;
        }
        .cart-wrapper { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .cart-table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
            background: white; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.05); 
            border-radius: 8px; 
            overflow: hidden; 
        }
        .cart-table th, .cart-table td { padding: 15px; text-align: left; border-bottom: 1px solid #e0e0e0; vertical-align: middle; }
        .cart-table th { background-color: #f8f9fa; font-weight: bold; color: #333; }
        .cart-thumb { width: 60px; height: 60px; object-fit: cover; border-radius: 4px; }
        .summary-box { text-align: right; margin-top: 30px; background: #f8f9fa; padding: 20px; border-radius: 8px; border: 1px solid #e0e0e0; }
        
        .total-price { 
            font-size: 1.6em; 
            color: #2ecc71; 
            font-weight: 700; 
            margin-bottom: 15px; 
            letter-spacing: -0.5px;
        }
        .checkout-btn { background-color: #2ecc71; color: white; border: none; padding: 12px 30px; border-radius: 4px; cursor: pointer; text-transform: uppercase; font-weight: bold; font-size: 1em; }
        .checkout-btn:hover { background-color: #27ae60; }
        .back-btn { display: inline-block; margin-top: 15px; color: #333; text-decoration: none; font-weight: 500; }
        
        .cart-badge { background-color: #e74c3c; color: white; border-radius: 50%; padding: 2px 7px; font-size: 0.75em; font-weight: bold; margin-left: 4px; vertical-align: top; }
        .site-header { display: flex; justify-content: space-between; align-items: center; padding: 15px 40px; background-color: #1a1a1a; color: white; }
        .site-header a { color: white; text-decoration: none; margin-left: 20px; font-weight: 500; }
        .brand { font-size: 1.5em; font-weight: bold; letter-spacing: 1px; }
        .brand a { color: white; text-decoration: none; margin: 0; }

        .qty-control-box { display: flex; align-items: center; gap: 12px; }
        .qty-toggle-btn { 
            background-color: #f1f3f5; 
            border: 1px solid #ced4da; 
            color: #495057; 
            font-size: 1.1em; 
            font-weight: bold; 
            width: 32px; 
            height: 32px; 
            border-radius: 4px; 
            cursor: pointer; 
            display: flex; 
            align-items: center; 
            justify-content: center;
            transition: all 0.15s ease;
        }
        .qty-toggle-btn:hover { background-color: #e9ecef; border-color: #adb5bd; color: #212529; }
        .qty-value-label { font-size: 1.1em; font-weight: 700; min-width: 15px; text-align: center; }
    </style>
</head>
<body>
    <%
        int totalCartItems = 0;
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart != null) {
            for (int qty : cart.values()) { totalCartItems += qty; }
        }
    %>

    <header class="site-header">
        <div class="brand"><a href="<%= request.getContextPath() %>/home">StyleHub</a></div>
        <nav>
            <a href="<%= request.getContextPath() %>/home">Home</a>
            <!-- FIXED: DB test link removed, and badge only displays if total items > 0 -->
            <a href="<%= request.getContextPath() %>/cart" style="border-bottom: 1px solid white;">
                🛒 Cart 
                <% if (totalCartItems > 0) { %>
                    <span class="cart-badge"><%= totalCartItems %></span>
                <% } %>
            </a>
        </nav>
    </header>

    <main class="cart-wrapper">
        <h1>Your Shopping Bag</h1>
        
        <% 
            List<Product> cartProducts = (List<Product>) request.getAttribute("cartProducts");
            if (cartProducts != null && !cartProducts.isEmpty() && cart != null) {
                double grandTotal = 0;
        %>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Item</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Total</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        for (Product product : cartProducts) {
                            Integer quantity = cart.get(product.getId());
                            if (quantity == null) continue;
                            
                            double itemTotal = product.getPrice() * quantity;
                            grandTotal += itemTotal;
                    %>
                        <tr>
                            <td><img class="cart-thumb" src="<%= request.getContextPath() + "/" + product.getImagePath() %>" alt="Product Image"></td>
                            <td style="font-weight: bold;"><%= product.getName() %></td>
                            <td>₹<%= product.getPrice() %></td>
                            <td>
                                <div class="qty-control-box">
                                    <form action="<%= request.getContextPath() %>/cart/add" method="POST" style="margin: 0;">
                                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                                        <input type="hidden" name="action" value="remove">
                                        <button type="submit" class="qty-toggle-btn">-</button>
                                    </form>
                                    
                                    <span class="qty-value-label"><%= quantity %></span>
                                    
                                    <form action="<%= request.getContextPath() %>/cart/add" method="POST" style="margin: 0;">
                                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                                        <input type="hidden" name="action" value="add">
                                        <button type="submit" class="qty-toggle-btn">+</button>
                                    </form>
                                </div>
                            </td>
                            <td style="font-weight: bold; color: #2ecc71;">₹<%= itemTotal %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div class="summary-box">
                <div class="total-price">Grand Total: ₹<%= grandTotal %></div>
                <button class="checkout-btn" onclick="alert('Order placed successfully! Thank you for shopping with StyleHub.')">Place Order</button>
                <br>
                <a href="<%= request.getContextPath() %>/home" class="back-btn">← Continue Shopping</a>
            </div>
        <% } else { %>
            <div style="text-align: center; padding: 40px; background: white; border-radius: 8px; border: 1px solid #e0e0e0; margin-top:20px;">
                <p style="font-size: 1.2em; color: #666;">Your cart is completely empty!</p>
                <a href="<%= request.getContextPath() %>/home" class="checkout-btn" style="display:inline-block; margin-top:15px; text-decoration:none;">Go to Shop</a>
            </div>
        <% } %>
    </main>
</body>
</html>
