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

            // Priority 1: Single MYSQL_URL env var (e.g., from Aiven, TiDB Cloud)
            // Format: jdbc:mysql://host:port/database OR mysql://user:pass@host:port/database
            String mysqlUrl = System.getenv("MYSQL_URL");

            // Priority 2: Individual env vars (e.g., from Railway)
            String mysqlHost = System.getenv("MYSQLHOST");
            String mysqlPort = System.getenv("MYSQLPORT");
            String mysqlUser = System.getenv("MYSQLUSER");
            String mysqlPassword = System.getenv("MYSQLPASSWORD");
            String mysqlDb = System.getenv("MYSQLDATABASE");

            if (mysqlUrl != null && !mysqlUrl.isEmpty()) {
                // Parse single connection URL
                if (mysqlUrl.startsWith("mysql://")) {
                    // Convert mysql://user:pass@host:port/db to JDBC format
                    mysqlUrl = mysqlUrl.replace("mysql://", "");
                    String userInfo = mysqlUrl.substring(0, mysqlUrl.indexOf("@"));
                    String hostInfo = mysqlUrl.substring(mysqlUrl.indexOf("@") + 1);
                    username = userInfo.substring(0, userInfo.indexOf(":"));
                    password = userInfo.substring(userInfo.indexOf(":") + 1);
                    url = "jdbc:mysql://" + hostInfo + "?useSSL=true&serverTimezone=UTC&allowPublicKeyRetrieval=true";
                } else if (mysqlUrl.startsWith("jdbc:mysql://")) {
                    url = mysqlUrl;
                    username = mysqlUser;
                    password = mysqlPassword;
                }
            } else if (mysqlHost != null && mysqlUser != null) {
                url = "jdbc:mysql://" + mysqlHost + ":" + mysqlPort + "/" + mysqlDb + "?useSSL=true&sslMode=REQUIRED&enabledTLSProtocols=TLSv1.2,TLSv1.3&serverTimezone=UTC&allowPublicKeyRetrieval=true";
                username = mysqlUser;
                password = mysqlPassword;
            } else {
                // Priority 3: Local db.properties file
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
                                  "1) MYSQL_URL or MYSQLHOST environment variables are set, OR " +
                                  "2) A valid db.properties file exists in the resources folder.");
        }
        return DriverManager.getConnection(url, username, password);
    }
}
