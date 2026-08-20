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
import java.util.stream.Collectors;
import java.util.Comparator;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private FoodService foodService;
    private CategoryService categoryService;

    @Override
    public void init() throws ServletException {
        foodService = new FoodService();
        categoryService = new CategoryService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        String categoryIdStr = request.getParameter("categoryId");
        String sortBy = request.getParameter("sortBy");
        String vegOnlyStr = request.getParameter("vegOnly");
        
        boolean vegOnly = "true".equals(vegOnlyStr);
        
        List<FoodItem> foods;

        if (keyword != null && !keyword.trim().isEmpty()) {
            foods = foodService.search(keyword);
        } else if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                int categoryId = Integer.parseInt(categoryIdStr);
                foods = foodService.getByCategory(categoryId);
            } catch (NumberFormatException e) {
                foods = foodService.getAvailable();
            }
        } else {
            foods = foodService.getAvailable();
        }

        if (vegOnly && foods != null) {
            foods = foods.stream().filter(FoodItem::isVeg).collect(Collectors.toList());
        }

        if (sortBy != null && foods != null) {
            switch (sortBy) {
                case "price_low":
                    foods.sort(Comparator.comparing(FoodItem::getPrice));
                    break;
                case "price_high":
                    foods.sort(Comparator.comparing(FoodItem::getPrice).reversed());
                    break;
                case "rating":
                    foods.sort(Comparator.comparing(FoodItem::getRating).reversed());
                    break;
            }
        }

        List<Category> categories = categoryService.getActive();

        request.setAttribute("foods", foods);
        request.setAttribute("categories", categories);
        request.setAttribute("keyword", keyword);
        request.setAttribute("categoryId", categoryIdStr);
        request.setAttribute("sortBy", sortBy);
        request.setAttribute("vegOnly", vegOnly);

        com.foodhub.model.User user = (com.foodhub.model.User) request.getSession().getAttribute("user");
        if (user != null) {
            com.foodhub.dao.WishlistDAO wishlistDAO = new com.foodhub.dao.WishlistDAO();
            java.util.List<Integer> wishlistFoodIds = wishlistDAO.getWishlistByUser(user.getId())
                .stream().map(FoodItem::getId).collect(Collectors.toList());
            request.setAttribute("wishlistFoodIds", wishlistFoodIds);
        }

        request.getRequestDispatcher("/WEB-INF/views/customer/menu.jsp").forward(request, response);
    }
}
