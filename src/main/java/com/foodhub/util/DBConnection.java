package com.foodhub.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {
    private static String url;
    private static String username;
    private static String password;

    private DBConnection() {
        // Private constructor to prevent instantiation
    }

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            String mysqlHost = System.getenv("MYSQLHOST");
            String mysqlPort = System.getenv("MYSQLPORT");
            String mysqlUser = System.getenv("MYSQLUSER");
            String mysqlPassword = System.getenv("MYSQLPASSWORD");
            String mysqlDb = System.getenv("MYSQLDATABASE");

            if (mysqlHost != null && mysqlUser != null) {
                url = "jdbc:mysql://" + mysqlHost + ":" + mysqlPort + "/" + mysqlDb + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
                username = mysqlUser;
                password = mysqlPassword;
            } else {
                Properties props = new Properties();
                try (java.io.InputStream in = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
                    if (in != null) {
                        props.load(in);
                        String driver = props.getProperty("db.driver");
                        Class.forName(driver);
                        url = props.getProperty("db.url");
                        username = props.getProperty("db.username");
                        password = props.getProperty("db.password");
                    } else {
                        System.err.println("Warning: db.properties not found and no environment variables present.");
                    }
                }
            }
        } catch (java.io.IOException | ClassNotFoundException e) {
            System.err.println("Database driver loading failed: " + e.getMessage());
        }
    }

    public static Connection getConnection() throws SQLException {
        if (url == null) {
            throw new SQLException("Database connection URL is not configured. Please verify that either: " +
                                  "1) Railway MySQL environment variables are set on this service, OR " +
                                  "2) A valid db.properties file exists in the resources folder.");
        }
        return DriverManager.getConnection(url, username, password);
    }
}
