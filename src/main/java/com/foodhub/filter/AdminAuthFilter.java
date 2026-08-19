package com.foodhub.filter;

import com.foodhub.dao.AdminDAO;
import com.foodhub.model.Admin;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {"/admin/*"})
public class AdminAuthFilter implements Filter {
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization if needed
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        if (session == null || session.getAttribute("admin") == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin-login");
            return;
        }

        Admin sessionAdmin = (Admin) session.getAttribute("admin");
        Admin dbAdmin = adminDAO.findById(sessionAdmin.getId());

        // If admin was deleted or no longer exists in DB, invalidate session
        if (dbAdmin == null) {
            session.invalidate();
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin-login");
            return;
        }

        // Refresh admin details in session
        session.setAttribute("admin", dbAdmin);

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Cleanup if needed
    }
}
