package com.foodhub.controller.customer;

import com.foodhub.model.Cart;
import com.foodhub.model.Coupon;
import com.foodhub.model.User;
import com.foodhub.service.CartService;
import com.foodhub.service.CouponService;
import com.foodhub.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/customer/apply-coupon")
public class ApplyCouponServlet extends HttpServlet {
    private CartService cartService;
    private CouponService couponService;

    @Override
    public void init() throws ServletException {
        cartService = new CartService();
        couponService = new CouponService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF Token");
            return;
        }

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("remove".equalsIgnoreCase(action)) {
            session.removeAttribute("appliedCoupon");
            session.setAttribute("cartSuccess", "Coupon removed successfully.");
            response.sendRedirect(request.getContextPath() + "/customer/cart");
            return;
        }

        String code = request.getParameter("couponCode");
        Cart cart = cartService.getCart(user.getId());
        double subtotal = (cart != null) ? cartService.calculateSubtotal(cart) : 0.0;


        Coupon coupon = couponService.validateAndGetCoupon(code, subtotal);
        if (coupon != null) {
            session.setAttribute("appliedCoupon", coupon);
            session.setAttribute("cartSuccess", "Coupon '" + coupon.getCode() + "' applied successfully!");
        } else {
            session.setAttribute("cartError", "Invalid or ineligible coupon code.");
        }

        response.sendRedirect(request.getContextPath() + "/customer/cart");
    }
}
