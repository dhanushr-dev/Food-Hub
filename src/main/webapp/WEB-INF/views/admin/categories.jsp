<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Categories - FoodHub Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=7.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css?v=7.0">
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
            <a href="${pageContext.request.contextPath}/admin/foods" class="sidebar-link">
                <span class="menu-icon">🍕</span> Food Items
            </a>
            <a href="${pageContext.request.contextPath}/admin/categories" class="sidebar-link active">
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
                    Admin / <span>Category Management</span>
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
                        <span class="admin-role">Super Administrator</span>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="admin-content">
            <div class="admin-page-header">
                <div class="admin-page-title">
                    <h1>Food Categories</h1>
                    <p>Organize dishes into menu sections and handle active statuses.</p>
                </div>
            </div>

            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success" style="margin-bottom:1.5rem;">
                    <c:out value="${sessionScope.success}"/>
                    <c:remove var="success" scope="session"/>
                </div>
            </c:if>
            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-danger" style="margin-bottom:1.5rem;">
                    <c:out value="${sessionScope.error}"/>
                    <c:remove var="error" scope="session"/>
                </div>
            </c:if>

            <div style="display: flex; gap: 2rem; flex-wrap: wrap;">
                <!-- Categories Table -->
                <div style="flex: 2; min-width: 320px;">
                    <div class="table-card">
                        <div class="table-responsive">
                            <table class="admin-table">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>Description</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="cat" items="${categories}">
                                        <tr>
                                            <td>
                                                <div style="display:flex; align-items:center; gap:0.75rem;">
                                                    <img src="<c:out value='${cat.image}'/>" alt="<c:out value='${cat.name}'/>" style="width: 44px; height: 44px; object-fit: cover; border-radius: 10px;" onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=100';">
                                                    <span class="category-item-name"><c:out value="${cat.name}"/></span>
                                                </div>
                                            </td>
                                            <td class="category-item-desc"><c:out value="${cat.description}"/></td>
                                            <td>
                                                <span class="badge-status ${cat.active ? 'badge-active' : 'badge-inactive'}">
                                                    ${cat.active ? 'Active' : 'Disabled'}
                                                </span>
                                            </td>
                                            <td>
                                                <div style="display:flex; gap:0.4rem;">
                                                    <a href="${pageContext.request.contextPath}/admin/categories?editId=${cat.id}" class="btn btn-sm btn-secondary" style="padding:0.4rem 0.75rem;">Edit</a>
                                                    <form action="${pageContext.request.contextPath}/admin/categories" method="post" style="display: inline;" onsubmit="return confirm('Delete this category? (Will fail if food items exist)');">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${cat.id}">
                                                        <button type="submit" class="btn btn-sm btn-danger" style="padding:0.4rem 0.75rem;">Delete</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty categories}">
                                        <tr>
                                            <td colspan="4" style="text-align: center; padding:2rem; color:var(--text-secondary);">No categories found.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Add/Edit Form -->
                <div style="flex: 1; min-width: 300px;">
                    <div class="admin-form-container" style="max-width: 100%;">
                        <h3 class="admin-form-title">
                            ${not empty editCategory ? 'Edit Category' : 'Create New Category'}
                        </h3>
                        <form action="${pageContext.request.contextPath}/admin/categories" method="post">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="${not empty editCategory ? 'update' : 'add'}">
                            <c:if test="${not empty editCategory}">
                                <input type="hidden" name="id" value="${editCategory.id}">
                            </c:if>
                            
                            <div class="admin-form-group">
                                <label for="name">Category Name *</label>
                                <input type="text" id="name" name="name" class="admin-form-control" value="<c:out value='${editCategory.name}'/>" required placeholder="e.g. Italian Pizza">
                            </div>
                            
                            <div class="admin-form-group">
                                <label for="description">Description</label>
                                <textarea id="description" name="description" class="admin-form-control" rows="3" placeholder="Brief summary of category..."><c:out value="${editCategory.description}"/></textarea>
                            </div>
                            
                            <div class="admin-form-group">
                                <label for="image">Cover Image URL</label>
                                <input type="text" id="image" name="image" class="admin-form-control" value="<c:out value='${editCategory.image}'/>" placeholder="https://images.unsplash.com/...">
                            </div>
                            
                            <div class="admin-form-group" style="margin-bottom:1.5rem;">
                                <label style="display: flex; align-items: center; gap: 0.5rem; cursor:pointer;">
                                    <input type="checkbox" name="isActive" value="true" ${(editCategory == null || editCategory.active) ? 'checked' : ''} style="width:18px; height:18px;"> Is Active
                                </label>
                            </div>
                            
                            <button type="submit" class="btn btn-primary" style="width: 100%; padding:0.8rem;">${not empty editCategory ? 'Update Category' : 'Save Category'}</button>
                            <c:if test="${not empty editCategory}">
                                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline" style="width: 100%; text-align: center; display: block; margin-top: 0.75rem; padding:0.75rem;">Cancel Edit</a>
                            </c:if>
                        </form>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
</body>
</html>
