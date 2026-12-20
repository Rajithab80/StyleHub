package com.stylehub.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * One place in the whole project that opens a JDBC connection.
 * Servlets and DAOs should call {@link #getConnection()} — they should not
 * repeat the URL, username, or DriverManager code.
 */
public final class DBConnection {

    private static final String DRIVER;
    private static final String URL;
    private static final String USER;
    private static final String PASSWORD;

    static {
        Properties props = new Properties();
        try (InputStream in = DBConnection.class.getClassLoader()
                .getResourceAsStream("db.properties")) {
            if (in == null) {
                throw new IllegalStateException(
                        "db.properties was not found on the classpath. "
                                + "It must live in src/main/resources.");
            }
            props.load(in);
        } catch (IOException e) {
            throw new ExceptionInInitializerError(e);
        }

        DRIVER = props.getProperty("jdbc.driver");
        URL = props.getProperty("jdbc.url");
        USER = props.getProperty("jdbc.user");
        PASSWORD = props.getProperty("jdbc.password");

        try {
            // Advanced Java courses usually load the driver explicitly.
            // Connector/J 8 can auto-register, but Class.forName is still the exam-friendly pattern.
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(
                    "MySQL JDBC driver not found. Check mysql-connector-j in pom.xml. " + e);
        }
    }

    private DBConnection() {
        // utility class — never instantiated
    }

    /**
     * Caller is responsible for closing the connection.
     * Prefer try-with-resources: try (Connection con = DBConnection.getConnection()) { ... }
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
