package com.foodhub.controller.admin;

import com.foodhub.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword != null && !keyword.trim().isEmpty()) {
            request.setAttribute("users", userService.searchUsers(keyword));
            request.setAttribute("keyword", keyword);
        } else {
            request.setAttribute("users", userService.getAllUsers());
        }
        request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        String action = request.getParameter("action");
        if ("toggle".equals(action)) {
            try {
                int userId = Integer.parseInt(request.getParameter("userId"));
                userService.toggleActive(userId);
                request.getSession().setAttribute("success", "User status updated!");
            } catch (Exception e) {
                request.getSession().setAttribute("error", "Error updating user.");
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/users");
    }
}
