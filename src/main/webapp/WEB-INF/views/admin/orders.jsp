<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - FoodHub Admin</title>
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
            <a href="${pageContext.request.contextPath}/admin/categories" class="sidebar-link">
                <span class="menu-icon">📂</span> Categories
            </a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="sidebar-link active">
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
                    Admin / <span>Customer Orders</span>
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
                    <h1>Customer Orders</h1>
                    <p>Track, manage, and update live order fulfillment statuses.</p>
                </div>
            </div>

            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success" style="margin-bottom:1.5rem;">
                    <c:out value="${sessionScope.success}"/>
                    <c:remove var="success" scope="session"/>
                </div>
            </c:if>

            <!-- Status Filter Pills -->
            <div style="margin-bottom: 1.5rem; display: flex; gap: 0.5rem; flex-wrap: wrap;">
                <c:set var="statuses" value="${['All', 'PENDING', 'CONFIRMED', 'PREPARING', 'OUT_FOR_DELIVERY', 'DELIVERED', 'CANCELLED']}"/>
                <c:forEach var="s" items="${statuses}">
                    <a href="${pageContext.request.contextPath}/admin/orders?status=${s}" 
                       class="btn ${statusFilter == s or (empty statusFilter and s == 'All') ? 'btn-primary' : 'btn-outline'}" 
                       style="padding:0.4rem 0.9rem; font-size:0.85rem; border-radius:50px;">
                        ${s == 'All' ? 'All Orders' : s.replace('_', ' ')}
                    </a>
                </c:forEach>
            </div>

            <!-- Orders Table Card -->
            <div class="table-card">
                <div class="table-responsive">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Placed Date</th>
                                <th>Items</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td style="font-weight:700; color:#FF6B35;">#<c:out value="${order.id}"/></td>
                                    <td class="order-customer"><c:out value="${order.userName}"/></td>
                                    <td class="order-date"><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, HH:mm"/></td>
                                    <td><span style="font-weight:600;"><c:out value="${order.items.size()}"/> items</span></td>
                                    <td class="order-total">₹<fmt:formatNumber value="${order.total}" pattern="#,##0.00"/></td>
                                    <td>
                                        <span class="badge-status status-${order.status.toLowerCase().replace('_', '-')}">
                                            <c:out value="${order.status.replace('_', ' ')}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:0.5rem;">
                                            <a href="${pageContext.request.contextPath}/admin/orders?action=details&id=${order.id}" class="btn btn-sm btn-secondary" style="padding:0.4rem 0.75rem;">View</a>
                                            
                                            <form action="${pageContext.request.contextPath}/admin/orders" method="post" style="display: inline-block;">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="updateStatus">
                                                <input type="hidden" name="orderId" value="${order.id}">
                                                <select name="status" onchange="this.form.submit()" class="admin-form-control" style="padding: 0.35rem 0.6rem; font-size: 0.825rem; width: auto; font-weight:600;">
                                                    <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                                    <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                                                    <option value="PREPARING" ${order.status == 'PREPARING' ? 'selected' : ''}>Preparing</option>
                                                    <option value="OUT_FOR_DELIVERY" ${order.status == 'OUT_FOR_DELIVERY' ? 'selected' : ''}>Out for Delivery</option>
                                                    <option value="DELIVERED" ${order.status == 'DELIVERED' ? 'selected' : ''}>Delivered</option>
                                                    <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                                                </select>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty orders}">
                                <tr>
                                    <td colspan="7" style="text-align: center; padding:2.5rem; color:#64748B;">No customer orders found under this status.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
