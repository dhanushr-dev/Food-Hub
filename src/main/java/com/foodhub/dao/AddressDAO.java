package com.foodhub.dao;

import com.foodhub.model.Address;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class AddressDAO {

    public int addAddress(Address address) {
        String sql = "INSERT INTO addresses (user_id, name, phone, address_line, city, pincode, is_default) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, address.getUserId());
            ps.setString(2, address.getName());
            ps.setString(3, address.getPhone());
            ps.setString(4, address.getAddressLine());
            ps.setString(5, address.getCity());
            ps.setString(6, address.getPincode());
            ps.setBoolean(7, address.isDefault());
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to add address", e);
        }
        return -1;
    }

    public Address getById(int id) {
        String sql = "SELECT * FROM addresses WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToAddress(rs);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get address by id", e);
        }
        return null;
    }

    public List<Address> getByUser(int userId) {
        List<Address> addresses = new ArrayList<>();
        String sql = "SELECT * FROM addresses WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    addresses.add(mapRowToAddress(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get addresses for user", e);
        }
        return addresses;
    }

    public boolean update(Address address) {
        String sql = "UPDATE addresses SET name = ?, phone = ?, address_line = ?, city = ?, pincode = ?, is_default = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, address.getName());
            ps.setString(2, address.getPhone());
            ps.setString(3, address.getAddressLine());
            ps.setString(4, address.getCity());
            ps.setString(5, address.getPincode());
            ps.setBoolean(6, address.isDefault());
            ps.setInt(7, address.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to update address", e);
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM addresses WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to delete address", e);
        }
    }

    private Address mapRowToAddress(ResultSet rs) throws SQLException {
        Address address = new Address();
        address.setId(rs.getInt("id"));
        address.setUserId(rs.getInt("user_id"));
        address.setName(rs.getString("name"));
        address.setPhone(rs.getString("phone"));
        address.setAddressLine(rs.getString("address_line"));
        address.setCity(rs.getString("city"));
        address.setPincode(rs.getString("pincode"));
        address.setDefault(rs.getBoolean("is_default"));
        return address;
    }
}
