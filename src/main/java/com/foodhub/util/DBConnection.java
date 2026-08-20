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
                    if (in == null) {
                        throw new RuntimeException("Unable to find db.properties");
                    }
                    props.load(in);
                    String driver = props.getProperty("db.driver");
                    Class.forName(driver);
                    url = props.getProperty("db.url");
                    username = props.getProperty("db.username");
                    password = props.getProperty("db.password");
                }
            }
        } catch (java.io.IOException | ClassNotFoundException e) {
            throw new RuntimeException("Error initializing database connection settings", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, password);
    }
}
