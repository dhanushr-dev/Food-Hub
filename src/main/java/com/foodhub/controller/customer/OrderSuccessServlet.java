package com.foodhub.controller.customer;

import com.foodhub.model.Order;
import com.foodhub.model.User;
import com.foodhub.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/customer/order-success")
public class OrderSuccessServlet extends HttpServlet {
    private OrderService orderService;

    @Override
    public void init() throws ServletException {
        orderService = new OrderService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String idStr = request.getParameter("id");
        
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int orderId = Integer.parseInt(idStr);
                Order order = orderService.getOrderByIdForUser(orderId, user.getId());
                if (order != null) {
                    request.setAttribute("order", order);
                    request.getRequestDispatcher("/WEB-INF/views/customer/order-success.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // Ignore
            }
        }
        
        response.sendRedirect(request.getContextPath() + "/customer/orders");
    }
}
