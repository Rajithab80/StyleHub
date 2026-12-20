<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>StyleHub — Account Login</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; background-color: #fafafa; margin: 0; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .auth-card { background: white; padding: 40px; border-radius: 8px; border: 1px solid #e0e0e0; width: 340px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .brand { font-size: 1.8em; font-weight: bold; text-align: center; margin-bottom: 25px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-size: 0.9em; margin-bottom: 6px; color: #555; font-weight: 500; }
        .form-control { width: 100%; padding: 10px; border: 1px solid #ced4da; border-radius: 4px; box-sizing: border-box; font-size: 0.95em; }
        
        /* FIXED: Added a custom wrapper layout to anchor the eye icon button inside the input field box */
        .password-wrapper { position: relative; display: flex; align-items: center; }
        .password-control { width: 100%; padding: 10px 40px 10px 10px; border: 1px solid #ced4da; border-radius: 4px; box-sizing: border-box; font-size: 0.95em; }
        .eye-toggle-btn { position: absolute; right: 12px; background: none; border: none; cursor: pointer; color: #7f8c8d; font-size: 1.1em; padding: 0; line-height: 1; outline: none; }
        
        .btn-submit { background-color: #1a1a1a; color: white; border: none; padding: 12px; border-radius: 4px; width: 100%; cursor: pointer; font-weight: bold; text-transform: uppercase; font-size: 0.9em; margin-top: 10px; }
        .error-msg { color: #e74c3c; background-color: #fce8e6; padding: 10px; border-radius: 4px; font-size: 0.85em; margin-bottom: 15px; text-align: center; font-weight: 500; }
        .success-msg { color: #2ecc71; background-color: #eafaf1; padding: 10px; border-radius: 4px; font-size: 0.85em; margin-bottom: 15px; text-align: center; font-weight: 500; }
        .switch-link { text-align: center; margin-top: 20px; font-size: 0.9em; color: #666; }
        .switch-link a { color: #1a1a1a; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <div class="auth-card">
        <div class="brand">StyleHub</div>
        
        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="error-msg"><%= request.getAttribute("errorMessage") %></div>
        <% } %>
        <% if ("true".equals(request.getParameter("success"))) { %>
            <div class="success-msg">Registration Successful! Please sign in.</div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="POST">
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="enter test@stylehub.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <div class="password-wrapper">
                    <!-- FIXED: Added dedicated styling and ID tracking fields -->
                    <input type="password" name="password" id="loginPasswordField" class="password-control" placeholder="enter password123" required>
                    <button type="button" class="eye-toggle-btn" onclick="togglePasswordVisibility('loginPasswordField', this)">👁️</button>
                </div>
            </div>
            <button type="submit" class="btn-submit">Sign In</button>
        </form>
        
        <div class="switch-link">
            Don't have an account? <a href="register.jsp">Register Here</a>
        </div>
    </div>

    <!-- Client-Side Realtime Visibility Processing Engine -->
    <script>
        function togglePasswordVisibility(fieldId, btnElement) {
            var passwordField = document.getElementById(fieldId);
            if (passwordField.type === "password") {
                passwordField.type = "text";
                btnElement.textContent = "🙈"; // Shifts to closed eye when text reveals
            } else {
                passwordField.type = "password";
                btnElement.textContent = "👁️"; // Shifts back to open eye when hidden
            }
        }
    </script>
</body>
</html>
