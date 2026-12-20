package com.stylehub.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.stylehub.util.DBConnection;

/**
 * Temporary health check for Step 2. Confirms Tomcat can talk to MySQL.
 * We will not use this page as the store catalog — that is Step 3.
 */
public class DbTestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sql = "SELECT "
                + "(SELECT COUNT(*) FROM categories) AS category_count, "
                + "(SELECT COUNT(*) FROM products) AS product_count";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                request.setAttribute("connected", Boolean.TRUE);
                request.setAttribute("categoryCount", rs.getInt("category_count"));
                request.setAttribute("productCount", rs.getInt("product_count"));
            }
        } catch (SQLException e) {
            request.setAttribute("connected", Boolean.FALSE);
            request.setAttribute("errorMessage", e.getMessage());
        }

        request.getRequestDispatcher("/db-test.jsp").forward(request, response);
    }
}
