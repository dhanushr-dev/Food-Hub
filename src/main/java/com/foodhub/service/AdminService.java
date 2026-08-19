package com.foodhub.service;

import com.foodhub.dao.AdminDAO;
import com.foodhub.model.Admin;
import org.mindrot.jbcrypt.BCrypt;

public class AdminService {
    private final AdminDAO adminDAO = new AdminDAO();
    
    public String registerAdmin(String name, String email, String password) {
        if (name == null || name.trim().isEmpty()) {
            return "Admin name is required.";
        }
        if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            return "Valid admin email is required.";
        }
        if (password == null || password.length() < 6) {
            return "Password must be at least 6 characters long.";
        }
        if (adminDAO.emailExists(email.trim())) {
            return "An admin account with this email already exists.";
        }

        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        Admin admin = new Admin();
        admin.setName(name.trim());
        admin.setEmail(email.trim());
        admin.setPasswordHash(hashedPassword);

        boolean success = adminDAO.register(admin);
        return success ? null : "Failed to register admin account. Please try again.";
    }

    public Admin login(String email, String password) {
        if (email == null || password == null || email.trim().isEmpty() || password.isEmpty()) {
            return null;
        }
        
        Admin admin = adminDAO.findByEmail(email.trim());
        if (admin != null) {
            try {
                if (BCrypt.checkpw(password, admin.getPasswordHash())) {
                    return admin;
                }
            } catch (Exception e) {
                return null;
            }
        }
        return null;
    }
}
