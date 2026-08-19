package com.foodhub.model;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class Order {
    private int id;
    private int userId;
    private int addressId;
    private double subtotal;
    private double deliveryCharge;
    private double tax;
    private double total;
    private String status = "PENDING";
    private String paymentMethod;
    private String notes;
    private List<OrderItem> items = new ArrayList<>();
    private transient Address address;
    private transient String userName;
    private transient int userOrderNo = 1;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Order() {
    }

    public Order(int id, int userId, int addressId, double subtotal, double deliveryCharge, double tax, double total, String status, String paymentMethod, String notes, List<OrderItem> items, Address address, String userName, Timestamp createdAt, Timestamp updatedAt) {
        this.id = id;
        this.userId = userId;
        this.addressId = addressId;
        this.subtotal = subtotal;
        this.deliveryCharge = deliveryCharge;
        this.tax = tax;
        this.total = total;
        if (status != null) this.status = status;
        this.paymentMethod = paymentMethod;
        this.notes = notes;
        if (items != null) this.items = items;
        this.address = address;
        this.userName = userName;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getAddressId() { return addressId; }
    public void setAddressId(int addressId) { this.addressId = addressId; }
    public double getSubtotal() { return subtotal; }
    public void setSubtotal(double subtotal) { this.subtotal = subtotal; }
    public double getDeliveryCharge() { return deliveryCharge; }
    public void setDeliveryCharge(double deliveryCharge) { this.deliveryCharge = deliveryCharge; }
    public double getTax() { return tax; }
    public void setTax(double tax) { this.tax = tax; }
    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    public List<OrderItem> getItems() { return items; }
    public void setItems(List<OrderItem> items) { this.items = items; }
    public Address getAddress() { return address; }
    public void setAddress(Address address) { this.address = address; }
    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
    public int getUserOrderNo() { return userOrderNo; }
    public void setUserOrderNo(int userOrderNo) { this.userOrderNo = userOrderNo; }

    public String getOrderCode() {
        return String.format("FH-%04d", id);
    }

    @Override
    public String toString() {
        return "Order{" +
                "id=" + id +
                ", userId=" + userId +
                ", total=" + total +
                ", status='" + status + '\'' +
                '}';
    }
}
