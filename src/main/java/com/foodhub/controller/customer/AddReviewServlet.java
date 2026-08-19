package com.foodhub.controller.customer;

import com.foodhub.model.User;
import com.foodhub.service.ReviewService;
import com.foodhub.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/customer/add-review")
public class AddReviewServlet extends HttpServlet {
    private ReviewService reviewService;

    @Override
    public void init() throws ServletException {
        reviewService = new ReviewService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF Token");
            return;
        }

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String foodIdStr = request.getParameter("foodId");
        String ratingStr = request.getParameter("rating");
        String comment = request.getParameter("comment");

        try {
            int foodId = Integer.parseInt(foodIdStr);
            int rating = Integer.parseInt(ratingStr);

            String error = reviewService.addReview(user.getId(), foodId, user.getName(), rating, comment);
            if (error != null) {
                request.getSession().setAttribute("reviewError", error);
            } else {
                request.getSession().setAttribute("reviewSuccess", "Thank you! Your review has been posted.");
            }
            response.sendRedirect(request.getContextPath() + "/food-details?id=" + foodId);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/menu");
        }
    }
}
