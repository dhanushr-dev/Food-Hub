<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order #${order.id} - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.0">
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
          <li><button type="button" class="theme-toggle-btn btn btn-outline btn-sm" style="padding:0.3rem 0.75rem; border-radius:50px;">🌙 Dark</button></li>
        </ul>
      </div>
    </nav>



    <main class="container page-order-details py-4">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.5rem; flex-wrap:wrap; gap:1rem;">
            <div>
                <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:0; font-family:'Outfit', sans-serif;">Order #${order.userOrderNo}</h1>
                <p style="color:var(--text-secondary); margin:0.25rem 0 0 0;">Placed on <fmt:formatDate value="${order.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/></p>
            </div>
            <div style="display:flex; align-items:center; gap:0.75rem;">
                <button type="button" onclick="window.print()" class="btn btn-outline btn-sm" style="padding:0.4rem 0.9rem; border-radius:50px; font-weight:700;">🖨️ Print Receipt</button>
                <span class="badge" style="padding:0.5rem 1.25rem; border-radius:var(--radius-full); font-size:0.95rem; font-weight:800; background:#e0f2fe; color:#0369a1; font-family:'Outfit', sans-serif;"><c:out value="${order.status}"/></span>
            </div>
        </div>


        <!-- Live Order Status Progress Bar Timeline -->
        <c:set var="st" value="${order.status}"/>
        <div style="background:white; padding:1.75rem 1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); margin:1.5rem 0 2rem 0;">
            <h3 style="font-size:1.15rem; color:var(--secondary); margin-top:0; margin-bottom:1.5rem; font-family:'Outfit', sans-serif;">🛵 Live Order Status Tracking</h3>
            
            <div style="display:grid; grid-template-columns:repeat(5, 1fr); text-align:center; position:relative; gap:0.5rem;">
                <!-- Step 1: Placed -->
                <div style="display:flex; flex-direction:column; align-items:center; gap:0.4rem; z-index:2;">
                    <div style="width:40px; height:40px; border-radius:50%; background:${st == 'PENDING' || st == 'CONFIRMED' || st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? '#FF6B35' : '#CBD5E1'}; color:white; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.1rem; box-shadow:0 4px 10px rgba(255,107,53,0.3);">📝</div>
                    <span style="font-size:0.85rem; font-weight:700; color:var(--secondary);">Order Placed</span>
                </div>
                <!-- Step 2: Confirmed -->
                <div style="display:flex; flex-direction:column; align-items:center; gap:0.4rem; z-index:2;">
                    <div style="width:40px; height:40px; border-radius:50%; background:${st == 'CONFIRMED' || st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? '#FF6B35' : '#E2E8F0'}; color:${st == 'CONFIRMED' || st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'white' : '#64748B'}; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.1rem;">👍</div>
                    <span style="font-size:0.85rem; font-weight:700; color:${st == 'CONFIRMED' || st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'var(--secondary)' : '#94A3B8'};">Confirmed</span>
                </div>
                <!-- Step 3: Preparing -->
                <div style="display:flex; flex-direction:column; align-items:center; gap:0.4rem; z-index:2;">
                    <div style="width:40px; height:40px; border-radius:50%; background:${st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? '#FF6B35' : '#E2E8F0'}; color:${st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'white' : '#64748B'}; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.1rem;">👨‍🍳</div>
                    <span style="font-size:0.85rem; font-weight:700; color:${st == 'PREPARING' || st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'var(--secondary)' : '#94A3B8'};">Preparing</span>
                </div>
                <!-- Step 4: Out for Delivery -->
                <div style="display:flex; flex-direction:column; align-items:center; gap:0.4rem; z-index:2;">
                    <div style="width:40px; height:40px; border-radius:50%; background:${st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? '#FF6B35' : '#E2E8F0'}; color:${st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'white' : '#64748B'}; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.1rem;">🛵</div>
                    <span style="font-size:0.85rem; font-weight:700; color:${st == 'OUT_FOR_DELIVERY' || st == 'DELIVERED' ? 'var(--secondary)' : '#94A3B8'};">Out for Delivery</span>
                </div>
                <!-- Step 5: Delivered -->
                <div style="display:flex; flex-direction:column; align-items:center; gap:0.4rem; z-index:2;">
                    <div style="width:40px; height:40px; border-radius:50%; background:${st == 'DELIVERED' ? '#10B981' : '#E2E8F0'}; color:${st == 'DELIVERED' ? 'white' : '#64748B'}; display:flex; align-items:center; justify-content:center; font-weight:800; font-size:1.1rem;">✅</div>
                    <span style="font-size:0.85rem; font-weight:700; color:${st == 'DELIVERED' ? '#059669' : '#94A3B8'};">Delivered</span>
                </div>
            </div>
        </div>

        <div style="display:grid; grid-template-columns:1.8fr 1.2fr; gap:2rem;">
            <!-- Left: Items Ordered -->
            <div style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                <h3 style="font-size:1.25rem; color:var(--secondary); margin-bottom:1rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Items Ordered</h3>
                <table style="width:100%; border-collapse:collapse;">
                    <thead>
                        <tr style="border-bottom:2px solid var(--border-light); text-align:left; color:var(--text-secondary); font-size:0.9rem;">
                            <th style="padding:0.75rem 0;">Item Name</th>
                            <th style="padding:0.75rem 0;">Price</th>
                            <th style="padding:0.75rem 0;">Qty</th>
                            <th style="padding:0.75rem 0; text-align:right;">Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr style="border-bottom:1px solid var(--border-light);">
                                <td style="padding:0.9rem 0; font-weight:600; color:var(--secondary);"><c:out value="${item.foodName}"/></td>
                                <td style="padding:0.9rem 0;">₹<fmt:formatNumber value="${item.foodPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                                <td style="padding:0.9rem 0;">${item.quantity}</td>
                                <td style="padding:0.9rem 0; font-weight:700; color:var(--primary); text-align:right;">₹<fmt:formatNumber value="${item.itemTotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Right: Invoice & Delivery Address -->
            <div>
                <div style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); margin-bottom:1.5rem;">
                    <h3 style="font-size:1.25rem; color:var(--secondary); margin-bottom:1rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Order Invoice</h3>
                    <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem; color:var(--text-secondary);">
                        <span>Subtotal</span>
                        <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${order.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                    </div>
                    <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem; color:var(--text-secondary);">
                        <span>Delivery Fee</span>
                        <span style="font-weight:600; color:var(--success);">₹<fmt:formatNumber value="${order.deliveryCharge}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                    </div>
                    <div style="display:flex; justify-content:space-between; margin-bottom:0.75rem; color:var(--text-secondary);">
                        <span>GST Tax (5%)</span>
                        <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${order.tax}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                    </div>
                    <hr style="border:none; border-top:1px dashed var(--border); margin:0.75rem 0;">
                    <div style="display:flex; justify-content:space-between; font-size:1.2rem; font-weight:800; color:var(--secondary); font-family:'Outfit', sans-serif;">
                        <span>Grand Total</span>
                        <span style="color:var(--primary);">₹<fmt:formatNumber value="${order.total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                    </div>
                </div>

                <div style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                    <h3 style="font-size:1.25rem; color:var(--secondary); margin-bottom:0.75rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Delivery Destination</h3>
                    <c:if test="${not empty order.address}">
                        <p style="margin-bottom:0.35rem;"><strong>Recipient:</strong> <c:out value="${order.address.name}"/></p>
                        <p style="margin-bottom:0.35rem;"><strong>Phone:</strong> <c:out value="${order.address.phone}"/></p>
                        <p style="margin-bottom:0.35rem;"><strong>Address:</strong> <c:out value="${order.address.addressLine}"/></p>
                        <p><strong>City & Pincode:</strong> <c:out value="${order.address.city}"/> - <c:out value="${order.address.pincode}"/></p>
                    </c:if>
                    <c:if test="${not empty order.notes}">
                        <p style="margin-top:0.5rem; color:var(--text-secondary);"><strong>Note:</strong> <c:out value="${order.notes}"/></p>
                    </c:if>
                </div>
            </div>
        </div>

        <div style="margin-top:2rem;">
            <a href="${pageContext.request.contextPath}/customer/orders" style="color:var(--primary); font-weight:600; text-decoration:none;">&larr; Back to Order History</a>
        </div>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
</body>
</html>
