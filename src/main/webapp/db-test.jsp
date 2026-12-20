<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Database test — StyleHub</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <header class="site-header">
        <div class="brand">StyleHub</div>
        <nav>
            <a href="<%= request.getContextPath() %>/">Home</a>
            <a href="<%= request.getContextPath() %>/db-test">DB test</a>
        </nav>
    </header>

    <main class="hero">
        <p class="eyebrow">Step 2 · JDBC</p>
        <h1>Database connection</h1>

        <%
            Boolean connected = (Boolean) request.getAttribute("connected");
            if (connected == null) {
        %>
            <p class="status">Open this page through the servlet URL
                <code>/db-test</code>, not by double-clicking the JSP file.
                The servlet is what opens JDBC.</p>
        <%
            } else if (Boolean.TRUE.equals(connected)) {
        %>
            <p class="status status-ok">Connected to MySQL database <strong>stylehub</strong>.</p>
            <p>Categories in sample data: <strong>${categoryCount}</strong></p>
            <p>Products in sample data: <strong>${productCount}</strong></p>
            <p class="lead">If you see 3 categories and 8 products, schema.sql ran correctly.</p>
        <%
            } else {
        %>
            <p class="status status-bad">Could not connect.</p>
            <p class="lead">${errorMessage}</p>
            <p>Check <code>src/main/resources/db.properties</code> (password and URL),
                that MySQL is running, and that you executed <code>sql/schema.sql</code>.</p>
        <%
            }
        %>
    </main>

    <footer class="site-footer">
        <p>&copy; 2026 StyleHub. Learning project — not a live store.</p>
    </footer>
</body>
</html>
