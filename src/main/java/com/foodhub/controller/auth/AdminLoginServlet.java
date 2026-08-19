package com.foodhub.controller.auth;

import com.foodhub.model.Admin;
import com.foodhub.service.AdminService;
import com.foodhub.util.CsrfUtil;
import com.foodhub.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {
    private AdminService adminService;

    @Override
    public void init() throws ServletException {
        adminService = new AdminService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("admin") != null) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        } else {
            com.foodhub.util.CsrfUtil.ensureToken(request.getSession());
            request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
            return;
        }

        Admin admin = adminService.login(email, password);

        if (admin == null) {
            request.setAttribute("error", "Invalid admin credentials.");
            request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
        } else {
            HttpSession session = SessionUtil.rotateSession(request);
            session.setAttribute("admin", admin);
            CsrfUtil.generateToken(session);
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }
}
