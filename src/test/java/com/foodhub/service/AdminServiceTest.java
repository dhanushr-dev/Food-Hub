package com.foodhub.service;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class AdminServiceTest {

    private final AdminService adminService = new AdminService();

    @Test
    public void testRegisterAdminInvalidInputs() {
        // Name empty
        String result1 = adminService.registerAdmin("", "admin@foodhub.com", "Admin@123");
        assertEquals("Admin name is required.", result1);

        // Invalid email format
        String result2 = adminService.registerAdmin("Admin Name", "invalid-email", "Admin@123");
        assertEquals("Valid admin email is required.", result2);

        // Password too short
        String result3 = adminService.registerAdmin("Admin Name", "admin@foodhub.com", "123");
        assertEquals("Password must be at least 6 characters long.", result3);
    }
}
