package com.foodhub.controller.customer;

import com.foodhub.model.User;
import com.foodhub.model.WalletTransaction;
import com.foodhub.service.UserService;
import com.foodhub.service.WalletService;
import com.foodhub.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/customer/profile")
public class ProfileServlet extends HttpServlet {
    private UserService userService;
    private WalletService walletService;

    @Override
    public void init() throws ServletException {
        userService = new UserService();
        walletService = new WalletService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User sessionUser = (User) request.getSession().getAttribute("user");
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = userService.getUserById(sessionUser.getId());
        List<WalletTransaction> transactions = walletService.getUserTransactions(user.getId());
        
        request.setAttribute("user", user);
        request.setAttribute("walletTransactions", transactions);
        request.getRequestDispatcher("/WEB-INF/views/customer/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        User sessionUser = (User) request.getSession().getAttribute("user");
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        User updatedUser = new User();
        updatedUser.setId(sessionUser.getId());
        updatedUser.setName(name);
        updatedUser.setPhone(phone);
        updatedUser.setAddress(address);
        
        String error = userService.updateProfile(updatedUser);
        
        User refreshedUser = userService.getUserById(sessionUser.getId());
        if (error != null) {
            request.setAttribute("error", error);
        } else {
            request.getSession().setAttribute("user", refreshedUser);
            request.setAttribute("success", "Profile updated!");
        }
        
        List<WalletTransaction> transactions = walletService.getUserTransactions(refreshedUser.getId());
        request.setAttribute("user", refreshedUser);
        request.setAttribute("walletTransactions", transactions);
        
        request.getRequestDispatcher("/WEB-INF/views/customer/profile.jsp").forward(request, response);
    }
}
