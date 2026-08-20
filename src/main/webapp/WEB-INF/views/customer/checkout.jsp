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
            <li><a href="${pageContext.request.contextPath}/customer/wishlist" class="nav-link">Wishlist</a></li>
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

        <form id="checkoutForm" action="${pageContext.request.contextPath}/customer/checkout" method="post" style="display:grid; grid-template-columns:1.8fr 1.2fr; gap:2rem;">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            
            <div class="checkout-form" style="background:var(--bg-white); padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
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

            <div class="checkout-summary" style="background:var(--bg-white); padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); height:fit-content;">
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

    <!-- Interactive Mock Payment Modal Overlay -->
    <div class="pay-modal-overlay" id="paymentModal">
        <div class="pay-modal">
            <div class="pay-modal-header">
                <h3>🔒 Secure FoodHub Gateway</h3>
                <button type="button" class="pay-modal-close" id="closePayModal">&times;</button>
            </div>
            
            <div class="pay-modal-body" style="position:relative;">
                <!-- Payment Tab Selectors -->
                <div class="pay-tabs">
                    <div class="pay-tab active" data-target="cardPanel">💳 Card Payment</div>
                    <div class="pay-tab" data-target="upiPanel">📱 UPI Scan QR</div>
                </div>

                <!-- Card Panel -->
                <div class="pay-panel active" id="cardPanel">
                    <!-- Live Interactive Card Preview -->
                    <div class="card-preview-wrapper">
                        <div class="card-preview" id="cardPreview">
                            <div class="card-front">
                                <div style="display:flex; justify-content:space-between; align-items:center;">
                                    <div class="card-chip"></div>
                                    <div class="card-logo">VISA</div>
                                </div>
                                <div class="card-preview-number" id="previewNumber">•••• •••• •••• ••••</div>
                                <div class="card-preview-info">
                                    <div>
                                        <div class="card-preview-label">Card Holder</div>
                                        <div class="card-preview-val" id="previewName">YOUR NAME</div>
                                    </div>
                                    <div style="text-align:right;">
                                        <div class="card-preview-label">Expires</div>
                                        <div class="card-preview-val" id="previewExpiry">MM/YY</div>
                                    </div>
                                </div>
                            </div>
                            <div class="card-back">
                                <div class="card-black-bar"></div>
                                <div style="margin-top:10px;">
                                    <div class="card-signature-bar" id="previewCvv">•••</div>
                                    <div style="font-size:0.6rem; color:#94a3b8; text-align:right; padding-right:40px; margin-top:5px;">SECURE CVV</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Card Form fields -->
                    <form id="mockCardForm" onsubmit="return false;">
                        <div class="pay-form-group">
                            <label>Cardholder Name</label>
                            <input type="text" id="cardHolderInput" class="pay-input" placeholder="e.g. John Doe" required maxlength="25">
                        </div>
                        <div class="pay-form-group">
                            <label>Card Number</label>
                            <input type="text" id="cardNumberInput" class="pay-input" placeholder="4111 2222 3333 4444" required maxlength="19" pattern="\d{4} \d{4} \d{4} \d{4}">
                        </div>
                        <div class="pay-grid">
                            <div class="pay-form-group">
                                <label>Expiry Date</label>
                                <input type="text" id="cardExpiryInput" class="pay-input" placeholder="MM/YY" required maxlength="5" pattern="(0[1-9]|1[0-2])\/\d{2}">
                            </div>
                            <div class="pay-form-group">
                                <label>CVV</label>
                                <input type="password" id="cardCvvInput" class="pay-input" placeholder="123" required maxlength="3" pattern="\d{3}">
                            </div>
                        </div>
                        <button type="button" class="btn btn-primary" id="btnPayCard" style="width:100%; margin-top:1rem; padding:0.85rem;">Pay ₹<fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/> Securely</button>
                    </form>
                </div>

                <!-- UPI Panel -->
                <div class="pay-panel" id="upiPanel">
                    <div class="upi-scan-wrapper">
                        <p style="font-size:0.95rem; color:#475569; margin-bottom:1rem;">Scan this QR code with any UPI app (GPay, PhonePe, Paytm) to pay</p>
                        <div class="upi-qr-box">
                            <!-- Crispy inline SVG QR Code -->
                            <svg width="150" height="150" viewBox="0 0 29 29" fill="none" xmlns="http://www.w3.org/2000/svg" style="display:block;">
                              <path d="M0 0h7v7H0V0zm1 1v5h5V1H1zm1 1h3v3H2V2zm6-2h1v1H8V0zM0 8h1v1H0V8zm8 0h1v1H8V8zm2-8h7v7h-7V0zm1 1v5h5V1h-5zm1 1h3v3h-3V2zm6-2h2v1h-1v1h-1V0zm1 3h1v1h-1V3zm0 2h1v2h-1V5zm-8 4v1h1v1h-1v2h1v-1h1v1h1v-2h-1V9h-2zm4 0h1v1h-1V9zm2 0h1v2h-1V9zm-5 4v1h1v-1h-1zm2 0h2v1h-2v-1zm0 2h1v1h-1v-1zm2-1v1h1v-1h-1zm-6-2h1v1H8v-1zm1 3h1v1H9v-1zm-9 9h7v7H0v-7zm1 1v5h5v-5H1zm1 1h3v3H2v-3zm6-1h1v2H8v-2zm2 1h1v1h-1v-1zm0 2h1v2h-1v-2zm1-2h1v1h-1v-1zm1 2h2v1h-2v-1zm1-2v1h1v-1h-1zm2 1h1v1h-1v-1zm0 2h1v1h-1v-1zm1-4h1v1h-1v-1zm2 2h1v1h-1v-1zm-3-1v1h1v-1h-1zm-2-2h1v1h-1v-1zm10-5h1v1h-1v-1zm-1 3h1v1h-1v-1zm1 2h1v1h-1v-1zm-1 1h1v1h-1v-1zm2-4h1v3h-1v-3zm-2-2h3v1h-3V8zm0 10h1v1h-1v-1zm1 2h1v1h-1v-1zm1-2h1v1h-1v-1zm1 2v2h-1v-2h-1v-1h2v1zm-2-4h1v1h-1v-1zm2-1h1v2h-1v-2zm-1-2h1v1h-1v-1zm-6 9h1v1h-1v-1zm1-1h2v1h-2v-1z" fill="#0f172a"/>
                            </svg>
                        </div>
                        <div class="upi-timer" id="upiTimer">Time left: 02:00</div>
                        <p style="font-size:0.85rem; color:#64748b; margin-top:0.25rem;">Amount: <strong style="color:var(--secondary);">₹<fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/></strong></p>
                        <button type="button" class="btn btn-primary" id="btnPayUpi" style="width:100%; margin-top:1rem; padding:0.85rem;">I Have Scanned & Paid &rarr;</button>
                    </div>
                </div>

                <!-- Processing Screen Overlay -->
                <div class="pay-status-screen" id="processingScreen">
                    <div class="pay-spinner"></div>
                    <h4 style="font-size:1.15rem; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Processing Payment</h4>
                    <p style="font-size:0.9rem; color:#64748b;">Please do not close this window or press back button.</p>
                </div>

                <!-- Success Screen Overlay -->
                <div class="pay-status-screen" id="successScreen">
                    <div class="pay-success-circle">✓</div>
                    <h4 style="font-size:1.25rem; color:#10b981; margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Payment Successful!</h4>
                    <p style="font-size:0.9rem; color:#64748b;">Securing your order coordinates now...</p>
                </div>
            </div>
        </div>
    </div>

    <style>
        /* Modal Overlay */
        .pay-modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(15, 23, 42, 0.7);
            backdrop-filter: blur(5px);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 2000;
            padding: 20px;
        }

        /* Modal Content Box */
        .pay-modal {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            width: 100%;
            max-width: 440px;
            overflow: hidden;
            position: relative;
            border: 1px solid #e2e8f0;
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
        }

        .pay-modal-header {
            background: #FF6B35;
            color: #ffffff;
            padding: 1.25rem 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .pay-modal-header h3 {
            margin: 0;
            font-size: 1.2rem;
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
        }

        .pay-modal-close {
            background: none;
            border: none;
            color: #ffffff;
            font-size: 1.75rem;
            cursor: pointer;
            line-height: 1;
            padding: 0;
        }

        .pay-modal-body {
            padding: 1.5rem;
        }

        /* Tabs */
        .pay-tabs {
            display: flex;
            border-bottom: 2px solid #e2e8f0;
            margin-bottom: 1.5rem;
        }

        .pay-tab {
            flex: 1;
            text-align: center;
            padding: 0.75rem;
            cursor: pointer;
            font-weight: 600;
            color: #64748b;
            border-bottom: 2px solid transparent;
            margin-bottom: -2px;
            transition: 0.2s;
        }

        .pay-tab.active {
            color: #FF6B35;
            border-bottom-color: #FF6B35;
        }

        .pay-panel {
            display: none;
        }

        .pay-panel.active {
            display: block;
        }

        /* Interactive Card styles */
        .card-preview-wrapper {
            perspective: 1000px;
            margin-bottom: 1.5rem;
        }

        .card-preview {
            width: 100%;
            height: 190px;
            position: relative;
            transform-style: preserve-3d;
            transition: transform 0.6s;
            border-radius: 14px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .card-preview.flipped {
            transform: rotateY(180deg);
        }

        .card-front, .card-back {
            position: absolute;
            width: 100%;
            height: 100%;
            backface-visibility: hidden;
            border-radius: 14px;
            padding: 1.25rem;
            box-sizing: border-box;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .card-front {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            color: #ffffff;
        }

        .card-back {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: #ffffff;
            transform: rotateY(180deg);
            justify-content: flex-start;
            gap: 15px;
            padding-left: 0;
            padding-right: 0;
        }

        .card-chip {
            width: 40px;
            height: 30px;
            background: linear-gradient(135deg, #e2e8f0 0%, #cbd5e1 100%);
            border-radius: 6px;
        }

        .card-logo {
            font-size: 1.25rem;
            font-weight: 800;
            font-style: italic;
            color: #f1f5f9;
        }

        .card-preview-number {
            font-size: 1.35rem;
            letter-spacing: 2px;
            font-family: monospace;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
            margin: 1.25rem 0;
            text-align: center;
        }

        .card-preview-info {
            display: flex;
            justify-content: space-between;
        }

        .card-preview-label {
            font-size: 0.65rem;
            text-transform: uppercase;
            color: #94a3b8;
        }

        .card-preview-val {
            font-size: 0.85rem;
            font-weight: 600;
        }

        .card-black-bar {
            width: 100%;
            height: 40px;
            background: #000;
            margin-top: 10px;
        }

        .card-signature-bar {
            width: 80%;
            height: 35px;
            background: #f8fafc;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding-right: 10px;
            color: #0f172a;
            font-weight: 700;
            font-family: monospace;
            border-radius: 4px;
        }

        /* Forms inside modal */
        .pay-form-group {
            margin-bottom: 1rem;
            text-align: left;
        }

        .pay-form-group label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            color: #475569;
            margin-bottom: 0.35rem;
        }

        .pay-input {
            width: 100%;
            padding: 0.65rem 0.85rem;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 0.95rem;
            outline: none;
            transition: 0.2s;
            box-sizing: border-box;
            background: #fff;
            color: #0f172a;
        }

        .pay-input:focus {
            border-color: #FF6B35;
            box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.15);
        }

        .pay-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        /* UPI scan */
        .upi-scan-wrapper {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 0.5rem 1rem;
            text-align: center;
        }

        .upi-qr-box {
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 1rem;
            background: #ffffff;
            margin-bottom: 1rem;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .upi-timer {
            font-size: 0.95rem;
            color: #ef4444;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        /* Status overlays */
        .pay-status-screen {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: #ffffff;
            display: none;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            z-index: 2010;
            padding: 2rem;
            text-align: center;
            box-sizing: border-box;
        }

        /* Loader spinner */
        .pay-spinner {
            width: 50px;
            height: 50px;
            border: 5px solid #f1f5f9;
            border-top: 5px solid #FF6B35;
            border-radius: 50%;
            animation: paySpin 1s linear infinite;
            margin-bottom: 1.5rem;
        }

        @keyframes paySpin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Checkmark animation */
        .pay-success-circle {
            width: 70px;
            height: 70px;
            background: #10b981;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 2.5rem;
            font-weight: bold;
            animation: payPop 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            margin-bottom: 1.5rem;
        }

        @keyframes payPop {
            0% { transform: scale(0); }
            100% { transform: scale(1); }
        }
    </style>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const checkoutForm = document.getElementById('checkoutForm');
            const paymentModal = document.getElementById('paymentModal');
            const closePayModal = document.getElementById('closePayModal');
            
            // UI elements
            const cardPreview = document.getElementById('cardPreview');
            const previewNumber = document.getElementById('previewNumber');
            const previewName = document.getElementById('previewName');
            const previewExpiry = document.getElementById('previewExpiry');
            const previewCvv = document.getElementById('previewCvv');
            
            const cardHolderInput = document.getElementById('cardHolderInput');
            const cardNumberInput = document.getElementById('cardNumberInput');
            const cardExpiryInput = document.getElementById('cardExpiryInput');
            const cardCvvInput = document.getElementById('cardCvvInput');
            
            const btnPayCard = document.getElementById('btnPayCard');
            const btnPayUpi = document.getElementById('btnPayUpi');
            
            const processingScreen = document.getElementById('processingScreen');
            const successScreen = document.getElementById('successScreen');
            const upiTimer = document.getElementById('upiTimer');
            
            let upiCountdownInterval = null;

            // Form Submit Interception
            if (checkoutForm && paymentModal) {
                checkoutForm.addEventListener('submit', function(e) {
                    const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;
                    if (paymentMethod === 'UPI') {
                        e.preventDefault(); // Intercept submit
                        openPaymentModal();
                    }
                });
            }

            function openPaymentModal() {
                paymentModal.style.display = 'flex';
                startUpiTimer();
            }

            function closePaymentModal() {
                paymentModal.style.display = 'none';
                clearInterval(upiCountdownInterval);
            }

            if (closePayModal) {
                closePayModal.addEventListener('click', closePaymentModal);
            }

            // Tab Switching Logic
            const tabs = document.querySelectorAll('.pay-tab');
            tabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    tabs.forEach(t => t.classList.remove('active'));
                    document.querySelectorAll('.pay-panel').forEach(p => p.classList.remove('active'));
                    
                    this.classList.add('active');
                    document.getElementById(this.dataset.target).classList.add('active');
                });
            });

            // Card Input Logic & Preview Syncing
            if (cardNumberInput) {
                cardNumberInput.addEventListener('input', function(e) {
                    // Force only digits and insert space every 4 characters
                    let value = e.target.value.replace(/\D/g, '');
                    let formatted = '';
                    for (let i = 0; i < value.length; i++) {
                        if (i > 0 && i % 4 === 0) formatted += ' ';
                        formatted += value[i];
                    }
                    e.target.value = formatted;
                    previewNumber.textContent = formatted || '•••• •••• •••• ••••';
                });
            }

            if (cardHolderInput) {
                cardHolderInput.addEventListener('input', function(e) {
                    previewName.textContent = e.target.value.toUpperCase() || 'YOUR NAME';
                });
            }

            if (cardExpiryInput) {
                cardExpiryInput.addEventListener('input', function(e) {
                    let value = e.target.value.replace(/\D/g, '');
                    if (value.length > 2) {
                        e.target.value = value.substring(0, 2) + '/' + value.substring(2, 4);
                    } else {
                        e.target.value = value;
                    }
                    previewExpiry.textContent = e.target.value || 'MM/YY';
                });
            }

            if (cardCvvInput) {
                cardCvvInput.addEventListener('input', function(e) {
                    let value = e.target.value.replace(/\D/g, '');
                    e.target.value = value;
                    previewCvv.textContent = '•'.repeat(value.length) || '•••';
                });
                
                // Flip card on focus
                cardCvvInput.addEventListener('focus', () => cardPreview.classList.add('flipped'));
                cardCvvInput.addEventListener('blur', () => cardPreview.classList.remove('flipped'));
            }

            // Pay Card Submit Handler
            if (btnPayCard) {
                btnPayCard.addEventListener('click', function() {
                    const cardForm = document.getElementById('mockCardForm');
                    if (cardForm.checkValidity()) {
                        triggerPaymentFlow();
                    } else {
                        cardForm.reportValidity();
                    }
                });
            }

            // Pay UPI Submit Handler
            if (btnPayUpi) {
                btnPayUpi.addEventListener('click', triggerPaymentFlow);
            }

            function triggerPaymentFlow() {
                // Show loading spinner
                processingScreen.style.display = 'flex';
                
                setTimeout(() => {
                    // Transition to Success Checkmark after 2.5s
                    processingScreen.style.display = 'none';
                    successScreen.style.display = 'flex';
                    
                    setTimeout(() => {
                        // Submit main checkout form after 1.5s success visual
                        checkoutForm.submit();
                    }, 1500);
                }, 2500);
            }

            // UPI Countdown Timer
            function startUpiTimer() {
                let duration = 120; // 2 minutes in seconds
                clearInterval(upiCountdownInterval);
                upiCountdownInterval = setInterval(() => {
                    let minutes = Math.floor(duration / 60);
                    let seconds = duration % 60;
                    
                    minutes = minutes < 10 ? '0' + minutes : minutes;
                    seconds = seconds < 10 ? '0' + seconds : seconds;
                    
                    upiTimer.textContent = 'Time left: ' + minutes + ':' + seconds;
                    
                    if (--duration < 0) {
                        clearInterval(upiCountdownInterval);
                        upiTimer.textContent = 'Expired';
                        alert('Payment session expired. Please retry.');
                        closePaymentModal();
                    }
                }, 1000);
            }
        });
    </script>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=3.0"></script>
</body>
</html>
