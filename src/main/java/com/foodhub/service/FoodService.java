package com.foodhub.service;

import com.foodhub.dao.FoodDAO;
import com.foodhub.model.FoodItem;

import java.util.List;

public class FoodService {
    private final FoodDAO foodDAO = new FoodDAO();
    
    public String addFood(FoodItem food) {
        String validationError = validateFoodItem(food);
        if (validationError != null) return validationError;
        
        boolean success = foodDAO.addFood(food);
        return success ? null : "Failed to add food item.";
    }
    
    public FoodItem getById(int id) {
        return foodDAO.getById(id);
    }
    
    public List<FoodItem> getAll() {
        return foodDAO.getAll();
    }

    public List<FoodItem> getAllByAdminId(int adminId) {
        return foodDAO.getAllByAdminId(adminId);
    }
    
    public List<FoodItem> getByCategory(int categoryId) {
        return foodDAO.getByCategory(categoryId);
    }
    
    public List<FoodItem> search(String keyword) {
        return foodDAO.search(keyword);
    }
    
    public List<FoodItem> getAvailable() {
        return foodDAO.getAvailable();
    }
    
    public List<FoodItem> getPopular(int limit) {
        return foodDAO.getPopular(limit);
    }
    
    public String updateFood(FoodItem food) {
        String validationError = validateFoodItem(food);
        if (validationError != null) return validationError;
        
        boolean success = foodDAO.update(food);
        return success ? null : "Failed to update food item.";
    }
    
    public boolean deleteFood(int id) {
        return foodDAO.delete(id);
    }
    
    public boolean toggleAvailability(int id) {
        return foodDAO.toggleAvailability(id);
    }
    
    public int getTotalFoods() {
        return foodDAO.getTotalFoods();
    }

    public int getTotalFoodsByAdminId(int adminId) {
        return foodDAO.getTotalFoodsByAdminId(adminId);
    }
    
    private String validateFoodItem(FoodItem food) {
        if (food.getName() == null || food.getName().trim().isEmpty()) {
            return "Food name cannot be empty.";
        }
        if (food.getPrice() <= 0) {
            return "Price must be greater than zero.";
        }
        if (food.getCategoryId() <= 0) {
            return "Valid category must be selected.";
        }
        if (food.getImage() != null && !food.getImage().trim().isEmpty()) {
            if (!isValidImageUrl(food.getImage())) {
                return "Image URL must start with http:// or https:// and cannot exceed 500 characters.";
            }
        }
        return null;
    }
    
    private boolean isValidImageUrl(String url) {
        if (url == null || url.length() > 500) {
            return false;
        }
        String lowerUrl = url.trim().toLowerCase();
        if (lowerUrl.startsWith("javascript:") || lowerUrl.startsWith("data:")
                || lowerUrl.startsWith("file:")) {
            return false;
        }
        return lowerUrl.startsWith("http://") || lowerUrl.startsWith("https://");
    }
}
