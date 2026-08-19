package com.foodhub.controller.admin;

import com.foodhub.model.Admin;
import com.foodhub.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Admin admin = (Admin) request.getSession().getAttribute("admin");
        int adminId = (admin != null) ? admin.getId() : 1;

        String action = request.getParameter("action");
        
        if ("details".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("order", orderService.getOrderById(id));
                request.getRequestDispatcher("/WEB-INF/views/admin/order-details.jsp").forward(request, response);
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/admin/orders");
            }
            return;
        }

        String status = request.getParameter("status");
        if (status != null && !status.trim().isEmpty() && !"All".equalsIgnoreCase(status)) {
            String normalizedStatus = normalizeStatus(status);
            request.setAttribute("orders", orderService.getOrdersByStatus(normalizedStatus));
            request.setAttribute("statusFilter", normalizedStatus);
        } else {
            request.setAttribute("orders", orderService.getAllOrdersByAdminId(adminId));
            request.setAttribute("statusFilter", "All");
        }
        
        request.getRequestDispatcher("/WEB-INF/views/admin/orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            try {
                int orderId = Integer.parseInt(request.getParameter("orderId"));
                String status = request.getParameter("status");
                orderService.updateStatus(orderId, status);
                request.getSession().setAttribute("success", "Order status updated!");
            } catch (Exception e) {
                request.getSession().setAttribute("error", "Error updating status.");
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }

    private String normalizeStatus(String status) {
        if (status == null) {
            return null;
        }
        return status.trim().toUpperCase().replace(' ', '_');
    }
}
