package com.foodhub.controller.admin;

import com.foodhub.model.Category;
import com.foodhub.service.CategoryService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("categories", categoryService.getAll());
        
        String editIdStr = request.getParameter("editId");
        if (editIdStr != null && !editIdStr.trim().isEmpty()) {
            try {
                int editId = Integer.parseInt(editIdStr);
                request.setAttribute("editCategory", categoryService.getById(editId));
            } catch (NumberFormatException ignored) {}
        }
        
        request.getRequestDispatcher("/WEB-INF/views/admin/categories.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!com.foodhub.util.CsrfUtil.validateToken(request)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid CSRF token");
            return;
        }
        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            return;
        }

        try {
            switch (action) {
                case "add": {
                    Category category = new Category();
                    category.setName(request.getParameter("name"));
                    category.setDescription(request.getParameter("description"));
                    category.setImage(request.getParameter("image"));
                    category.setActive(request.getParameter("isActive") != null);
                    categoryService.addCategory(category);
                    request.getSession().setAttribute("success", "Category added successfully!");
                    break;
                }
                case "update": {
                    Category category = new Category();
                    category.setId(Integer.parseInt(request.getParameter("id")));
                    category.setName(request.getParameter("name"));
                    category.setDescription(request.getParameter("description"));
                    category.setImage(request.getParameter("image"));
                    category.setActive(request.getParameter("isActive") != null);
                    categoryService.updateCategory(category);
                    request.getSession().setAttribute("success", "Category updated successfully!");
                    break;
                }
                case "delete": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    try {
                        categoryService.deleteCategory(id);
                        request.getSession().setAttribute("success", "Category deleted successfully!");
                    } catch (Exception e) {
                        request.getSession().setAttribute("error", "Cannot delete category: " + e.getMessage());
                    }
                    break;
                }
            }
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}
