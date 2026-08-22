package com.foodhub.util;

import org.junit.jupiter.api.Test;
import java.sql.Connection;
import java.sql.SQLException;
import static org.junit.jupiter.api.Assertions.*;

public class DBConnectionTest {

    @Test
    public void testGetConnection() {
        try (Connection conn = DBConnection.getConnection()) {
            assertNotNull(conn, "Database connection should not be null.");
            assertFalse(conn.isClosed(), "Database connection should be active and open.");
        } catch (SQLException e) {
            fail("Failed to establish database connection: " + e.getMessage());
        }
    }
}
