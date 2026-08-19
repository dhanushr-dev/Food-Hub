package com.foodhub.dao;

import com.foodhub.model.Coupon;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CouponDAO {

    public Coupon getByCode(String code) {
        String sql = "SELECT * FROM coupons WHERE UPPER(code) = UPPER(?) AND is_active = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToCoupon(rs);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get coupon by code", e);
        }
        return null;
    }

    public List<Coupon> getActiveCoupons() {
        List<Coupon> coupons = new ArrayList<>();
        String sql = "SELECT * FROM coupons WHERE is_active = true ORDER BY discount_percent DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                coupons.add(mapRowToCoupon(rs));
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get active coupons", e);
        }
        return coupons;
    }

    private Coupon mapRowToCoupon(ResultSet rs) throws SQLException {
        Coupon coupon = new Coupon();
        coupon.setId(rs.getInt("id"));
        coupon.setCode(rs.getString("code"));
        coupon.setDescription(rs.getString("description"));
        coupon.setDiscountPercent(rs.getInt("discount_percent"));
        coupon.setMaxDiscount(rs.getDouble("max_discount"));
        coupon.setMinOrderAmount(rs.getDouble("min_order_amount"));
        coupon.setActive(rs.getBoolean("is_active"));
        coupon.setCreatedAt(rs.getTimestamp("created_at"));
        return coupon;
    }
}
