package com.foodhub.controller.customer;

import com.foodhub.dao.WishlistDAO;
import com.foodhub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/customer/wishlist/toggle")
public class ToggleWishlistServlet extends HttpServlet {
    private WishlistDAO wishlistDAO;

    @Override
    public void init() throws ServletException {
        wishlistDAO = new WishlistDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Unauthorized. Please login.\"}");
            return;
        }

        String foodIdParam = request.getParameter("foodId");
        if (foodIdParam == null || foodIdParam.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Missing foodId.\"}");
            return;
        }

        try {
            int foodId = Integer.parseInt(foodIdParam);
            String action;
            if (wishlistDAO.isWishlisted(user.getId(), foodId)) {
                wishlistDAO.removeFromWishlist(user.getId(), foodId);
                action = "removed";
            } else {
                wishlistDAO.addToWishlist(user.getId(), foodId);
                action = "added";
            }

            response.setContentType("application/json");
            response.getWriter().write("{\"status\":\"success\", \"action\":\"" + action + "\"}");
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Invalid foodId format.\"}");
        }
    }
}
