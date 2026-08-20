package com.foodhub.service;

import com.foodhub.dao.UserDAO;
import com.foodhub.dao.WalletDAO;
import com.foodhub.model.User;
import com.foodhub.model.WalletTransaction;

import java.util.List;

public class WalletService {
    private final UserDAO userDAO = new UserDAO();
    private final WalletDAO walletDAO = new WalletDAO();

    /**
     * Customer earns 1 Reward Point for every ₹10 spent on an order.
     */
    public void earnPointsOnOrder(int userId, double orderTotal) {
        if (orderTotal <= 0) return;
        int pointsEarned = (int) (orderTotal / 10.0);
        if (pointsEarned <= 0) return;

        User user = userDAO.findById(userId);
        if (user != null) {
            int newPoints = user.getRewardPoints() + pointsEarned;
            userDAO.updateWalletAndPoints(userId, user.getWalletBalance(), newPoints);

            WalletTransaction tx = new WalletTransaction();
            tx.setUserId(userId);
            tx.setAmount(pointsEarned);
            tx.setType("EARNED_POINTS");
            tx.setDescription("Earned " + pointsEarned + " reward points for order");
            walletDAO.addTransaction(tx);
        }
    }

    /**
     * Redeem 10 Reward Points = ₹5.00 Wallet Credit.
     */
    public String redeemPoints(int userId, int pointsToRedeem) {
        if (pointsToRedeem < 10) {
            return "Minimum 10 points required for redemption.";
        }
        if (pointsToRedeem % 10 != 0) {
            return "Points to redeem must be in multiples of 10.";
        }

        User user = userDAO.findById(userId);
        if (user == null) {
            return "User not found.";
        }
        if (user.getRewardPoints() < pointsToRedeem) {
            return "Insufficient reward points balance.";
        }

        double creditAmount = (pointsToRedeem / 10.0) * 5.0; // 10 pts = ₹5
        int remainingPoints = user.getRewardPoints() - pointsToRedeem;
        double newWalletBalance = user.getWalletBalance() + creditAmount;

        userDAO.updateWalletAndPoints(userId, newWalletBalance, remainingPoints);

        WalletTransaction tx = new WalletTransaction();
        tx.setUserId(userId);
        tx.setAmount(creditAmount);
        tx.setType("REDEEMED_POINTS");
        tx.setDescription("Redeemed " + pointsToRedeem + " points for ₹" + String.format("%.2f", creditAmount) + " wallet credit");
        walletDAO.addTransaction(tx);

        return null;
    }

    public void refundWallet(int userId, double amount, int orderId) {
        if (amount <= 0) return;
        User user = userDAO.findById(userId);
        if (user != null) {
            double newBalance = user.getWalletBalance() + amount;
            userDAO.updateWalletAndPoints(userId, newBalance, user.getRewardPoints());

            WalletTransaction tx = new WalletTransaction();
            tx.setUserId(userId);
            tx.setAmount(amount);
            tx.setType("REFUND");
            tx.setDescription("Refund for cancelled order #" + orderId);
            walletDAO.addTransaction(tx);
        }
    }

    public List<WalletTransaction> getUserTransactions(int userId) {
        return walletDAO.getTransactionsByUserId(userId);
    }
}
