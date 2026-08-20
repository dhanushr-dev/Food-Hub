<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3.0">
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

    <main class="container page-checkout py-4">
        <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:1.5rem; font-family:'Outfit', sans-serif;">Checkout</h1>

        <c:if test="${not empty error}">
            <div class="alert alert-danger" style="padding:1rem 1.25rem; background:#f8d7da; color:#721c24; border-radius:8px; margin-bottom:1.5rem;">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/customer/checkout" method="post" style="display:grid; grid-template-columns:1.8fr 1.2fr; gap:2rem;">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            
            <div class="checkout-form" style="background:white; padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                <h3 style="font-size:1.35rem; color:var(--secondary); margin-bottom:1.25rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Delivery Address & Contact</h3>
                
                <div style="margin-bottom:1rem;">
                    <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">Full Name *</label>
                    <input type="text" name="name" value="<c:out value='${sessionScope.user.name}'/>" required style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;">
                </div>
                
                <div style="margin-bottom:1rem;">
                    <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">Phone Number *</label>
                    <input type="text" name="phone" value="<c:out value='${sessionScope.user.phone}'/>" required style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;">
                </div>
                
                <div style="margin-bottom:1rem;">
                    <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">Street Address *</label>
                    <textarea name="addressLine" rows="3" required style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;"><c:out value="${sessionScope.user.address}"/></textarea>
                </div>
                
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1rem;">
                    <div>
                        <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">City *</label>
                        <input type="text" name="city" required value="Bangalore" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">Pincode *</label>
                        <input type="text" name="pincode" value="560001" pattern="\d{6}" title="6 digit pincode" required style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;">
                    </div>
                </div>
                
                <div style="margin-bottom:1rem;">
                    <label style="display:block; font-weight:600; margin-bottom:0.35rem; color:var(--secondary);">Delivery Notes (Optional)</label>
                    <textarea name="notes" rows="2" placeholder="e.g. Please leave at door, don't ring doorbell" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; box-sizing:border-box;"></textarea>
                </div>
            </div>

            <div class="checkout-summary" style="background:white; padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); height:fit-content;">
                <h3 style="font-size:1.35rem; color:var(--secondary); margin-bottom:1.25rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Order Summary</h3>
                
                <div style="margin-bottom:1.25rem;">
                    <c:forEach var="item" items="${cart.items}">
                        <div style="display:flex; justify-content:space-between; margin-bottom:0.6rem; font-size:0.95rem;">
                            <span style="color:var(--secondary); font-weight:500;"><c:out value="${item.quantity}x ${item.foodItem.name}"/></span>
                            <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${item.foodItem.price * item.quantity}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                        </div>
                    </c:forEach>
                </div>
                
                <hr style="border:none; border-top:1px dashed var(--border); margin:1rem 0;">
                
                <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem; color:var(--text-secondary);">
                    <span>Subtotal</span>
                    <span style="font-weight:600; color:var(--secondary);">₹<fmt:formatNumber value="${subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                </div>

                <c:if test="${not empty sessionScope.appliedCoupon}">
                    <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem; color:#059669; font-weight:600;">
                        <span>Promo Discount (${sessionScope.appliedCoupon.code})</span>
                        <span>- Applied in Cart</span>
                    </div>
                </c:if>

                <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem; color:var(--text-secondary);">
                    <span>Delivery Fee</span>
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
                
                <hr style="border:none; border-top:1px solid var(--border-light); margin:1rem 0;">
                
                <div style="display:flex; justify-content:space-between; margin-bottom:1.5rem; font-size:1.25rem; font-weight:800; font-family:'Outfit', sans-serif;">
                    <span>Grand Total</span>
                    <span style="color:var(--primary);">₹<fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                </div>
                
                <div style="margin-bottom:1.5rem;">
                    <label style="display:block; font-weight:700; color:var(--secondary); margin-bottom:0.75rem; font-size:1rem;">Select Payment Method</label>
                    <div style="display:flex; flex-direction:column; gap:0.75rem;">
                        <label style="display:flex; align-items:center; gap:0.75rem; padding:0.85rem 1rem; border:1.5px solid var(--border); border-radius:10px; cursor:pointer; background:var(--bg); transition:0.2s;">
                            <input type="radio" name="paymentMethod" value="COD" checked style="accent-color:var(--primary);">
                            <div>
                                <div style="font-weight:600; color:var(--secondary);">💵 Cash on Delivery (COD)</div>
                                <div style="font-size:0.8rem; color:var(--text-secondary);">Pay cash or UPI upon delivery</div>
                            </div>
                        </label>

                        <label style="display:flex; align-items:center; gap:0.75rem; padding:0.85rem 1rem; border:1.5px solid var(--border); border-radius:10px; cursor:pointer; background:var(--bg); transition:0.2s;">
                            <input type="radio" name="paymentMethod" value="WALLET" style="accent-color:var(--primary);">
                            <div>
                                <div style="font-weight:600; color:var(--secondary);">👛 FoodHub Wallet Balance</div>
                                <div style="font-size:0.8rem; color:#059669; font-weight:500;">Available Balance: ₹<fmt:formatNumber value="${sessionScope.user.walletBalance}" type="number" minFractionDigits="2" maxFractionDigits="2"/></div>
                            </div>
                        </label>

                        <label style="display:flex; align-items:center; gap:0.75rem; padding:0.85rem 1rem; border:1.5px solid var(--border); border-radius:10px; cursor:pointer; background:var(--bg); transition:0.2s;">
                            <input type="radio" name="paymentMethod" value="UPI" style="accent-color:var(--primary);">
                            <div>
                                <div style="font-weight:600; color:var(--secondary);">📱 Online UPI / Credit / Debit Card</div>
                                <div style="font-size:0.8rem; color:var(--text-secondary);">Instant secure online payment</div>
                            </div>
                        </label>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary" style="width:100%; text-align:center; padding:1rem; font-size:1.1rem;">Place Order Now &rarr;</button>
            </div>
        </form>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=3.0"></script>
</body>
</html>
