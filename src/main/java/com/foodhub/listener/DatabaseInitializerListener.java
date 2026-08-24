package com.foodhub.listener;

import com.foodhub.util.DBConnection;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.Statement;
import java.nio.charset.StandardCharsets;

@WebListener
public class DatabaseInitializerListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("DatabaseInitializerListener: Checking database status...");
        try (Connection conn = DBConnection.getConnection()) {
            boolean tablesExist = false;
            try (Statement stmt = conn.createStatement()) {
                stmt.executeQuery("SELECT 1 FROM users LIMIT 1");
                tablesExist = true;
                System.out.println("DatabaseInitializerListener: Database tables already exist. Skipping initialization.");
            } catch (Exception e) {
                System.out.println("DatabaseInitializerListener: Tables do not exist. Initializing database schema...");
            }

            if (!tablesExist) {
                try (InputStream in = getClass().getClassLoader().getResourceAsStream("database/foodhub.sql")) {
                    if (in == null) {
                        System.err.println("DatabaseInitializerListener Error: database/foodhub.sql not found in classpath!");
                        return;
                    }
                    
                    StringBuilder sqlBuilder = new StringBuilder();
                    try (BufferedReader reader = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
                        String line;
                        while ((line = reader.readLine()) != null) {
                            if (line.trim().startsWith("--") || line.trim().startsWith("/*") || line.trim().isEmpty()) {
                                continue;
                            }
                            sqlBuilder.append(line).append("\n");
                        }
                    }
                    
                    String[] statements = sqlBuilder.toString().split(";");
                    try (Statement stmt = conn.createStatement()) {
                        for (String sql : statements) {
                            String trimmedSql = sql.trim();
                            if (!trimmedSql.isEmpty()) {
                                if (trimmedSql.toUpperCase().startsWith("CREATE DATABASE") || 
                                    trimmedSql.toUpperCase().startsWith("DROP DATABASE") || 
                                    trimmedSql.toUpperCase().startsWith("USE ")) {
                                    continue;
                                }
                                stmt.execute(trimmedSql);
                            }
                        }
                        System.out.println("DatabaseInitializerListener: Database initialization completed successfully!");
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("DatabaseInitializerListener Error: Failed to check/initialize database: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Cleanup if needed
    }
}
