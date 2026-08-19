package com.foodhub.service;

import com.foodhub.dao.CartDAO;
import com.foodhub.dao.FoodDAO;
import com.foodhub.model.Cart;
import com.foodhub.model.CartItem;
import com.foodhub.model.FoodItem;

public class CartService {
    private final CartDAO cartDAO = new CartDAO();
    private final FoodDAO foodDAO = new FoodDAO();
    
    public String addToCart(int userId, int foodId, int quantity) {
        if (quantity <= 0) return "Quantity must be greater than zero.";
        
        FoodItem food = foodDAO.getById(foodId);
        if (food == null) return "Food item not found.";
        if (!food.isAvailable()) return "Food item is currently unavailable.";
        
        Cart cart = cartDAO.getOrCreateCart(userId);
        if (cart == null || cart.getId() <= 0) return "Failed to retrieve or create cart.";
        
        boolean success = cartDAO.addItem(cart.getId(), foodId, quantity);
        return success ? null : "Failed to add item to cart.";
    }
    
    public Cart getCart(int userId) {
        return cartDAO.getCartWithItems(userId);
    }
    
    public String updateQuantity(int userId, int cartItemId, int quantity) {
        if (quantity <= 0) return "Quantity must be greater than zero.";
        
        Cart cart = cartDAO.getCartWithItems(userId);
        if (cart == null || cart.getItems() == null) return "Cart not found.";
        
        boolean belongsToUser = false;
        for (CartItem item : cart.getItems()) {
            if (item.getId() == cartItemId) {
                belongsToUser = true;
                break;
            }
        }
        
        if (!belongsToUser) return "Invalid cart item.";
        
        boolean success = cartDAO.updateItemQuantity(cartItemId, quantity);
        return success ? null : "Failed to update item quantity.";
    }
    
    public boolean removeItem(int userId, int cartItemId) {
        Cart cart = cartDAO.getCartWithItems(userId);
        if (cart == null || cart.getItems() == null) return false;
        
        boolean belongsToUser = false;
        for (CartItem item : cart.getItems()) {
            if (item.getId() == cartItemId) {
                belongsToUser = true;
                break;
            }
        }
        
        if (!belongsToUser) return false;
        
        return cartDAO.removeItem(cartItemId);
    }
    
    public boolean clearCart(int userId) {
        Cart cart = cartDAO.getCartWithItems(userId);
        if (cart != null) {
            return cartDAO.clearCart(cart.getId());
        }
        return false;
    }
    
    public int getCartItemCount(int userId) {
        return cartDAO.getCartItemCount(userId);
    }
    
    public double calculateSubtotal(Cart cart) {
        double subtotal = 0.0;
        if (cart != null && cart.getItems() != null) {
            for (CartItem item : cart.getItems()) {
                if (item.getFoodItem() != null) {
                    subtotal += (item.getFoodItem().getPrice() * item.getQuantity());
                }
            }
        }
        return subtotal;
    }
    
    public double calculateDeliveryCharge(double subtotal) {
        return subtotal >= 500.0 ? 0.0 : 40.0;
    }
    
    public double calculateTax(double subtotal) {
        return Math.round(subtotal * 0.05 * 100.0) / 100.0;
    }
    
    public double calculateTotal(double subtotal, double deliveryCharge, double tax) {
        return Math.round((subtotal + deliveryCharge + tax) * 100.0) / 100.0;
    }
}
