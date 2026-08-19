package com.foodhub.model;

import java.sql.Timestamp;

public class WalletTransaction {
    private int id;
    private int userId;
    private double amount;
    private String type; // EARNED_POINTS, REDEEMED_POINTS, WALLET_PAYMENT
    private String description;
    private Timestamp createdAt;

    public WalletTransaction() {
    }

    public WalletTransaction(int id, int userId, double amount, String type, String description, Timestamp createdAt) {
        this.id = id;
        this.userId = userId;
        this.amount = amount;
        this.type = type;
        this.description = description;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
