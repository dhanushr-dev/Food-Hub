package com.foodhub.service;

import com.foodhub.dao.AddressDAO;
import com.foodhub.dao.CartDAO;
import com.foodhub.dao.FoodDAO;
import com.foodhub.dao.OrderDAO;
import com.foodhub.model.Address;
import com.foodhub.model.Cart;
import com.foodhub.model.CartItem;
import com.foodhub.model.FoodItem;
import com.foodhub.model.Order;
import com.foodhub.model.OrderItem;
import com.foodhub.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class OrderService {
    private final OrderDAO orderDAO = new OrderDAO();
    private final CartDAO cartDAO = new CartDAO();
    private final FoodDAO foodDAO = new FoodDAO();
    private final AddressDAO addressDAO = new AddressDAO();
    private final CartService cartService = new CartService();

    private static final Set<String> VALID_STATUSES = Set.of(
        "PENDING", "CONFIRMED", "PREPARING", "OUT_FOR_DELIVERY", "DELIVERED", "CANCELLED"
    );

    public int placeOrder(int userId, String name, String phone, String addressLine, String city, String pincode, String notes) throws Exception {
        return placeOrder(userId, name, phone, addressLine, city, pincode, notes, "COD");
    }

    public int placeOrder(int userId, String name, String phone, String addressLine, String city, String pincode, String notes, String paymentMethod) throws Exception {
        if (name == null || name.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            addressLine == null || addressLine.trim().isEmpty() ||
            city == null || city.trim().isEmpty() ||
            pincode == null || !pincode.matches("^\\d{6}$")) {
            throw new IllegalArgumentException("Invalid address details provided.");
        }

        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "COD";
        }

        Address address = new Address();
        address.setUserId(userId);
        address.setName(name);
        address.setPhone(phone);
        address.setAddressLine(addressLine);
        address.setCity(city);
        address.setPincode(pincode);
        address.setDefault(false);

        int addressId = addressDAO.addAddress(address);
        if (addressId <= 0) {
            throw new Exception("Failed to save address.");
        }

        Connection connection = null;
        try {
            connection = DBConnection.getConnection();
            connection.setAutoCommit(false);

            Cart cart = cartDAO.getCartWithItems(userId);
            if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
                throw new IllegalStateException("Cart is empty.");
            }

            double subtotal = 0.0;
            List<OrderItem> orderItems = new ArrayList<>();

            for (CartItem item : cart.getItems()) {
                FoodItem food = foodDAO.getById(item.getFoodId());
                if (food == null || !food.isAvailable()) {
                    throw new IllegalStateException("Food item " + (food != null ? food.getName() : item.getFoodId()) + " is not available.");
                }

                double itemTotal = food.getPrice() * item.getQuantity();
                subtotal += itemTotal;

                OrderItem orderItem = new OrderItem();
                orderItem.setFoodId(food.getId());
                orderItem.setFoodName(food.getName());
                orderItem.setFoodPrice(food.getPrice());
                orderItem.setQuantity(item.getQuantity());
                orderItem.setItemTotal(itemTotal);
                orderItems.add(orderItem);
            }

            double deliveryCharge = cartService.calculateDeliveryCharge(subtotal);
            double tax = cartService.calculateTax(subtotal);
            double total = cartService.calculateTotal(subtotal, deliveryCharge, tax);

            // Handle Wallet Payment Deduction
            if ("WALLET".equalsIgnoreCase(paymentMethod)) {
                com.foodhub.dao.UserDAO userDAO = new com.foodhub.dao.UserDAO();
                com.foodhub.model.User user = userDAO.findById(userId);
                if (user == null || user.getWalletBalance() < total) {
                    double currentBal = (user != null) ? user.getWalletBalance() : 0.0;
                    throw new IllegalStateException("Insufficient Wallet Balance (₹" + String.format("%.2f", currentBal) + "). Please select COD or top up your wallet.");
                }
                double newBal = user.getWalletBalance() - total;
                userDAO.updateWalletAndPoints(userId, newBal, user.getRewardPoints());
                
                com.foodhub.model.WalletTransaction tx = new com.foodhub.model.WalletTransaction();
                tx.setUserId(userId);
                tx.setAmount(total);
                tx.setType("ORDER_PAYMENT");
                tx.setDescription("Paid for order using FoodHub Wallet");
                new com.foodhub.dao.WalletDAO().addTransaction(tx);
            }

            Order order = new Order();
            order.setUserId(userId);
            order.setAddressId(addressId);
            order.setSubtotal(subtotal);
            order.setDeliveryCharge(deliveryCharge);
            order.setTax(tax);
            order.setTotal(total);
            order.setStatus("PENDING");
            order.setPaymentMethod(paymentMethod.toUpperCase());
            order.setNotes(notes);

            int orderId = orderDAO.createOrder(order, connection);
            if (orderId <= 0) {
                throw new Exception("Failed to create order.");
            }

            orderDAO.addOrderItems(orderItems, orderId, connection);

            try (PreparedStatement clearStmt = connection.prepareStatement("DELETE FROM cart_items WHERE cart_id = ?")) {
                clearStmt.setInt(1, cart.getId());
                clearStmt.executeUpdate();
            }

            connection.commit();

            // Earn Loyalty Reward Points (1 Point per ₹10 spent)
            try {
                new WalletService().earnPointsOnOrder(userId, total);
            } catch (Exception ex) {
                // Non-blocking log
            }

            return orderId;

        } catch (Exception e) {
            if (connection != null) {
                connection.rollback();
            }
            throw e;
        } finally {
            if (connection != null) {
                connection.setAutoCommit(true);
                connection.close();
            }
        }
    }

    public Order getOrderById(int orderId) {
        return orderDAO.getById(orderId);
    }

    public Order getOrderByIdForUser(int orderId, int userId) {
        Order order = orderDAO.getById(orderId);
        if (order != null && order.getUserId() == userId) {
            order.setUserOrderNo(orderDAO.getUserOrderSeq(orderId, userId));
            return order;
        }
        return null;
    }

    public List<Order> getOrdersByUser(int userId) {
        return orderDAO.getByUser(userId);
    }

    public List<Order> getAllOrders() {
        return orderDAO.getAll();
    }

    public List<Order> getAllOrdersByAdminId(int adminId) {
        return orderDAO.getAllByAdminId(adminId);
    }

    public List<Order> getOrdersByStatus(String status) {
        return orderDAO.getByStatus(status);
    }

    public boolean updateStatus(int orderId, String status) {
        if (status == null || !VALID_STATUSES.contains(status.toUpperCase())) {
            return false;
        }
        
        Order order = orderDAO.getById(orderId);
        if (order == null) return false;
        
        String currentStatus = order.getStatus().toUpperCase();
        String newStatus = status.toUpperCase();
        
        if (currentStatus.equals(newStatus)) return true;
        
        boolean validTransition = false;
        switch (currentStatus) {
            case "PENDING":
                validTransition = newStatus.equals("CONFIRMED") || newStatus.equals("CANCELLED");
                break;
            case "CONFIRMED":
                validTransition = newStatus.equals("PREPARING") || newStatus.equals("CANCELLED");
                break;
            case "PREPARING":
                validTransition = newStatus.equals("OUT_FOR_DELIVERY");
                break;
            case "OUT_FOR_DELIVERY":
                validTransition = newStatus.equals("DELIVERED");
                break;
            case "DELIVERED":
            case "CANCELLED":
                validTransition = false; // Terminal states
                break;
        }
        
        if (!validTransition) return false;
        
        boolean updated = orderDAO.updateStatus(orderId, newStatus);
        
        // Auto Refund to Wallet if order paid via Wallet or Online is Cancelled
        if (updated && newStatus.equals("CANCELLED")) {
            if ("WALLET".equalsIgnoreCase(order.getPaymentMethod()) || "ONLINE".equalsIgnoreCase(order.getPaymentMethod()) || "UPI".equalsIgnoreCase(order.getPaymentMethod())) {
                try {
                    new WalletService().refundWallet(order.getUserId(), order.getTotal(), orderId);
                } catch (Exception ex) {
                    // Non-blocking log
                }
            }
        }
        
        return updated;
    }

    public Map<String, Object> getDashboardStats() {
        return orderDAO.getDashboardStats();
    }

    public Map<String, Object> getDashboardStatsByAdminId(int adminId) {
        return orderDAO.getDashboardStatsByAdminId(adminId);
    }
}
