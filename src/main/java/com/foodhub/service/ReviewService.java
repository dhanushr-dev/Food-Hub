package com.foodhub.service;

import com.foodhub.dao.ReviewDAO;
import com.foodhub.model.Review;

import java.util.List;

public class ReviewService {
    private final ReviewDAO reviewDAO = new ReviewDAO();

    public String addReview(int userId, int foodId, String userName, int rating, String comment) {
        if (rating < 1 || rating > 5) {
            return "Rating must be between 1 and 5 stars.";
        }
        if (comment == null || comment.trim().isEmpty()) {
            return "Review comment cannot be empty.";
        }
        if (comment.length() > 500) {
            return "Review comment must be less than 500 characters.";
        }

        Review review = new Review();
        review.setUserId(userId);
        review.setFoodId(foodId);
        review.setUserName(userName);
        review.setRating(rating);
        review.setComment(comment.trim());

        boolean success = reviewDAO.addReview(review);
        return success ? null : "Failed to post review. Please try again.";
    }

    public List<Review> getReviewsForFood(int foodId) {
        return reviewDAO.getReviewsByFoodId(foodId);
    }
}
