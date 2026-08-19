package com.foodhub.dao;

import com.foodhub.model.Cart;
import com.foodhub.model.CartItem;
import com.foodhub.model.FoodItem;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class CartDAO {

    public Cart getOrCreateCart(int userId) {
        String selectSql = "SELECT * FROM cart WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(selectSql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Cart cart = new Cart();
                    cart.setId(rs.getInt("id"));
                    cart.setUserId(rs.getInt("user_id"));
                    cart.setCreatedAt(rs.getTimestamp("created_at"));
                    cart.setUpdatedAt(rs.getTimestamp("updated_at"));
                    return cart;
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get cart", e);
        }

        String insertSql = "INSERT INTO cart (user_id) VALUES (?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    Cart cart = new Cart();
                    cart.setId(rs.getInt(1));
                    cart.setUserId(userId);
                    return cart;
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to create cart", e);
        }
        return null;
    }

    public boolean addItem(int cartId, int foodId, int quantity) {
        String sql = "INSERT INTO cart_items (cart_id, food_id, quantity) VALUES (?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE quantity = quantity + ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            ps.setInt(2, foodId);
            ps.setInt(3, quantity);
            ps.setInt(4, quantity);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to add item to cart", e);
        }
    }

    public boolean updateItemQuantity(int cartItemId, int quantity) {
        String sql = "UPDATE cart_items SET quantity = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setInt(2, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to update cart item quantity", e);
        }
    }

    public boolean removeItem(int cartItemId) {
        String sql = "DELETE FROM cart_items WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to remove item from cart", e);
        }
    }

    public boolean clearCart(int cartId) {
        String sql = "DELETE FROM cart_items WHERE cart_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            return ps.executeUpdate() >= 0;
        } catch (SQLException e) {
            throw new AppException("Failed to clear cart", e);
        }
    }

    public Cart getCartWithItems(int userId) {
        Cart cart = getOrCreateCart(userId);
        if (cart != null) {
            cart.setItems(new ArrayList<>());
            String sql = "SELECT ci.*, fi.name, fi.description, fi.price, fi.image, fi.is_veg, fi.is_available, fi.category_id, fi.rating " +
                         "FROM cart_items ci JOIN food_items fi ON ci.food_id = fi.id WHERE ci.cart_id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, cart.getId());
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        CartItem item = new CartItem();
                        item.setId(rs.getInt("id"));
                        item.setCartId(rs.getInt("cart_id"));
                        item.setFoodId(rs.getInt("food_id"));
                        item.setQuantity(rs.getInt("quantity"));

                        FoodItem food = new FoodItem();
                        food.setId(rs.getInt("food_id"));
                        food.setName(rs.getString("name"));
                        food.setDescription(rs.getString("description"));
                        food.setPrice(rs.getDouble("price"));
                        food.setImage(rs.getString("image"));
                        food.setVeg(rs.getBoolean("is_veg"));
                        food.setAvailable(rs.getBoolean("is_available"));
                        food.setCategoryId(rs.getInt("category_id"));
                        food.setRating(rs.getDouble("rating"));

                        item.setFoodItem(food);
                        cart.getItems().add(item);
                    }
                }
            } catch (SQLException e) {
                throw new AppException("Failed to get cart items", e);
            }
        }
        return cart;
    }

    public int getCartItemCount(int userId) {
        String sql = "SELECT COALESCE(SUM(ci.quantity), 0) FROM cart_items ci JOIN cart c ON ci.cart_id = c.id WHERE c.user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get cart item count", e);
        }
        return 0;
    }
}
