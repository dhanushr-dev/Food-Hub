package com.foodhub.dao;

import com.foodhub.model.WalletTransaction;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class WalletDAO {

    public boolean addTransaction(WalletTransaction tx) {
        String sql = "INSERT INTO wallet_transactions (user_id, amount, type, description) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tx.getUserId());
            ps.setDouble(2, tx.getAmount());
            ps.setString(3, tx.getType());
            ps.setString(4, tx.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to add wallet transaction", e);
        }
    }

    public List<WalletTransaction> getTransactionsByUserId(int userId) {
        List<WalletTransaction> list = new ArrayList<>();
        String sql = "SELECT * FROM wallet_transactions WHERE user_id = ? ORDER BY created_at DESC LIMIT 20";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    WalletTransaction tx = new WalletTransaction();
                    tx.setId(rs.getInt("id"));
                    tx.setUserId(rs.getInt("user_id"));
                    tx.setAmount(rs.getDouble("amount"));
                    tx.setType(rs.getString("type"));
                    tx.setDescription(rs.getString("description"));
                    tx.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(tx);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get wallet transactions for user", e);
        }
        return list;
    }
}
