package com.foodhub.service;

import com.foodhub.dao.CategoryDAO;
import com.foodhub.model.Category;

import java.util.List;

public class CategoryService {
    private final CategoryDAO categoryDAO = new CategoryDAO();
    
    public String addCategory(Category category) {
        if (category.getName() == null || category.getName().trim().isEmpty()) {
            return "Category name cannot be empty.";
        }
        if (category.getImage() != null && !category.getImage().trim().isEmpty()) {
            String lowerUrl = category.getImage().toLowerCase();
            if (!lowerUrl.startsWith("http://") && !lowerUrl.startsWith("https://")) {
                return "Image URL must start with http:// or https://.";
            }
        }
        
        boolean success = categoryDAO.addCategory(category);
        return success ? null : "Failed to add category.";
    }
    
    public Category getById(int id) {
        return categoryDAO.getById(id);
    }
    
    public List<Category> getAll() {
        return categoryDAO.getAll();
    }
    
    public List<Category> getActive() {
        return categoryDAO.getActive();
    }
    
    public String updateCategory(Category category) {
        if (category.getName() == null || category.getName().trim().isEmpty()) {
            return "Category name cannot be empty.";
        }
        if (category.getImage() != null && !category.getImage().trim().isEmpty()) {
            String lowerUrl = category.getImage().toLowerCase();
            if (!lowerUrl.startsWith("http://") && !lowerUrl.startsWith("https://")) {
                return "Image URL must start with http:// or https://.";
            }
        }
        
        boolean success = categoryDAO.update(category);
        return success ? null : "Failed to update category.";
    }
    
    public String deleteCategory(int id) {
        if (categoryDAO.hasFoodItems(id)) {
            return "Cannot delete category as it has associated food items.";
        }
        boolean success = categoryDAO.delete(id);
        return success ? null : "Failed to delete category.";
    }
    
    public int getTotalCategories() {
        return categoryDAO.getTotalCategories();
    }
}
