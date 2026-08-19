package com.foodhub.dao;

import com.foodhub.model.Order;
import com.foodhub.model.OrderItem;
import com.foodhub.model.Address;
import com.foodhub.util.DBConnection;
import com.foodhub.util.AppException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class OrderDAO {

    public int createOrder(Order order, Connection conn) throws SQLException {
        String sql = "INSERT INTO orders (user_id, address_id, subtotal, delivery_charge, tax, total, status, payment_method, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getAddressId());
            ps.setDouble(3, order.getSubtotal());
            ps.setDouble(4, order.getDeliveryCharge());
            ps.setDouble(5, order.getTax());
            ps.setDouble(6, order.getTotal());
            ps.setString(7, order.getStatus());
            ps.setString(8, order.getPaymentMethod());
            ps.setString(9, order.getNotes());
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                throw new SQLException("Creating order failed, no ID obtained.");
            }
        }
    }

    public void addOrderItems(List<OrderItem> items, int orderId, Connection conn) throws SQLException {
        String sql = "INSERT INTO order_items (order_id, food_id, food_name, food_price, quantity, item_total) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (OrderItem item : items) {
                ps.setInt(1, orderId);
                ps.setInt(2, item.getFoodId());
                ps.setString(3, item.getFoodName());
                ps.setDouble(4, item.getFoodPrice());
                ps.setInt(5, item.getQuantity());
                ps.setDouble(6, item.getItemTotal());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    public Order getById(int id) {
        String sql = "SELECT o.*, u.name as user_name FROM orders o JOIN users u ON o.user_id = u.id WHERE o.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = mapRowToOrder(rs);
                    order.setItems(getOrderItems(id));
                    
                    AddressDAO addressDAO = new AddressDAO();
                    Address address = addressDAO.getById(order.getAddressId());
                    order.setAddress(address);
                    
                    return order;
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get order by id", e);
        }
        return null;
    }

    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(rs.getInt("id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setFoodId(rs.getInt("food_id"));
                    item.setFoodName(rs.getString("food_name"));
                    item.setFoodPrice(rs.getDouble("food_price"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setItemTotal(rs.getDouble("item_total"));
                    items.add(item);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get order items", e);
        }
        return items;
    }

    public List<Order> getByUser(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name as user_name FROM orders o JOIN users u ON o.user_id = u.id WHERE o.user_id = ? ORDER BY o.created_at ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                int count = 1;
                while (rs.next()) {
                    Order order = mapRowToOrder(rs);
                    order.setUserOrderNo(count++);
                    order.setItems(getOrderItems(order.getId()));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get orders for user", e);
        }
        java.util.Collections.reverse(orders);
        return orders;
    }

    public int getUserOrderSeq(int orderId, int userId) {
        String sql = "SELECT COUNT(*) FROM orders WHERE user_id = ? AND id <= ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            // Ignore
        }
        return 1;
    }

    public List<Order> getAll() {
        return getAllByAdminId(1);
    }

    public List<Order> getAllByAdminId(int adminId) {
        List<Order> orders = new ArrayList<>();
        String sql = (adminId == 1)
                ? "SELECT o.*, u.name as user_name FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.created_at DESC"
                : "SELECT DISTINCT o.*, u.name as user_name FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN food_items f ON oi.food_id = f.id JOIN users u ON o.user_id = u.id WHERE f.admin_id = ? ORDER BY o.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (adminId != 1) {
                ps.setInt(1, adminId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapRowToOrder(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get orders by admin id", e);
        }
        return orders;
    }

    public List<Order> getByStatus(String status) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name as user_name FROM orders o JOIN users u ON o.user_id = u.id WHERE o.status = ? ORDER BY o.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapRowToOrder(rs));
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get orders by status", e);
        }
        return orders;
    }

    public boolean updateStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new AppException("Failed to update order status", e);
        }
    }

    public Map<String, Object> getDashboardStats() {
        return getDashboardStatsByAdminId(1);
    }

    public Map<String, Object> getDashboardStatsByAdminId(int adminId) {
        Map<String, Object> stats = new HashMap<>();
        try (Connection conn = DBConnection.getConnection()) {
            if (adminId == 1) {
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM orders")) {
                    if (rs.next()) stats.put("totalOrders", rs.getInt(1));
                }
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM orders WHERE status = 'PENDING'")) {
                    if (rs.next()) stats.put("pendingOrders", rs.getInt(1));
                }
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM orders WHERE status = 'DELIVERED'")) {
                    if (rs.next()) stats.put("deliveredOrders", rs.getInt(1));
                }
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT COALESCE(SUM(total), 0) FROM orders WHERE status NOT IN ('CANCELLED')")) {
                    if (rs.next()) stats.put("totalRevenue", rs.getDouble(1));
                }
            } else {
                String sqlTot = "SELECT COUNT(DISTINCT o.id) FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN food_items f ON oi.food_id = f.id WHERE f.admin_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlTot)) {
                    ps.setInt(1, adminId);
                    try (ResultSet rs = ps.executeQuery()) { if (rs.next()) stats.put("totalOrders", rs.getInt(1)); }
                }
                String sqlPend = "SELECT COUNT(DISTINCT o.id) FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN food_items f ON oi.food_id = f.id WHERE f.admin_id = ? AND o.status = 'PENDING'";
                try (PreparedStatement ps = conn.prepareStatement(sqlPend)) {
                    ps.setInt(1, adminId);
                    try (ResultSet rs = ps.executeQuery()) { if (rs.next()) stats.put("pendingOrders", rs.getInt(1)); }
                }
                String sqlDeliv = "SELECT COUNT(DISTINCT o.id) FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN food_items f ON oi.food_id = f.id WHERE f.admin_id = ? AND o.status = 'DELIVERED'";
                try (PreparedStatement ps = conn.prepareStatement(sqlDeliv)) {
                    ps.setInt(1, adminId);
                    try (ResultSet rs = ps.executeQuery()) { if (rs.next()) stats.put("deliveredOrders", rs.getInt(1)); }
                }
                String sqlRev = "SELECT COALESCE(SUM(oi.item_total), 0) FROM order_items oi JOIN food_items f ON oi.food_id = f.id JOIN orders o ON oi.order_id = o.id WHERE f.admin_id = ? AND o.status NOT IN ('CANCELLED')";
                try (PreparedStatement ps = conn.prepareStatement(sqlRev)) {
                    ps.setInt(1, adminId);
                    try (ResultSet rs = ps.executeQuery()) { if (rs.next()) stats.put("totalRevenue", rs.getDouble(1)); }
                }
            }
        } catch (SQLException e) {
            throw new AppException("Failed to get dashboard stats", e);
        }
        return stats;
    }

    public List<Double> getWeeklyRevenueByAdminId(int adminId) {
        List<Double> weekly = new ArrayList<>();
        for (int i = 6; i >= 0; i--) {
            String sql = (adminId == 1)
                    ? "SELECT COALESCE(SUM(total), 0) FROM orders WHERE DATE(created_at) = DATE_SUB(CURDATE(), INTERVAL ? DAY) AND status NOT IN ('CANCELLED')"
                    : "SELECT COALESCE(SUM(oi.item_total), 0) FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN food_items f ON oi.food_id = f.id WHERE f.admin_id = ? AND DATE(o.created_at) = DATE_SUB(CURDATE(), INTERVAL ? DAY) AND o.status NOT IN ('CANCELLED')";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                if (adminId == 1) {
                    ps.setInt(1, i);
                } else {
                    ps.setInt(1, adminId);
                    ps.setInt(2, i);
                }
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        weekly.add(rs.getDouble(1));
                    } else {
                        weekly.add(0.0);
                    }
                }
            } catch (SQLException e) {
                weekly.add(0.0);
            }
        }
        return weekly;
    }

    private Order mapRowToOrder(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setId(rs.getInt("id"));
        order.setUserId(rs.getInt("user_id"));
        order.setAddressId(rs.getInt("address_id"));
        order.setSubtotal(rs.getDouble("subtotal"));
        order.setDeliveryCharge(rs.getDouble("delivery_charge"));
        order.setTax(rs.getDouble("tax"));
        order.setTotal(rs.getDouble("total"));
        order.setStatus(rs.getString("status"));
        order.setPaymentMethod(rs.getString("payment_method"));
        order.setNotes(rs.getString("notes"));
        order.setUserName(rs.getString("user_name"));
        order.setCreatedAt(rs.getTimestamp("created_at"));
        order.setUpdatedAt(rs.getTimestamp("updated_at"));
        return order;
    }
}

