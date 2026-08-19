package com.foodhub.model;

import java.sql.Timestamp;

public class FoodItem {
    private int id;
    private int adminId = 1;
    private String name;
    private String description;
    private String ingredients;
    private double price;
    private int categoryId;
    private transient String categoryName;
    private String image;
    private boolean isVeg;
    private boolean isAvailable = true;
    private double rating;
    private Timestamp createdAt;

    public FoodItem() {
    }

    public FoodItem(int id, int adminId, String name, String description, String ingredients, double price, int categoryId, String categoryName, String image, boolean isVeg, boolean isAvailable, double rating, Timestamp createdAt) {
        this.id = id;
        this.adminId = adminId;
        this.name = name;
        this.description = description;
        this.ingredients = ingredients;
        this.price = price;
        this.categoryId = categoryId;
        this.categoryName = categoryName;
        this.image = image;
        this.isVeg = isVeg;
        this.isAvailable = isAvailable;
        this.rating = rating;
        this.createdAt = createdAt;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getAdminId() { return adminId; }
    public void setAdminId(int adminId) { this.adminId = adminId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getIngredients() { return ingredients; }
    public void setIngredients(String ingredients) { this.ingredients = ingredients; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public boolean isVeg() { return isVeg; }
    public void setVeg(boolean veg) { isVeg = veg; }
    public boolean isAvailable() { return isAvailable; }
    public void setAvailable(boolean available) { isAvailable = available; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "FoodItem{" +
                "id=" + id +
                ", adminId=" + adminId +
                ", name='" + name + '\'' +
                ", price=" + price +
                ", categoryId=" + categoryId +
                ", isAvailable=" + isAvailable +
                '}';
    }
}
