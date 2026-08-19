package com.foodhub.controller.admin;

import com.foodhub.model.Admin;
import com.foodhub.model.FoodItem;
import com.foodhub.service.CategoryService;
import com.foodhub.service.FoodService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/foods")
public class AdminFoodServlet extends HttpServlet {
    private final FoodService foodService = new FoodService();
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Admin admin = (Admin) request.getSession().getAttribute("admin");
        int adminId = (admin != null) ? admin.getId() : 1;

        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                request.setAttribute("categories", categoryService.getAll());
                request.getRequestDispatcher("/WEB-INF/views/admin/add-food.jsp").forward(request, response);
                break;
            case "edit":
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("food", foodService.getById(id));
                    request.setAttribute("categories", categoryService.getAll());
                    request.getRequestDispatcher("/WEB-INF/views/admin/edit-food.jsp").forward(request, response);
                } catch (NumberFormatException e) {
                    response.sendRedirect(request.getContextPath() + "/admin/foods");
                }
                break;
            default:
                String keyword = request.getParameter("keyword");
                if (keyword != null && !keyword.trim().isEmpty()) {
                    request.setAttribute("foods", foodService.search(keyword));
                    request.setAttribute("keyword", keyword);
                } else {
                    request.setAttribute("foods", foodService.getAllByAdminId(adminId));
                }
                request.getRequestDispatcher("/WEB-INF/views/admin/foods.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        Admin admin = (Admin) request.getSession().getAttribute("admin");
        int adminId = (admin != null) ? admin.getId() : 1;

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/admin/foods");
            return;
        }

        try {
            switch (action) {
                case "add": {
                    FoodItem food = extractFoodFromRequest(request, adminId);
                    String error = foodService.addFood(food);
                    if (error != null) {
                        request.setAttribute("error", error);
                        request.setAttribute("food", food);
                        request.setAttribute("categories", categoryService.getAll());
                        request.getRequestDispatcher("/WEB-INF/views/admin/add-food.jsp").forward(request, response);
                    } else {
                        request.getSession().setAttribute("success", "Food added successfully!");
                        response.sendRedirect(request.getContextPath() + "/admin/foods");
                    }
                    break;
                }
                case "update": {
                    FoodItem food = extractFoodFromRequest(request, adminId);
                    food.setId(Integer.parseInt(request.getParameter("id")));
                    foodService.updateFood(food);
                    request.getSession().setAttribute("success", "Food updated successfully!");
                    response.sendRedirect(request.getContextPath() + "/admin/foods");
                    break;
                }
                case "delete": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    foodService.deleteFood(id);
                    request.getSession().setAttribute("success", "Food deleted successfully!");
                    response.sendRedirect(request.getContextPath() + "/admin/foods");
                    break;
                }
                case "toggle": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    foodService.toggleAvailability(id);
                    response.sendRedirect(request.getContextPath() + "/admin/foods");
                    break;
                }
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/foods");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("error", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/foods");
        }
    }

    private FoodItem extractFoodFromRequest(HttpServletRequest request, int adminId) {
        FoodItem food = new FoodItem();
        food.setAdminId(adminId);
        food.setName(request.getParameter("name"));
        food.setDescription(request.getParameter("description"));
        food.setIngredients(request.getParameter("ingredients"));
        
        try {
            food.setPrice(Double.parseDouble(request.getParameter("price")));
        } catch (NumberFormatException e) {
            food.setPrice(0.0);
        }
        
        try {
            food.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        } catch (NumberFormatException e) {
            food.setCategoryId(0);
        }
        
        food.setImage(request.getParameter("image"));
        food.setVeg(request.getParameter("isVeg") != null);
        food.setAvailable(request.getParameter("isAvailable") != null);
        
        String ratingStr = request.getParameter("rating");
        if (ratingStr != null && !ratingStr.trim().isEmpty()) {
            try {
                food.setRating(Double.parseDouble(ratingStr));
            } catch (NumberFormatException e) {
                food.setRating(0.0);
            }
        } else {
            food.setRating(0.0);
        }
        
        return food;
    }
}
