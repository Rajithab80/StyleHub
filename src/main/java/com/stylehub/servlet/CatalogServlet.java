package com.stylehub.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.stylehub.model.Product;
import com.stylehub.util.ProductDAO; 

public class CatalogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        
        try {
            // 1. ROUTE: Open Single Product Details
            if ("/product".equals(path)) {
                String idStr = request.getParameter("id");
                if (idStr != null && !idStr.isEmpty()) {
                    int id = Integer.parseInt(idStr);
                    Product product = productDAO.getProductById(id);
                    if (product != null) {
                        request.setAttribute("product", product);
                        request.getRequestDispatcher("/details.jsp").forward(request, response);
                        return;
                    }
                }
                response.sendRedirect(request.getContextPath() + "/home");
                return;
            }

            // 2. ROUTE: Open Checkout Cart View
            if ("/cart".equals(path)) {
                HttpSession session = request.getSession();
                @SuppressWarnings("unchecked")
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                List<Product> cartProducts = new ArrayList<>();
                
                if (cart != null && !cart.isEmpty()) {
                    List<Product> allProducts = productDAO.getAllProducts();
                    for (Product p : allProducts) {
                        if (cart.containsKey(p.getId())) {
                            cartProducts.add(p);
                        }
                    }
                }
                request.setAttribute("cartProducts", cartProducts);
                request.getRequestDispatcher("/cart.jsp").forward(request, response);
                return;
            }

            // 3. ROUTE: Main Storefront Catalog (Handles search keywords, categories, or default views)
            String searchKeyword = request.getParameter("search");
            String categoryParam = request.getParameter("category");
            List<Product> productList;
            
            if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
                // Fetch wildcard matched search items
                productList = productDAO.searchProducts(searchKeyword.trim());
                request.setAttribute("searchQuery", searchKeyword);
            } else if (categoryParam != null && !categoryParam.trim().isEmpty()) {
                // Fetch category sorted items
                productList = productDAO.getProductsByCategory(categoryParam);
                request.setAttribute("activeCategory", categoryParam);
            } else {
                // Default fallback view
                productList = productDAO.getAllProducts();
            }
            
            request.setAttribute("products", productList);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Servlet Error: " + e.getMessage());
        }
    }
}
