<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav class="navbar">
      <div class="container nav-container">
        <a href="${pageContext.request.contextPath}/home" class="nav-brand">
          <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:36px; width:36px; border-radius:8px; object-fit:cover; vertical-align:middle; margin-right:0.4rem;"> FoodHub
        </a>
        <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">☰</button>
        <ul class="nav-links" id="navLinks">
          <li><a href="${pageContext.request.contextPath}/home" class="nav-link">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/menu" class="nav-link">Menu</a></li>
          <c:if test="${not empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/customer/wishlist" class="nav-link">Wishlist</a></li>
            <li><a href="${pageContext.request.contextPath}/customer/orders" class="nav-link active">My Orders</a></li>
            <li><a href="${pageContext.request.contextPath}/customer/cart" class="nav-link cart-icon-wrapper">Cart</a></li>
            <li><a href="${pageContext.request.contextPath}/customer/profile" class="nav-link">Profile</a></li>
            <li>
              <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <button type="submit" class="nav-logout-btn">Logout</button>
              </form>
            </li>
          </c:if>
        </ul>
      </div>
    </nav>

    <main class="container page-orders py-4">
        <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:1.5rem;">Order History</h1>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="empty-state">
                    <div style="font-size:3rem; margin-bottom:0.5rem;">📦</div>
                    <h3 style="font-size:1.5rem; color:var(--secondary); margin-bottom:0.5rem;">No orders placed yet</h3>
                    <p style="color:var(--text-secondary); margin-bottom:1.5rem;">Your order history will show up here once you order.</p>
                    <a href="${pageContext.request.contextPath}/menu" class="btn btn-primary">Start Ordering</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="orders-list" style="display:grid; grid-template-columns:repeat(auto-fill, minmax(320px, 1fr)); gap:1.5rem;">
                    <c:forEach var="order" items="${orders}">
                        <div class="order-card" style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); display:flex; flex-direction:column; justify-content:space-between;">
                            <div>
                                <div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:1rem;">
                                    <div>
                                        <h3 style="font-size:1.15rem; color:var(--secondary); margin-bottom:0.25rem;">Order #${order.userOrderNo}</h3>
                                        <span style="font-size:0.85rem; color:var(--text-secondary);"><fmt:formatDate value="${order.createdAt}" pattern="MMM dd, yyyy · hh:mm a"/></span>
                                    </div>
                                    <span class="badge status-${order.status}" style="padding:0.25rem 0.75rem; border-radius:var(--radius-full); font-size:0.8rem; font-weight:700; background:#e0f2fe; color:#0369a1;"><c:out value="${order.status}"/></span>
                                </div>
                                <div style="margin-bottom:1.25rem; font-size:0.95rem; color:var(--text-secondary);">
                                    <p style="margin-bottom:0.35rem;">Items: <strong style="color:var(--secondary);">${order.items.size()} items</strong></p>
                                    <p>Total: <strong style="color:var(--primary); font-size:1.1rem;">₹<fmt:formatNumber value="${order.total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></strong></p>
                                </div>
                            </div>
                            <div style="border-top:1px solid var(--border-light); padding-top:1rem;">
                                <a href="${pageContext.request.contextPath}/customer/order-details?id=${order.id}" class="btn btn-outline btn-sm" style="width:100%; text-align:center;">View Details & Invoice</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
