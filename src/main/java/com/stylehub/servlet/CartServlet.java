package com.stylehub.servlet;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String productIdStr = request.getParameter("productId");
        String action = request.getParameter("action"); // Tracks "add" vs "remove"
        
        if (productIdStr != null && !productIdStr.isEmpty()) {
            HttpSession session = request.getSession();
            
            @SuppressWarnings("unchecked")
            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart == null) {
                cart = new HashMap<>();
            }
            
            try {
                int productId = Integer.parseInt(productIdStr);
                
                if ("remove".equals(action)) {
                    // Decrease quantity by 1
                    if (cart.containsKey(productId)) {
                        int currentQty = cart.get(productId);
                        if (currentQty <= 1) {
                            cart.remove(productId); // Completely remove item if count hits 0
                        } else {
                            cart.put(productId, currentQty - 1);
                        }
                    }
                } else {
                    // Default to standard addition behavior
                    cart.put(productId, cart.getOrDefault(productId, 0) + 1);
                }
                
                session.setAttribute("cart", cart);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        // Bounce the processing stream back to the previous viewport container page cleanly
        String referrer = request.getHeader("referer");
        if (referrer != null) {
            response.sendRedirect(referrer);
        } else {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
