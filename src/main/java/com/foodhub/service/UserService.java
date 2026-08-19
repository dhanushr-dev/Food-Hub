package com.foodhub.service;

import com.foodhub.dao.UserDAO;
import com.foodhub.model.User;
import org.mindrot.jbcrypt.BCrypt;

import java.util.List;
import java.util.regex.Pattern;

public class UserService {
    private final UserDAO userDAO = new UserDAO();
    
    public String register(String name, String email, String phone, String password, String confirmPassword, String address) {
        if (name == null || name.trim().isEmpty()) {
            return "Name is required.";
        }
        if (email == null || email.trim().isEmpty() || !isValidEmail(email)) {
            return "Invalid email format.";
        }
        if (phone == null || phone.trim().isEmpty() || !isValidPhone(phone)) {
            return "Invalid phone number. Must be 10 digits.";
        }
        if (password == null || password.length() < 8) {
            return "Password must be at least 8 characters long.";
        }
        if (!password.equals(confirmPassword)) {
            return "Passwords do not match.";
        }
        if (address == null || address.trim().isEmpty()) {
            return "Address is required.";
        }
        
        if (userDAO.emailExists(email)) {
            return "Email is already registered.";
        }
        
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPasswordHash(BCrypt.hashpw(password, BCrypt.gensalt()));
        user.setAddress(address);
        user.setRole("CUSTOMER");
        user.setActive(true);
        
        boolean success = userDAO.register(user);
        return success ? null : "Registration failed. Please try again.";
    }
    
    public User login(String email, String password) {
        if (email == null || password == null) return null;
        
        User user = userDAO.findByEmail(email);
        if (user != null && user.isActive()) {
            try {
                if (BCrypt.checkpw(password, user.getPasswordHash())) {
                    return user;
                }
            } catch (Exception e) {
                // Return null on invalid password hash format
                return null;
            }
        }
        return null;
    }
    
    public User getUserById(int id) {
        return userDAO.findById(id);
    }
    
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }
    
    public List<User> searchUsers(String keyword) {
        return userDAO.searchUsers(keyword);
    }
    
    public String updateProfile(User user) {
        if (user.getName() == null || user.getName().trim().isEmpty()) {
            return "Name cannot be empty.";
        }
        if (user.getPhone() == null || user.getPhone().trim().isEmpty() || !isValidPhone(user.getPhone())) {
            return "Invalid phone number.";
        }
        if (user.getAddress() == null || user.getAddress().trim().isEmpty()) {
            return "Address cannot be empty.";
        }
        
        boolean success = userDAO.updateUser(user);
        return success ? null : "Failed to update profile.";
    }
    
    public boolean toggleActive(int userId) {
        return userDAO.toggleActive(userId);
    }
    
    public int getTotalUsers() {
        return userDAO.getTotalUsers();
    }
    
    private boolean isValidEmail(String email) {
        String emailRegex = "^[A-Za-z0-9+_.-]+@(.+)$";
        return Pattern.compile(emailRegex).matcher(email).matches();
    }
    
    private boolean isValidPhone(String phone) {
        String phoneRegex = "^\\d{10}$";
        return Pattern.compile(phoneRegex).matcher(phone).matches();
    }
}
