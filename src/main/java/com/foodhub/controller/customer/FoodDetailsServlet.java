package com.foodhub.controller.customer;

import com.foodhub.model.FoodItem;
import com.foodhub.model.Review;
import com.foodhub.service.FoodService;
import com.foodhub.service.ReviewService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/food-details")
public class FoodDetailsServlet extends HttpServlet {
    private FoodService foodService;
    private ReviewService reviewService;

    @Override
    public void init() throws ServletException {
        foodService = new FoodService();
        reviewService = new ReviewService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                FoodItem food = foodService.getById(id);
                if (food != null) {
                    List<Review> reviews = reviewService.getReviewsForFood(id);
                    request.setAttribute("food", food);
                    request.setAttribute("reviews", reviews);
                    request.getRequestDispatcher("/WEB-INF/views/customer/food-details.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // Ignore and redirect
            }
        }
        response.sendRedirect(request.getContextPath() + "/menu");
    }
}
