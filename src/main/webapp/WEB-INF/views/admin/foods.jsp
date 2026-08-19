<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Foods - FoodHub Admin</title>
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
                    Admin / <span>Food Management</span>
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
                    <h1>Food Items Catalogue</h1>
                    <p>Add, edit, toggle stock availability, and manage your menu items.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/foods?action=add" class="btn btn-primary" style="padding:0.75rem 1.25rem;">
                    <span>+ Add New Food</span>
                </a>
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

            <!-- Table Card -->
            <div class="table-card">
                <div class="table-card-header">
                    <form action="${pageContext.request.contextPath}/admin/foods" method="get" style="display: flex; gap: 10px; width: 100%; max-width: 400px;">
                        <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="Search dishes..." class="admin-form-control" style="padding:0.6rem 1rem;">
                        <button type="submit" class="btn btn-secondary" style="padding:0.6rem 1rem;">Search</button>
                        <c:if test="${not empty keyword}">
                            <a href="${pageContext.request.contextPath}/admin/foods" class="btn btn-outline" style="padding:0.6rem 1rem;">Clear</a>
                        </c:if>
                    </form>
                </div>

                <div class="table-responsive">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Item</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Type</th>
                                <th>Available</th>
                                <th>Rating</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="food" items="${foods}">
                                <tr>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:0.75rem;">
                                            <img src="<c:out value='${food.image}'/>" alt="<c:out value='${food.name}'/>" style="width: 48px; height: 48px; object-fit: cover; border-radius: 10px;" onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=100';">
                                            <div>
                                                <div class="food-item-name"><c:out value="${food.name}"/></div>
                                                <div class="food-item-desc"><c:out value="${food.description}"/></div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="category-badge">
                                            <c:out value="${food.categoryName}"/>
                                        </span>
                                    </td>
                                    <td style="font-weight:700; color:#FF6B35;">₹<fmt:formatNumber value="${food.price}" pattern="#,##0.00"/></td>
                                    <td>
                                        <span class="badge ${food.veg ? 'badge-veg' : 'badge-nonveg'}">
                                            ${food.veg ? 'Veg' : 'Non-Veg'}
                                        </span>
                                    </td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/admin/foods" method="post" style="display: inline;">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="toggle">
                                            <input type="hidden" name="id" value="${food.id}">
                                            <button type="submit" class="badge-status ${food.available ? 'badge-active' : 'badge-inactive'}" style="border: none; cursor: pointer;">
                                                ${food.available ? 'In Stock' : 'Out of Stock'}
                                            </button>
                                        </form>
                                    </td>
                                    <td style="font-weight:600; color:#D97706;">★ <c:out value="${food.rating}"/></td>
                                    <td>
                                        <div style="display:flex; gap:0.4rem;">
                                            <a href="${pageContext.request.contextPath}/admin/foods?action=edit&id=${food.id}" class="btn btn-sm btn-secondary" style="padding:0.4rem 0.75rem;">Edit</a>
                                            <form action="${pageContext.request.contextPath}/admin/foods" method="post" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete this food item?');">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${food.id}">
                                                <button type="submit" class="btn btn-sm btn-danger" style="padding:0.4rem 0.75rem;">Delete</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty foods}">
                                <tr>
                                    <td colspan="7" style="text-align: center; padding:2rem; color:#64748B;">No food items found matching your criteria.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
</body>
</html>
