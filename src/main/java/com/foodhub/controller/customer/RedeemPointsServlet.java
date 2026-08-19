package com.foodhub.controller.customer;

import com.foodhub.model.User;
import com.foodhub.service.UserService;
import com.foodhub.service.WalletService;
import com.foodhub.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/customer/redeem-points")
public class RedeemPointsServlet extends HttpServlet {
    private WalletService walletService;
    private UserService userService;

    @Override
    public void init() throws ServletException {
        walletService = new WalletService();
        userService = new UserService();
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

        String pointsStr = request.getParameter("points");
        try {
            int points = Integer.parseInt(pointsStr);
            String error = walletService.redeemPoints(user.getId(), points);
            if (error != null) {
                session.setAttribute("profileError", error);
            } else {
                // Refresh user in session
                User updatedUser = userService.getUserById(user.getId());
                session.setAttribute("user", updatedUser);

                session.setAttribute("profileSuccess", "Successfully redeemed " + points + " points for wallet credit!");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("profileError", "Invalid points number.");
        }

        response.sendRedirect(request.getContextPath() + "/customer/profile");
    }
}
