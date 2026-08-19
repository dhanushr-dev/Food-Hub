package com.foodhub.controller.customer;

import com.foodhub.model.User;
import com.foodhub.service.CartService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/customer/update-cart")
public class UpdateCartServlet extends HttpServlet {
    private CartService cartService;

    @Override
    public void init() throws ServletException {
        cartService = new CartService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
            int qty = Integer.parseInt(request.getParameter("quantity"));

            cartService.updateQuantity(user.getId(), cartItemId, qty);
            request.getSession().setAttribute("cartItemCount", cartService.getCartItemCount(user.getId()));
        } catch (NumberFormatException e) {
            // Ignore
        }
        
        response.sendRedirect(request.getContextPath() + "/customer/cart");
    }
}
