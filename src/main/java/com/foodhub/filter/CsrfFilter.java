package com.foodhub.filter;

import com.foodhub.util.CsrfUtil;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Set;

@WebFilter(urlPatterns = {"/*"})
public class CsrfFilter implements Filter {

    private static final Set<String> EXEMPT_POST_PATHS = Set.of("/login", "/register", "/admin-login");

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        if (session != null && (session.getAttribute("user") != null || session.getAttribute("admin") != null)) {
            CsrfUtil.ensureToken(session);
        }

        if ("POST".equalsIgnoreCase(httpRequest.getMethod())) {
            String servletPath = httpRequest.getServletPath();
            if (!EXEMPT_POST_PATHS.contains(servletPath)
                    && session != null
                    && (session.getAttribute("user") != null || session.getAttribute("admin") != null)
                    && !CsrfUtil.validateToken(httpRequest)) {
                httpRequest.getRequestDispatcher("/WEB-INF/views/error/unauthorized.jsp")
                        .forward(httpRequest, httpResponse);
                return;
            }
        }

        chain.doFilter(request, response);
    }
}
