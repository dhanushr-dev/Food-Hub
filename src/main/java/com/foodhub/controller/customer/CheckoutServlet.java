package com.foodhub.controller.customer;

import com.foodhub.model.Cart;
import com.foodhub.model.User;
import com.foodhub.service.CartService;
import com.foodhub.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/customer/checkout")
public class CheckoutServlet extends HttpServlet {
    private CartService cartService;
    private OrderService orderService;

    @Override
    public void init() throws ServletException {
        cartService = new CartService();
        orderService = new OrderService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        Cart cart = cartService.getCart(user.getId());
        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/customer/cart");
            return;
        }
        
        double subtotal = cartService.calculateSubtotal(cart);
        double deliveryCharge = cartService.calculateDeliveryCharge(subtotal);
        double tax = cartService.calculateTax(subtotal);
        double total = cartService.calculateTotal(subtotal, deliveryCharge, tax);

        request.setAttribute("cart", cart);
        request.setAttribute("subtotal", subtotal);
        request.setAttribute("deliveryCharge", deliveryCharge);
        request.setAttribute("tax", tax);
        request.setAttribute("total", total);

        request.getRequestDispatcher("/WEB-INF/views/customer/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        User user = (User) request.getSession().getAttribute("user");
        
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String addressLine = request.getParameter("addressLine");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");
        String notes = request.getParameter("notes");
        String paymentMethod = request.getParameter("paymentMethod");
        
        if (name == null || name.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            addressLine == null || addressLine.trim().isEmpty() ||
            city == null || city.trim().isEmpty() ||
            pincode == null || pincode.trim().isEmpty()) {
            
            request.setAttribute("error", "All fields are required.");
            doGet(request, response);
            return;
        }
        
        if (pincode.trim().length() != 6 || !pincode.matches("\\d{6}")) {
            request.setAttribute("error", "Pincode must be exactly 6 digits.");
            doGet(request, response);
            return;
        }
        
        try {
            int orderId = orderService.placeOrder(user.getId(), name, phone, addressLine, city, pincode, notes, paymentMethod);
            request.getSession().setAttribute("cartItemCount", 0);
            response.sendRedirect(request.getContextPath() + "/customer/order-success?id=" + orderId);
        } catch (Exception e) {
            request.setAttribute("error", "Failed to place order: " + e.getMessage());
            doGet(request, response);
        }
    }
}
