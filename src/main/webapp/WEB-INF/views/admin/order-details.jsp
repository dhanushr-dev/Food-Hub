<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order #${order.id} - FoodHub Admin</title>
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
                    Admin / Orders / <span>Order #${order.id}</span>
                </div>
            </div>
            <div class="topbar-right">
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
                    <h1>Order Details #${order.id}</h1>
                    <p>Fulfillment details, customer delivery address, and order items breakdown.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-outline" style="padding:0.6rem 1.25rem;">
                    &larr; Back to Orders
                </a>
            </div>

            <!-- Status Action Bar -->
            <div style="background: #FFFFFF; padding: 1.25rem 1.5rem; border-radius: 16px; border: 1px solid #E2E8F0; box-shadow: 0 4px 20px -2px rgba(0,0,0,0.05); margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem;">
                <div style="display:flex; align-items:center; gap:0.75rem;">
                    <span style="font-weight:600; color:#64748B;">Current Status:</span>
                    <span class="badge-status status-${order.status.toLowerCase().replace('_', '-')}">
                        <c:out value="${order.status.replace('_', ' ')}"/>
                    </span>
                </div>
                
                <form action="${pageContext.request.contextPath}/admin/orders" method="post" style="display: flex; gap: 0.75rem; align-items: center;">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="updateStatus">
                    <input type="hidden" name="orderId" value="${order.id}">
                    <select name="status" class="admin-form-control" style="width: auto; padding: 0.6rem 1rem; font-weight:600;">
                        <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                        <option value="PREPARING" ${order.status == 'PREPARING' ? 'selected' : ''}>Preparing</option>
                        <option value="OUT_FOR_DELIVERY" ${order.status == 'OUT_FOR_DELIVERY' ? 'selected' : ''}>Out for Delivery</option>
                        <option value="DELIVERED" ${order.status == 'DELIVERED' ? 'selected' : ''}>Delivered</option>
                        <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                    </select>
                    <button type="submit" class="btn btn-primary" style="padding:0.6rem 1.25rem;">Update Status</button>
                </form>
            </div>

            <!-- Details Grid -->
            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 2rem;">
                <!-- Left: Order Items Card -->
                <div class="table-card" style="margin-bottom:0;">
                    <div class="table-card-header">
                        <h3 class="table-card-title">Ordered Items (${order.items.size()})</h3>
                    </div>
                    <div class="table-responsive">
                        <table class="admin-table">
                            <thead>
                                <tr>
                                    <th>Item</th>
                                    <th>Price</th>
                                    <th>Quantity</th>
                                    <th>Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${order.items}">
                                    <tr>
                                        <td class="item-name"><c:out value="${item.foodName}"/></td>
                                        <td>₹<fmt:formatNumber value="${item.foodPrice}" pattern="#,##0.00"/></td>
                                        <td style="font-weight:600;">x${item.quantity}</td>
                                        <td style="font-weight:700; color:#FF6B35;">₹<fmt:formatNumber value="${item.itemTotal}" pattern="#,##0.00"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    
                    <div class="summary-footer" style="padding: 1.5rem; border-top: 1px solid var(--border); text-align: right;">
                        <div style="display:flex; flex-direction:column; gap:0.4rem; max-width:300px; margin-left:auto; font-size:0.95rem;">
                            <div style="display:flex; justify-content:space-between;">
                                <span>Items Subtotal:</span>
                                <span class="summary-val">₹<fmt:formatNumber value="${order.subtotal}" pattern="#,##0.00"/></span>
                            </div>
                            <div style="display:flex; justify-content:space-between;">
                                <span>Delivery Fee:</span>
                                <span style="font-weight:600; color:#059669;">₹<fmt:formatNumber value="${order.deliveryCharge}" pattern="#,##0.00"/></span>
                            </div>
                            <div style="display:flex; justify-content:space-between;">
                                <span>GST Tax (5%):</span>
                                <span class="summary-val">₹<fmt:formatNumber value="${order.tax}" pattern="#,##0.00"/></span>
                            </div>
                            <hr style="border:none; border-top:1px dashed var(--border); margin:0.5rem 0;">
                            <div style="display:flex; justify-content:space-between; font-size:1.2rem; font-weight:800;" class="summary-total">
                                <span>Grand Total:</span>
                                <span style="color:#FF6B35;">₹<fmt:formatNumber value="${order.total}" pattern="#,##0.00"/></span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Right: Customer Info Cards -->
                <div style="display:flex; flex-direction:column; gap:1.5rem;">
                    <div class="admin-form-container" style="max-width:100%; padding:1.5rem;">
                        <h3 class="card-section-title">
                            👤 Customer Information
                        </h3>
                        <div style="display:flex; flex-direction:column; gap:0.6rem; font-size:0.925rem;">
                            <p style="margin:0;"><strong>Name:</strong> <c:out value="${order.userName}"/></p>
                            <p style="margin:0;"><strong>Placed On:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></p>
                            <p style="margin:0;"><strong>Payment Method:</strong> <span style="font-weight:700; color:#2563EB;"><c:out value="${order.paymentMethod}"/></span></p>
                        </div>
                    </div>
                    
                    <c:if test="${not empty order.address}">
                        <div class="admin-form-container" style="max-width:100%; padding:1.5rem;">
                            <h3 class="card-section-title">
                                📍 Delivery Address
                            </h3>
                            <div style="display:flex; flex-direction:column; gap:0.4rem; font-size:0.925rem;">
                                <p style="margin:0; font-weight:700;" class="address-name"><c:out value="${order.address.name}"/></p>
                                <p style="margin:0;" class="address-text">📞 <c:out value="${order.address.phone}"/></p>
                                <p style="margin:0;" class="address-text"><c:out value="${order.address.addressLine}"/></p>
                                <p style="margin:0;" class="address-text"><c:out value="${order.address.city}"/> - <c:out value="${order.address.pincode}"/></p>
                            </div>
                        </div>
                    </c:if>

                    <c:if test="${not empty order.notes}">
                        <div class="admin-form-container" style="max-width:100%; padding:1.5rem;">
                            <h3 class="card-section-title">
                                📝 Order Notes
                            </h3>
                            <p style="margin:0; font-size:0.9rem; font-style:italic;" class="address-text"><c:out value="${order.notes}"/></p>
                        </div>
                    </c:if>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
