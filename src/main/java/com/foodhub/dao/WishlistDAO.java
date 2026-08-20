package com.foodhub.dao;

import com.foodhub.model.FoodItem;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class WishlistDAO {

    public boolean addToWishlist(int userId, int foodId) {
        String sql = "INSERT IGNORE INTO wishlist (user_id, food_id) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to add item to wishlist", e);
        }
    }

    public boolean removeFromWishlist(int userId, int foodId) {
        String sql = "DELETE FROM wishlist WHERE user_id = ? AND food_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to remove item from wishlist", e);
        }
    }

    public boolean isWishlisted(int userId, int foodId) {
        String sql = "SELECT 1 FROM wishlist WHERE user_id = ? AND food_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new AppException("Failed to check wishlist status", e);
        }
    }

    public List<FoodItem> getWishlistByUser(int userId) {
        List<FoodItem> items = new ArrayList<>();
        String sql = "SELECT f.*, c.name as category_name FROM wishlist w " +
                     "JOIN food_items f ON w.food_id = f.id " +
                     "JOIN categories c ON f.category_id = c.id " +
                     "WHERE w.user_id = ? " +
                     "ORDER BY w.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapResultSetToFoodItem(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to retrieve wishlist items", e);
        }
        return items;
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
