package com.foodhub.dao;

import com.foodhub.model.FoodItem;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class FoodDAO {

    public boolean addFood(FoodItem food) {
        String sql = "INSERT INTO food_items (admin_id, name, description, ingredients, price, category_id, image, is_veg, is_available, rating) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, food.getAdminId() > 0 ? food.getAdminId() : 1);
            ps.setString(2, food.getName());
            ps.setString(3, food.getDescription());
            ps.setString(4, food.getIngredients());
            ps.setDouble(5, food.getPrice());
            ps.setInt(6, food.getCategoryId());
            ps.setString(7, food.getImage());
            ps.setBoolean(8, food.isVeg());
            ps.setBoolean(9, food.isAvailable());
            ps.setDouble(10, food.getRating());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to add food item", e);
        }
    }

    public FoodItem getById(int id) {
        String sql = "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE f.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToFoodItem(rs);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get food item by id", e);
        }
        return null;
    }

    public List<FoodItem> getAll() {
        return getAllByAdminId(1);
    }

    public List<FoodItem> getAllByAdminId(int adminId) {
        List<FoodItem> foods = new ArrayList<>();
        String sql = (adminId == 1)
                ? "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id ORDER BY f.created_at DESC"
                : "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE f.admin_id = ? ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (adminId != 1) {
                ps.setInt(1, adminId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapResultSetToFoodItem(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get food items by admin id", e);
        }
        return foods;
    }

    public Map<String, Integer> getCategoryDistributionByAdminId(int adminId) {
        Map<String, Integer> catCounts = new LinkedHashMap<>();
        String sql = (adminId == 1)
                ? "SELECT c.name, COUNT(f.id) FROM categories c LEFT JOIN food_items f ON c.id = f.category_id GROUP BY c.id, c.name"
                : "SELECT c.name, COUNT(f.id) FROM categories c LEFT JOIN food_items f ON c.id = f.category_id AND f.admin_id = ? GROUP BY c.id, c.name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (adminId != 1) {
                ps.setInt(1, adminId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    catCounts.put(rs.getString(1), rs.getInt(2));
                }
            }
        } catch (SQLException e) {
            // Non-blocking fallback
        }
        return catCounts;
    }

    public List<FoodItem> getByCategory(int categoryId) {
        List<FoodItem> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE f.category_id = ? AND f.is_available = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapResultSetToFoodItem(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get food items by category", e);
        }
        return foods;
    }

    public List<FoodItem> search(String keyword) {
        List<FoodItem> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE (f.name LIKE ? OR f.description LIKE ?) AND f.is_available = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapResultSetToFoodItem(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to search food items", e);
        }
        return foods;
    }

    public List<FoodItem> getAvailable() {
        List<FoodItem> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE f.is_available = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                foods.add(mapResultSetToFoodItem(rs));
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get available food items", e);
        }
        return foods;
    }

    public List<FoodItem> getPopular(int limit) {
        List<FoodItem> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name as category_name FROM food_items f JOIN categories c ON f.category_id = c.id WHERE f.is_available = true ORDER BY f.rating DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapResultSetToFoodItem(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get popular food items", e);
        }
        return foods;
    }

    public boolean update(FoodItem food) {
        String sql = "UPDATE food_items SET name = ?, description = ?, ingredients = ?, price = ?, category_id = ?, image = ?, is_veg = ?, is_available = ?, rating = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, food.getName());
            ps.setString(2, food.getDescription());
            ps.setString(3, food.getIngredients());
            ps.setDouble(4, food.getPrice());
            ps.setInt(5, food.getCategoryId());
            ps.setString(6, food.getImage());
            ps.setBoolean(7, food.isVeg());
            ps.setBoolean(8, food.isAvailable());
            ps.setDouble(9, food.getRating());
            ps.setInt(10, food.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to update food item", e);
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM food_items WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to delete food item", e);
        }
    }

    public boolean toggleAvailability(int id) {
        String sql = "UPDATE food_items SET is_available = NOT is_available WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to toggle food availability", e);
        }
    }

    public int getTotalFoods() {
        return getTotalFoodsByAdminId(1);
    }

    public int getTotalFoodsByAdminId(int adminId) {
        String sql = (adminId == 1)
                ? "SELECT COUNT(*) FROM food_items"
                : "SELECT COUNT(*) FROM food_items WHERE admin_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (adminId != 1) {
                ps.setInt(1, adminId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get total food items count", e);
        }
        return 0;
    }

    private FoodItem mapResultSetToFoodItem(ResultSet rs) throws SQLException {
        FoodItem food = new FoodItem();
        food.setId(rs.getInt("id"));
        try { food.setAdminId(rs.getInt("admin_id")); } catch (Exception ignored) {}
        food.setName(rs.getString("name"));
        food.setDescription(rs.getString("description"));
        food.setIngredients(rs.getString("ingredients"));
        food.setPrice(rs.getDouble("price"));
        food.setCategoryId(rs.getInt("category_id"));
        food.setCategoryName(rs.getString("category_name"));
        food.setImage(rs.getString("image"));
        food.setVeg(rs.getBoolean("is_veg"));
        food.setAvailable(rs.getBoolean("is_available"));
        food.setRating(rs.getDouble("rating"));
        food.setCreatedAt(rs.getTimestamp("created_at"));
        return food;
    }
}
