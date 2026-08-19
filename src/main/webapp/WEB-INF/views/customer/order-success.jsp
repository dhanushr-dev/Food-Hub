<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3.0">
</head>
<body>
    <nav class="navbar">
      <div class="container nav-container">
        <a href="${pageContext.request.contextPath}/home" class="nav-brand">
          <span class="brand-icon">🧡</span> FoodHub
        </a>
        <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">☰</button>
        <ul class="nav-links" id="navLinks">
          <li><a href="${pageContext.request.contextPath}/home" class="nav-link">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/menu" class="nav-link">Menu</a></li>
          <c:if test="${not empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/customer/orders" class="nav-link">My Orders</a></li>
            <li><a href="${pageContext.request.contextPath}/customer/profile" class="nav-link">Profile</a></li>
            <li>
              <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <button type="submit" class="nav-logout-btn">Logout</button>
              </form>
            </li>
          </c:if>
          <li><button type="button" class="theme-toggle-btn btn btn-outline btn-sm" style="padding:0.3rem 0.75rem; border-radius:50px;">🌙 Dark</button></li>
        </ul>
      </div>
    </nav>

    <main class="container py-5 text-center" style="max-width:650px;">
        <div style="width:80px; height:80px; background:#e8f5e9; color:#2e7d32; border-radius:50%; display:flex; align-items:center; justify-content:center; font-size:2.5rem; margin:0 auto 1.5rem; border:2px solid #a5d6a7;">
            ✓
        </div>
        <h1 style="font-size:2.5rem; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Order Placed Successfully!</h1>
        <p style="color:var(--text-secondary); font-size:1.1rem; margin-bottom:1.5rem;">Thank you! Your order <strong>#${order.userOrderNo}</strong> is being prepared by our kitchen.</p>
        
        <div style="background:#FFF5F0; border:1px solid #FF6B35; padding:0.85rem 1.25rem; border-radius:12px; margin-bottom:1.5rem; color:#C2410C; font-weight:700;">
            🎁 Congratulations! You earned <strong><fmt:formatNumber value="${order.total / 10}" maxFractionDigits="0"/> Loyalty Reward Points</strong> on this order!
        </div>

        <div style="background:white; padding:2rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); text-align:left; margin-bottom:2rem;">
            <div style="display:flex; justify-content:space-between; align-items:center; border-bottom:2px solid var(--border-light); padding-bottom:0.75rem; margin-bottom:1rem;">
                <h3 style="font-size:1.2rem; color:var(--secondary); margin:0; font-family:'Outfit', sans-serif;">Order Summary Receipt</h3>
                <button type="button" onclick="window.print()" class="btn btn-outline btn-sm" style="padding:0.35rem 0.85rem; border-radius:50px; font-weight:700;">🖨️ Print Receipt</button>
            </div>
            
            <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem;">
                <span style="color:var(--text-secondary);">Total Amount Paid:</span>
                <strong style="color:var(--primary); font-size:1.1rem;">₹<fmt:formatNumber value="${order.total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></strong>
            </div>
            <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem;">
                <span style="color:var(--text-secondary);">Current Status:</span>
                <span style="font-weight:700; color:var(--success);"><c:out value="${order.status}"/></span>
            </div>
            <div style="display:flex; justify-content:space-between;">
                <span style="color:var(--text-secondary);">Est. Delivery Time:</span>
                <span style="font-weight:600; color:var(--secondary);">30 - 45 Minutes</span>
            </div>
        </div>

        <div style="display:flex; gap:1rem; justify-content:center; flex-wrap:wrap;">
            <a href="${pageContext.request.contextPath}/customer/order-details?id=${order.id}" class="btn btn-primary">Track Live Order Status &rarr;</a>
            <a href="${pageContext.request.contextPath}/menu" class="btn btn-outline">Order More Food</a>
        </div>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=3.0"></script>
</body>
</html>
