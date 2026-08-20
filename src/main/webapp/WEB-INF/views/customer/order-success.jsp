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
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=11.0">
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
      <div class="web-only-view">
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
                <button type="button" onclick="window.print()" class="btn btn-outline btn-sm" style="padding:0.35rem 0.85rem; border-radius:50px; font-weight:700;">🖨️ Print Tax Invoice</button>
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
      </div>

      <!-- Dedicated Printable Official Tax Invoice Container -->
      <div class="printable-tax-receipt" style="text-align:left;">
          <div style="display:flex; justify-content:space-between; align-items:flex-start; border-bottom:2px solid #000; padding-bottom:1rem; margin-bottom:1.5rem;">
              <div>
                  <div style="display:flex; align-items:center; gap:0.5rem; margin-bottom:0.35rem;">
                      <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:44px; width:44px; border-radius:8px; object-fit:cover;">
                      <span style="font-family:'Outfit', sans-serif; font-size:1.75rem; font-weight:800; color:#000;">FoodHub Restaurant</span>
                  </div>
                  <p style="margin:0; font-size:0.85rem; color:#333; line-height:1.4;">
                      123 Gourmet Street, Food Plaza, City - 560001<br>
                      GSTIN: 29AAAAA0000A1Z5 | FSSAI Lic No: 11223344556677<br>
                      Support: support@foodhub.com | Phone: +91 98765 43210
                  </p>
              </div>
              <div style="text-align:right;">
                  <h2 style="margin:0; font-size:1.4rem; font-weight:800; text-transform:uppercase; letter-spacing:1px; color:#000;">TAX INVOICE</h2>
                  <div style="font-size:0.85rem; margin-top:0.25rem; font-weight:700; color:#333;">ORIGINAL FOR RECIPIENT</div>
                  <div style="font-size:0.85rem; color:#444; margin-top:0.35rem;">
                      Invoice No: <strong>INV-2026-${order.id}</strong><br>
                      Date: <strong><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></strong>
                  </div>
              </div>
          </div>

          <table style="width:100%; border-collapse:collapse; margin-bottom:1.5rem; font-size:0.9rem; border:1px solid #000;">
              <tr style="background:#f8fafc;">
                  <td style="padding:0.65rem; border:1px solid #000; width:50%; vertical-align:top;">
                      <strong style="color:#000; display:block; margin-bottom:0.25rem; text-transform:uppercase;">BILLED TO / DELIVER TO:</strong>
                      <strong>Name:</strong> <c:out value="${order.address.name != null ? order.address.name : order.userName}"/><br>
                      <strong>Phone:</strong> <c:out value="${order.address.phone}"/><br>
                      <strong>Address:</strong> <c:out value="${order.address.addressLine}"/><br>
                      <strong>Location:</strong> <c:out value="${order.address.city}"/> - <c:out value="${order.address.pincode}"/>
                  </td>
                  <td style="padding:0.65rem; border:1px solid #000; width:50%; vertical-align:top;">
                      <strong style="color:#000; display:block; margin-bottom:0.25rem; text-transform:uppercase;">ORDER DETAILS:</strong>
                      <strong>Customer Order ID:</strong> #${order.userOrderNo}<br>
                      <strong>System Reference ID:</strong> #${order.id}<br>
                      <strong>Payment Method:</strong> <c:out value="${order.paymentMethod}"/><br>
                      <strong>Order Status:</strong> <c:out value="${order.status}"/>
                  </td>
              </tr>
          </table>

          <table style="width:100%; border-collapse:collapse; margin-bottom:1.5rem; font-size:0.9rem; border:1px solid #000;">
              <thead>
                  <tr style="background:#f1f5f9; border-bottom:2px solid #000;">
                      <th style="padding:0.6rem; text-align:center; border:1px solid #000; width:8%;">#</th>
                      <th style="padding:0.6rem; text-align:left; border:1px solid #000;">Item Description</th>
                      <th style="padding:0.6rem; text-align:center; border:1px solid #000; width:12%;">HSN/SAC</th>
                      <th style="padding:0.6rem; text-align:center; border:1px solid #000; width:10%;">Qty</th>
                      <th style="padding:0.6rem; text-align:right; border:1px solid #000; width:18%;">Unit Price (₹)</th>
                      <th style="padding:0.6rem; text-align:right; border:1px solid #000; width:20%;">Amount (₹)</th>
                  </tr>
              </thead>
              <tbody>
                  <c:forEach var="item" items="${order.items}" varStatus="status">
                      <tr>
                          <td style="padding:0.6rem; text-align:center; border:1px solid #000;">${status.index + 1}</td>
                          <td style="padding:0.6rem; text-align:left; border:1px solid #000; font-weight:600;"><c:out value="${item.foodName}"/></td>
                          <td style="padding:0.6rem; text-align:center; border:1px solid #000; color:#555;">210690</td>
                          <td style="padding:0.6rem; text-align:center; border:1px solid #000;">${item.quantity}</td>
                          <td style="padding:0.6rem; text-align:right; border:1px solid #000;">₹<fmt:formatNumber value="${item.foodPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                          <td style="padding:0.6rem; text-align:right; border:1px solid #000; font-weight:700;">₹<fmt:formatNumber value="${item.itemTotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                      </tr>
                  </c:forEach>
              </tbody>
          </table>

          <div style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:2rem;">
              <div style="width:55%; font-size:0.85rem; color:#444;">
                  <strong>Notes & Terms:</strong><br>
                  1. Prices are inclusive of all GST taxes.<br>
                  2. This is an official computer-generated Tax Invoice.<br>
                  3. Thank you for ordering with FoodHub!
              </div>
              <div style="width:40%;">
                  <table style="width:100%; border-collapse:collapse; font-size:0.9rem;">
                      <tr>
                          <td style="padding:0.4rem 0; color:#444;">Item Subtotal:</td>
                          <td style="padding:0.4rem 0; text-align:right; font-weight:600;">₹<fmt:formatNumber value="${order.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                      </tr>
                      <tr>
                          <td style="padding:0.4rem 0; color:#444;">Delivery Charge:</td>
                          <td style="padding:0.4rem 0; text-align:right; font-weight:600;">
                              <c:choose>
                                  <c:when test="${order.deliveryCharge == 0}">FREE</c:when>
                                  <c:otherwise>₹<fmt:formatNumber value="${order.deliveryCharge}" type="number" minFractionDigits="2" maxFractionDigits="2"/></c:otherwise>
                              </c:choose>
                          </td>
                      </tr>
                      <tr>
                          <td style="padding:0.4rem 0; color:#444;">GST Tax (5%):</td>
                          <td style="padding:0.4rem 0; text-align:right; font-weight:600;">₹<fmt:formatNumber value="${order.tax}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                      </tr>
                      <tr style="border-top:2px solid #000; border-bottom:2px solid #000; font-size:1.15rem; font-weight:800;">
                          <td style="padding:0.6rem 0; color:#000;">GRAND TOTAL:</td>
                          <td style="padding:0.6rem 0; text-align:right; color:#000;">₹<fmt:formatNumber value="${order.total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                      </tr>
                  </table>
              </div>
          </div>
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
