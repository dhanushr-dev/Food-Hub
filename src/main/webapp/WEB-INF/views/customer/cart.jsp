<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2.0">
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
            <li><a href="${pageContext.request.contextPath}/customer/orders" class="nav-link">My Orders</a></li>
            <li>
              <a href="${pageContext.request.contextPath}/customer/cart" class="nav-link active cart-icon-wrapper">
                Cart
                <c:if test="${sessionScope.cartItemCount > 0}">
                  <span class="cart-badge">${sessionScope.cartItemCount}</span>
                </c:if>
              </a>
            </li>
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



    <main class="container page-cart py-4">
        <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:1.5rem; font-family:'Outfit', sans-serif;">Your Shopping Cart</h1>
        
        <c:if test="${not empty sessionScope.cartSuccess}">
            <div class="alert alert-success" style="padding:1rem 1.25rem; background:#d4edda; color:#155724; border-radius:var(--radius); margin-bottom:1.5rem;">
                <c:out value="${sessionScope.cartSuccess}"/>
                <c:remove var="cartSuccess" scope="session"/>
            </div>
        </c:if>
        <c:if test="${not empty sessionScope.cartError}">
            <div class="alert alert-danger" style="padding:1rem 1.25rem; background:#f8d7da; color:#721c24; border-radius:var(--radius); margin-bottom:1.5rem;">
                <c:out value="${sessionScope.cartError}"/>
                <c:remove var="cartError" scope="session"/>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty cart or empty cart.items}">
                <div class="empty-state">
                    <div style="font-size:3.5rem; margin-bottom:0.5rem;">🛒</div>
                    <h3 style="font-size:1.5rem; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Your cart is empty</h3>
                    <p style="color:var(--text-secondary); margin-bottom:1.5rem;">Looks like you haven't added any delicious food yet.</p>
                    <a href="${pageContext.request.contextPath}/menu" class="btn btn-primary">Browse Menu &rarr;</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cart-layout" style="display:grid; grid-template-columns:2fr 1.1fr; gap:2rem;">
                    <!-- Left: Cart Items Table -->
                    <div>
                        <div class="cart-items" style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); margin-bottom:1.5rem;">
                            <table class="cart-table" style="width:100%; border-collapse:collapse;">
                                <thead>
                                    <tr style="border-bottom:2px solid var(--border-light); text-align:left; color:var(--text-secondary); font-size:0.9rem;">
                                        <th style="padding:0.75rem 0;">Item</th>
                                        <th style="padding:0.75rem 0;">Price</th>
                                        <th style="padding:0.75rem 0;">Quantity</th>
                                        <th style="padding:0.75rem 0;">Total</th>
                                        <th style="padding:0.75rem 0; text-align:right;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${cart.items}">
                                        <tr style="border-bottom:1px solid var(--border-light);">
                                            <td style="padding:1rem 0;">
                                                <div style="display:flex; align-items:center; gap:0.75rem;">
                                                    <img src="<c:out value='${item.foodItem.image}'/>" style="width:54px; height:54px; border-radius:var(--radius-sm); object-fit:cover;" onerror="this.onerror=null; this.style.display='none';">
                                                    <div>
                                                        <div style="font-weight:700; color:var(--secondary);"><c:out value="${item.foodItem.name}"/></div>
                                                        <span class="badge ${item.foodItem.veg ? 'badge-veg' : 'badge-nonveg'}" style="font-size:0.7rem; padding:0.15rem 0.4rem;">${item.foodItem.veg ? 'Veg' : 'Non-Veg'}</span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding:1rem 0; font-weight:500;">₹<fmt:formatNumber value="${item.foodItem.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                                            <td style="padding:1rem 0;">
                                                <form action="${pageContext.request.contextPath}/customer/update-cart" method="post" style="display:flex; align-items:center; gap:0.4rem;">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="cartItemId" value="${item.id}">
                                                    <input type="number" name="quantity" value="${item.quantity}" min="1" max="20" style="width:50px; padding:0.3rem 0.4rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-weight:600; text-align:center;">
                                                    <button type="submit" class="btn btn-sm btn-outline" style="padding:0.25rem 0.5rem;">Update</button>
                                                </form>
                                            </td>
                                            <td style="padding:1rem 0; font-weight:700; color:var(--primary);">₹<fmt:formatNumber value="${item.foodItem.price * item.quantity}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                                            <td style="padding:1rem 0; text-align:right;">
                                                <form action="${pageContext.request.contextPath}/customer/remove-from-cart" method="post">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="cartItemId" value="${item.id}">
                                                    <button type="submit" class="btn btn-sm btn-danger">Remove</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                            
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-top:1.5rem;">
                                <a href="${pageContext.request.contextPath}/menu" style="color:var(--primary); font-weight:600; text-decoration:none;">&larr; Continue Ordering</a>
                                <form action="${pageContext.request.contextPath}/customer/clear-cart" method="post">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <button type="submit" class="btn btn-sm btn-outline" style="color:var(--danger); border-color:var(--danger);">Clear Cart</button>
                                </form>
                            </div>
                        </div>

                        <!-- Available Coupons Section -->
                        <div style="background:white; padding:1.25rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                            <h4 style="margin-top:0; margin-bottom:0.75rem; color:var(--secondary); font-family:'Outfit', sans-serif;">🏷️ Available Offers & Coupons</h4>
                            <div style="display:flex; flex-direction:column; gap:0.6rem;">
                                <c:forEach var="cp" items="${activeCoupons}">
                                    <div style="display:flex; justify-content:space-between; align-items:center; background:#FFF5F0; padding:0.75rem 1rem; border-radius:8px; border:1px dashed #FF6B35;">
                                        <div>
                                            <span style="font-weight:800; color:var(--primary); font-family:'Outfit', sans-serif;"><c:out value="${cp.code}"/></span>
                                            <span style="font-size:0.85rem; color:var(--text-secondary); margin-left:0.5rem;"><c:out value="${cp.description}"/></span>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/customer/apply-coupon" method="post">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="couponCode" value="${cp.code}">
                                            <button type="submit" class="btn btn-sm btn-primary" style="padding:0.3rem 0.75rem;">Apply Code</button>
                                        </form>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right: Order Summary Card -->
                    <div class="cart-summary" style="background:white; padding:1.5rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); height:fit-content;">
                        <h3 style="font-size:1.25rem; color:var(--secondary); margin-bottom:1.25rem; font-family:'Outfit', sans-serif;">Order Summary</h3>
                        
                        <!-- Promo Code Form -->
                        <div style="margin-bottom:1.25rem;">
                            <c:choose>
                                <c:when test="${not empty sessionScope.appliedCoupon}">
                                    <div style="display:flex; justify-content:space-between; align-items:center; background:#D1FAE5; padding:0.6rem 0.85rem; border-radius:8px; border:1px solid #A7F3D0;">
                                        <span style="font-weight:700; color:#065F46; font-size:0.9rem;">🎉 Code: ${sessionScope.appliedCoupon.code}</span>
                                        <form action="${pageContext.request.contextPath}/customer/apply-coupon" method="post" style="display:inline;">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="remove">
                                            <button type="submit" style="background:none; border:none; color:#991B1B; font-weight:700; cursor:pointer; font-size:0.85rem;">Remove</button>
                                        </form>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <form action="${pageContext.request.contextPath}/customer/apply-coupon" method="post" style="display:flex; gap:0.5rem;">
                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                        <input type="text" name="couponCode" placeholder="Enter Promo Code" style="flex:1; padding:0.5rem 0.75rem; border:1px solid var(--border); border-radius:6px; font-weight:600; text-transform:uppercase;">
                                        <button type="submit" class="btn btn-primary btn-sm" style="padding:0.5rem 0.85rem;">Apply</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div style="display:flex; justify-content:space-between; margin-bottom:0.75rem; color:var(--text-secondary);">
                            <span>Subtotal</span>
                            <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                        </div>

                        <c:if test="${discount > 0}">
                            <div style="display:flex; justify-content:space-between; margin-bottom:0.75rem; color:#059669; font-weight:600;">
                                <span>Coupon Discount</span>
                                <span>- ₹<fmt:formatNumber value="${discount}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                            </div>
                        </c:if>

                        <div style="display:flex; justify-content:space-between; margin-bottom:0.75rem; color:var(--text-secondary);">
                            <span>Delivery Charge</span>
                            <span style="font-weight:600; color:var(--success);">
                                <c:choose>
                                    <c:when test="${deliveryCharge == 0}">FREE</c:when>
                                    <c:otherwise>₹<fmt:formatNumber value="${deliveryCharge}" type="number" minFractionDigits="2" maxFractionDigits="2"/></c:otherwise>
                                </c:choose>
                            </span>
                        </div>

                        <div style="display:flex; justify-content:space-between; margin-bottom:1rem; color:var(--text-secondary);">
                            <span>GST Tax (5%)</span>
                            <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${tax}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                        </div>

                        <hr style="border:none; border-top:1px dashed var(--border); margin:1rem 0;">
                        <div style="display:flex; justify-content:space-between; margin-bottom:1.5rem; font-size:1.2rem; font-weight:800; color:var(--secondary); font-family:'Outfit', sans-serif;">
                            <span>Total Amount</span>
                            <span style="color:var(--primary);">₹<fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                        </div>

                        <a href="${pageContext.request.contextPath}/customer/checkout" class="btn btn-primary" style="width:100%; text-align:center; padding:0.9rem; font-size:1.05rem;">Proceed to Checkout &rarr;</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
</body>
</html>
