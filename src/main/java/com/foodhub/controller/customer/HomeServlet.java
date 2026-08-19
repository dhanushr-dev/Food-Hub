package com.foodhub.controller.customer;

import com.foodhub.model.FoodItem;
import com.foodhub.model.Category;
import com.foodhub.service.FoodService;
import com.foodhub.service.CategoryService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private FoodService foodService;
    private CategoryService categoryService;

    @Override
    public void init() throws ServletException {
        foodService = new FoodService();
        categoryService = new CategoryService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Category> categories = categoryService.getActive();
        List<FoodItem> popularFoods = foodService.getPopular(8);
        List<FoodItem> availableFoods = foodService.getAvailable();
        
        List<FoodItem> featuredFoods = availableFoods;
        if (availableFoods != null && availableFoods.size() > 4) {
            featuredFoods = availableFoods.subList(0, 4);
        }

        request.setAttribute("categories", categories);
        request.setAttribute("popularFoods", popularFoods);
        request.setAttribute("featuredFoods", featuredFoods);

        request.getRequestDispatcher("/WEB-INF/views/customer/home.jsp").forward(request, response);
    }
}
