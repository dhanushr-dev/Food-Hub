<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Food - FoodHub Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css?v=6.0">
</head>
<body class="admin-body">
<div class="admin-layout">
    <!-- Sidebar -->
    <aside class="admin-sidebar" id="adminSidebar">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-brand">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:34px; width:34px; border-radius:8px; object-fit:cover; vertical-align:middle; margin-right:0.4rem;"> FoodHub Admin
        </a>
        <div class="sidebar-menu">
            <div class="menu-label">Main Navigation</div>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link">
                <span class="menu-icon">📊</span> Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/admin/foods" class="sidebar-link active">
                <span class="menu-icon">🍕</span> Food Items
            </a>
            <a href="${pageContext.request.contextPath}/admin/categories" class="sidebar-link">
                <span class="menu-icon">📂</span> Categories
            </a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="sidebar-link">
                <span class="menu-icon">📦</span> Customer Orders
            </a>
            <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link">
                <span class="menu-icon">👥</span> Customer Users
            </a>
        </div>
        <div class="sidebar-footer">
            <form action="${pageContext.request.contextPath}/admin-logout" method="post">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <button type="submit" class="sidebar-logout-btn">
                    <span>🚪</span> Logout
                </button>
            </form>
        </div>
    </aside>

    <!-- Main Content Area -->
    <div class="admin-main">
        <!-- Top Bar Header -->
        <header class="admin-topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle Navigation">☰</button>
                <div class="admin-title-badge">
                    Admin / Foods / <span>Add New Food</span>
                </div>
            </div>
            <div class="topbar-right">
                <button type="button" class="theme-toggle-btn btn btn-outline btn-sm" style="padding:0.35rem 0.8rem; border-radius:50px; font-weight:700;">🌙 Dark</button>
                <div class="admin-profile">
                    <div class="admin-avatar">
                        <c:out value="${empty sessionScope.admin.name ? 'A' : sessionScope.admin.name.substring(0,1)}"/>
                    </div>
                    <div class="admin-info">
                        <span class="admin-name"><c:out value="${sessionScope.admin.name}"/></span>
                        <span class="admin-email" style="font-size:0.75rem; color:#94A3B8; display:block;"><c:out value="${sessionScope.admin.email}"/></span>
                    </div>
                </div>
            </div>

        </header>

        <!-- Main Content -->
        <main class="admin-content">
            <div class="admin-page-header">
                <div class="admin-page-title">
                    <h1>Add New Food Item</h1>
                    <p>Create a new dish entry in your FoodHub menu catalogue.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/foods" class="btn btn-outline" style="padding:0.6rem 1.25rem;">
                    &larr; Back to Catalogue
                </a>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger" style="margin-bottom:1.5rem;"><c:out value="${error}"/></div>
            </c:if>

            <div class="admin-form-container">
                <form action="${pageContext.request.contextPath}/admin/foods" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="add">
                    
                    <div class="admin-form-group">
                        <label for="name">Dish Name *</label>
                        <input type="text" id="name" name="name" class="admin-form-control" value="<c:out value='${food.name}'/>" placeholder="e.g. Paneer Butter Masala" required>
                    </div>
                    
                    <div class="admin-form-group">
                        <label for="description">Description</label>
                        <textarea id="description" name="description" class="admin-form-control" rows="3" placeholder="Taste notes, flavor profile..."><c:out value="${food.description}"/></textarea>
                    </div>
                    
                    <div class="admin-form-group">
                        <label for="ingredients">Key Ingredients</label>
                        <textarea id="ingredients" name="ingredients" class="admin-form-control" rows="2" placeholder="e.g. Cottage cheese, Tomatoes, Cream, Butter, Spices"><c:out value="${food.ingredients}"/></textarea>
                    </div>
                    
                    <div class="form-grid-2">
                        <div class="admin-form-group">
                            <label for="price">Price (₹) *</label>
                            <input type="number" id="price" name="price" class="admin-form-control" step="0.01" min="0.01" value="<c:out value='${food.price}'/>" placeholder="249.00" required>
                        </div>
                        
                        <div class="admin-form-group">
                            <label for="categoryId">Category *</label>
                            <select id="categoryId" name="categoryId" class="admin-form-control" required>
                                <option value="">Select Category</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${food.categoryId == cat.id ? 'selected' : ''}><c:out value="${cat.name}"/></option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    
                    <div class="admin-form-group">
                        <label for="image">Image URL *</label>
                        <input type="text" id="image" name="image" class="admin-form-control" value="<c:out value='${food.image}'/>" placeholder="https://images.unsplash.com/..." required oninput="document.getElementById('img-preview').src = this.value; document.getElementById('img-preview-box').style.display='block';">
                        <div id="img-preview-box" style="margin-top: 10px; ${not empty food.image ? '' : 'display:none;'}">
                            <img id="img-preview" src="${not empty food.image ? food.image : ''}" alt="Preview" style="max-width: 220px; max-height: 140px; border-radius: 10px; object-fit: cover; border: 1px solid #E2E8F0;">
                        </div>
                    </div>
                    
                    <div class="form-grid-2" style="margin-bottom:1.5rem;">
                        <div class="admin-form-group">
                            <label for="rating">Initial Rating (0.0 to 5.0)</label>
                            <input type="number" id="rating" name="rating" class="admin-form-control" step="0.1" min="0" max="5" value="${empty food.rating ? '4.5' : food.rating}">
                        </div>
                        
                        <div class="admin-form-group" style="display:flex; flex-direction:column; justify-content:center; gap:0.5rem;">
                            <label style="display: flex; align-items: center; gap: 0.5rem; cursor:pointer;">
                                <input type="checkbox" name="isVeg" value="true" ${food.veg ? 'checked' : ''} style="width:18px; height:18px;"> Is Vegetarian
                            </label>
                            <label style="display: flex; align-items: center; gap: 0.5rem; cursor:pointer;">
                                <input type="checkbox" name="isAvailable" value="true" ${(food == null || food.available) ? 'checked' : ''} style="width:18px; height:18px;"> Available in Stock
                            </label>
                        </div>
                    </div>
                    
                    <div style="display:flex; gap:1rem;">
                        <button type="submit" class="btn btn-primary" style="padding:0.8rem 1.75rem;">Save Dish to Menu</button>
                        <a href="${pageContext.request.contextPath}/admin/foods" class="btn btn-outline" style="padding:0.8rem 1.5rem;">Cancel</a>
                    </div>
                </form>
            </div>
        </main>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
</body>
</html>
