package com.foodhub.dao;

import com.foodhub.model.Review;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {

    public boolean addReview(Review review) {
        String sql = "INSERT INTO reviews (user_id, food_id, user_name, rating, comment) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, review.getUserId());
            ps.setInt(2, review.getFoodId());
            ps.setString(3, review.getUserName());
            ps.setInt(4, review.getRating());
            ps.setString(5, review.getComment());
            
            boolean added = ps.executeUpdate() > 0;
            if (added) {
                updateFoodAverageRating(conn, review.getFoodId());
            }
            return added;
        } catch (SQLException e) {
            throw new AppException("Failed to add review", e);
        }
    }

    public List<Review> getReviewsByFoodId(int foodId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT * FROM reviews WHERE food_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, foodId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    reviews.add(mapRowToReview(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get reviews for food item", e);
        }
        return reviews;
    }

    private void updateFoodAverageRating(Connection conn, int foodId) throws SQLException {
        String calcSql = "SELECT AVG(rating) FROM reviews WHERE food_id = ?";
        double avgRating = 0.0;
        try (PreparedStatement ps = conn.prepareStatement(calcSql)) {
            ps.setInt(1, foodId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    avgRating = rs.getDouble(1);
                }
            }
        }
        String updateSql = "UPDATE food_items SET rating = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
            ps.setDouble(1, Math.round(avgRating * 10.0) / 10.0);
            ps.setInt(2, foodId);
            ps.executeUpdate();
        }
    }

    private Review mapRowToReview(ResultSet rs) throws SQLException {
        Review review = new Review();
        review.setId(rs.getInt("id"));
        review.setUserId(rs.getInt("user_id"));
        review.setFoodId(rs.getInt("food_id"));
        review.setUserName(rs.getString("user_name"));
        review.setRating(rs.getInt("rating"));
        review.setComment(rs.getString("comment"));
        review.setCreatedAt(rs.getTimestamp("created_at"));
        return review;
    }
}
