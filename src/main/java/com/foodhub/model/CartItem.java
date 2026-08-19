package com.foodhub.model;

public class CartItem {
    private int id;
    private int cartId;
    private int foodId;
    private int quantity;
    private transient FoodItem foodItem;

    public CartItem() {
    }

    public CartItem(int id, int cartId, int foodId, int quantity, FoodItem foodItem) {
        this.id = id;
        this.cartId = cartId;
        this.foodId = foodId;
        this.quantity = quantity;
        this.foodItem = foodItem;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getCartId() { return cartId; }
    public void setCartId(int cartId) { this.cartId = cartId; }
    public int getFoodId() { return foodId; }
    public void setFoodId(int foodId) { this.foodId = foodId; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public FoodItem getFoodItem() { return foodItem; }
    public void setFoodItem(FoodItem foodItem) { this.foodItem = foodItem; }

    @Override
    public String toString() {
        return "CartItem{" +
                "id=" + id +
                ", cartId=" + cartId +
                ", foodId=" + foodId +
                ", quantity=" + quantity +
                '}';
    }
}
