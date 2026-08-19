package com.foodhub.controller.admin;

import com.foodhub.dao.FoodDAO;
import com.foodhub.dao.OrderDAO;
import com.foodhub.model.Admin;
import com.foodhub.service.CategoryService;
import com.foodhub.service.FoodService;
import com.foodhub.service.OrderService;
import com.foodhub.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();
    private final UserService userService = new UserService();
    private final FoodService foodService = new FoodService();
    private final CategoryService categoryService = new CategoryService();
    private final FoodDAO foodDAO = new FoodDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Admin admin = (Admin) request.getSession().getAttribute("admin");
        int adminId = (admin != null) ? admin.getId() : 1;

        Map<String, Object> stats = orderService.getDashboardStatsByAdminId(adminId);
        int totalUsers = userService.getTotalUsers();
        int totalFoods = foodService.getTotalFoodsByAdminId(adminId);
        int totalCategories = categoryService.getTotalCategories();

        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalFoods", totalFoods);
        request.setAttribute("totalCategories", totalCategories);
        
        if (stats != null) {
            for (Map.Entry<String, Object> entry : stats.entrySet()) {
                request.setAttribute(entry.getKey(), entry.getValue());
            }
        }

        List<Double> weeklyRevenue = orderDAO.getWeeklyRevenueByAdminId(adminId);
        Map<String, Integer> catDist = foodDAO.getCategoryDistributionByAdminId(adminId);

        StringBuilder revDataJson = new StringBuilder("[");
        for (int i = 0; i < weeklyRevenue.size(); i++) {
            revDataJson.append(weeklyRevenue.get(i));
            if (i < weeklyRevenue.size() - 1) revDataJson.append(",");
        }
        revDataJson.append("]");

        StringBuilder catLabelsJson = new StringBuilder("[");
        StringBuilder catDataJson = new StringBuilder("[");
        int idx = 0;
        for (Map.Entry<String, Integer> entry : catDist.entrySet()) {
            catLabelsJson.append("'").append(entry.getKey().replace("'", "\\'")).append("'");
            catDataJson.append(entry.getValue());
            if (idx < catDist.size() - 1) {
                catLabelsJson.append(",");
                catDataJson.append(",");
            }
            idx++;
        }
        catLabelsJson.append("]");
        catDataJson.append("]");

        request.setAttribute("revenueDataJson", revDataJson.toString());
        request.setAttribute("categoryLabelsJson", catLabelsJson.toString());
        request.setAttribute("categoryDataJson", catDataJson.toString());

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
