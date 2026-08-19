package com.foodhub.controller.customer;

import com.foodhub.model.Cart;
import com.foodhub.model.Coupon;
import com.foodhub.model.User;
import com.foodhub.service.CartService;
import com.foodhub.service.CouponService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/customer/cart")
public class CartServlet extends HttpServlet {
    private CartService cartService;
    private CouponService couponService;

    @Override
    public void init() throws ServletException {
        cartService = new CartService();
        couponService = new CouponService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Cart cart = cartService.getCart(user.getId());
        double subtotal = cartService.calculateSubtotal(cart);
        
        Coupon appliedCoupon = (Coupon) request.getSession().getAttribute("appliedCoupon");
        double discount = 0.0;
        if (appliedCoupon != null) {
            discount = couponService.calculateDiscount(appliedCoupon, subtotal);
            if (discount == 0.0) { // Coupon no longer eligible
                request.getSession().removeAttribute("appliedCoupon");
            }
        }

        double deliveryCharge = cartService.calculateDeliveryCharge(subtotal - discount);
        double tax = cartService.calculateTax(subtotal - discount);
        double total = cartService.calculateTotal(subtotal - discount, deliveryCharge, tax);

        List<Coupon> activeCoupons = couponService.getActiveCoupons();

        request.setAttribute("cart", cart);
        request.setAttribute("subtotal", subtotal);
        request.setAttribute("discount", discount);
        request.setAttribute("deliveryCharge", deliveryCharge);
        request.setAttribute("tax", tax);
        request.setAttribute("total", total);
        request.setAttribute("activeCoupons", activeCoupons);
        
        int count = cartService.getCartItemCount(user.getId());
        request.getSession().setAttribute("cartItemCount", count);

        request.getRequestDispatcher("/WEB-INF/views/customer/cart.jsp").forward(request, response);
    }
}
