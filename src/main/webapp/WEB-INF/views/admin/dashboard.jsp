<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - FoodHub Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=7.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css?v=7.0">

    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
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
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link active">
                <span class="menu-icon">📊</span> Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/admin/foods" class="sidebar-link">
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
                    Admin / <span>Dashboard Overview</span>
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
                    <h1>Dashboard Overview</h1>
                    <p>Real-time metrics, analytics visualizations, and store performance statistics.</p>
                </div>
            </div>
            
            <!-- Stat Cards Grid -->
            <div class="stat-grid">
                <!-- Total Users -->
                <div class="stat-card stat-users">
                    <div class="stat-icon">👥</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Users</div>
                        <div class="stat-value"><c:out value="${totalUsers}"/></div>
                    </div>
                </div>

                <!-- Total Foods -->
                <div class="stat-card stat-foods">
                    <div class="stat-icon">🍕</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Foods</div>
                        <div class="stat-value"><c:out value="${totalFoods}"/></div>
                    </div>
                </div>

                <!-- Total Categories -->
                <div class="stat-card stat-categories">
                    <div class="stat-icon">📂</div>
                    <div class="stat-info">
                        <div class="stat-label">Categories</div>
                        <div class="stat-value"><c:out value="${totalCategories}"/></div>
                    </div>
                </div>

                <!-- Total Orders -->
                <div class="stat-card stat-orders">
                    <div class="stat-icon">📦</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Orders</div>
                        <div class="stat-value"><c:out value="${totalOrders != null ? totalOrders : 0}"/></div>
                    </div>
                </div>

                <!-- Pending Orders -->
                <div class="stat-card stat-pending">
                    <div class="stat-icon">⏳</div>
                    <div class="stat-info">
                        <div class="stat-label">Pending Orders</div>
                        <div class="stat-value"><c:out value="${pendingOrders != null ? pendingOrders : 0}"/></div>
                    </div>
                </div>

                <!-- Delivered Orders -->
                <div class="stat-card stat-delivered">
                    <div class="stat-icon">✅</div>
                    <div class="stat-info">
                        <div class="stat-label">Delivered Orders</div>
                        <div class="stat-value"><c:out value="${deliveredOrders != null ? deliveredOrders : 0}"/></div>
                    </div>
                </div>

                <!-- Total Revenue -->
                <div class="stat-card stat-revenue" style="grid-column: span 2;">
                    <div class="stat-icon">💰</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Revenue</div>
                        <div class="stat-value">₹<fmt:formatNumber value="${totalRevenue != null ? totalRevenue : 0}" pattern="#,##0.00"/></div>
                    </div>
                </div>
            </div>

            <!-- Analytics Charts Section -->
            <div class="charts-grid" style="display:grid; grid-template-columns: 2fr 1fr; gap: 1.5rem; margin-bottom: 2.5rem;">
                <!-- Bar Chart: Revenue Trends -->
                <div class="chart-card">
                    <h3 class="chart-card-title">📈 Weekly Revenue & Order Performance</h3>
                    <canvas id="revenueChart" style="max-height: 280px; width: 100%;"></canvas>
                </div>

                <!-- Pie Chart: Category Distribution -->
                <div class="chart-card">
                    <h3 class="chart-card-title">🍕 Menu Categories Distribution</h3>
                    <canvas id="categoryChart" style="max-height: 280px; width: 100%;"></canvas>
                </div>
            </div>
        </main>
    </div>
</div>

<script>
    // Revenue Trends Chart
    const ctx1 = document.getElementById('revenueChart').getContext('2d');
    new Chart(ctx1, {
        type: 'bar',
        data: {
            labels: ${not empty dayLabelsJson ? dayLabelsJson : "['Day 6', 'Day 5', 'Day 4', 'Day 3', 'Day 2', 'Yesterday', 'Today']"},
            datasets: [{
                label: 'Revenue (₹)',
                data: ${not empty revenueDataJson ? revenueDataJson : '[0,0,0,0,0,0,0]'},
                backgroundColor: 'rgba(255, 107, 53, 0.85)',
                borderRadius: 8,
                borderSkipped: false
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: false } },
            scales: {
                y: { beginAtZero: true, grid: { color: '#F1F5F9' } },
                x: { grid: { display: false } }
            }
        }
    });

    // Category Distribution Chart
    const ctx2 = document.getElementById('categoryChart').getContext('2d');
    new Chart(ctx2, {
        type: 'doughnut',
        data: {
            labels: ${not empty categoryLabelsJson ? categoryLabelsJson : "['No Foods Yet']"},
            datasets: [{
                data: ${not empty categoryDataJson ? categoryDataJson : '[0]'},
                backgroundColor: [
                    '#FF6B35', '#2563EB', '#D97706', '#059669', '#7C3AED', '#EC4899', '#8B5CF6', '#10B981'
                ]
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { position: 'bottom' } }
        }
    });

</script>
<script src="${pageContext.request.contextPath}/js/app.js?v=3.0"></script>

</body>
</html>
