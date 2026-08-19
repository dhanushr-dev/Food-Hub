package com.foodhub.controller.customer;

import com.foodhub.model.User;
import com.foodhub.service.CartService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/customer/add-to-cart")
public class AddToCartServlet extends HttpServlet {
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
            int foodId = Integer.parseInt(request.getParameter("foodId"));
            String qtyStr = request.getParameter("quantity");
            int qty = (qtyStr != null && !qtyStr.isEmpty()) ? Integer.parseInt(qtyStr) : 1;

            String result = cartService.addToCart(user.getId(), foodId, qty);
            
            request.getSession().setAttribute("cartItemCount", cartService.getCartItemCount(user.getId()));

            if (result != null) { // Error
                request.getSession().setAttribute("cartError", result);
                String referer = request.getHeader("referer");
                if (referer != null) {
                    response.sendRedirect(referer);
                } else {
                    response.sendRedirect(request.getContextPath() + "/menu");
                }
            } else {
                request.getSession().setAttribute("cartSuccess", "Item added to cart");
                response.sendRedirect(request.getContextPath() + "/customer/cart");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/menu");
        }
    }
}
