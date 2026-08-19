<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile & Loyalty Wallet - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6.0">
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
            <li><a href="${pageContext.request.contextPath}/customer/profile" class="nav-link active">Profile</a></li>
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

    <main class="container page-profile py-4">
        <div style="max-width: 900px; margin: 0 auto;">
            <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:1.5rem; font-family:'Outfit', sans-serif;">Account Profile & Loyalty Wallet</h1>
            
            <c:if test="${not empty success}">
                <div class="alert alert-success" style="padding:0.75rem 1rem; background:#d4edda; color:#155724; border-radius:8px; margin-bottom:1.25rem;"><c:out value="${success}"/></div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger" style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:8px; margin-bottom:1.25rem;"><c:out value="${error}"/></div>
            </c:if>

            <c:if test="${not empty sessionScope.profileSuccess}">
                <div class="alert alert-success" style="padding:0.75rem 1rem; background:#d4edda; color:#155724; border-radius:8px; margin-bottom:1.25rem;">
                    <c:out value="${sessionScope.profileSuccess}"/>
                    <c:remove var="profileSuccess" scope="session"/>
                </div>
            </c:if>
            <c:if test="${not empty sessionScope.profileError}">
                <div class="alert alert-danger" style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:8px; margin-bottom:1.25rem;">
                    <c:out value="${sessionScope.profileError}"/>
                    <c:remove var="profileError" scope="session"/>
                </div>
            </c:if>

            <!-- Loyalty Rewards Stat Cards Grid -->
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:1.5rem; margin-bottom:2rem;">
                <!-- Card 1: Reward Points -->
                <div style="background:linear-gradient(135deg, #FF6B35 0%, #FF8A50 100%); color:white; padding:1.5rem; border-radius:16px; box-shadow:var(--shadow); position:relative; overflow:hidden;">
                    <div style="font-size:2.5rem; position:absolute; right:1.25rem; top:1rem; opacity:0.3;">🎁</div>
                    <div style="font-size:0.9rem; font-weight:600; text-transform:uppercase; letter-spacing:0.5px; opacity:0.9;">Loyalty Reward Points</div>
                    <div style="font-size:2.5rem; font-weight:800; margin:0.5rem 0; font-family:'Outfit', sans-serif;">${user.rewardPoints} <span style="font-size:1.1rem; font-weight:600;">Pts</span></div>
                    <div style="font-size:0.85rem; opacity:0.95;">Earn 1 Point for every ₹10 spent on food orders</div>
                </div>

                <!-- Card 2: Wallet Balance -->
                <div style="background:linear-gradient(135deg, #059669 0%, #10B981 100%); color:white; padding:1.5rem; border-radius:16px; box-shadow:var(--shadow); position:relative; overflow:hidden;">
                    <div style="font-size:2.5rem; position:absolute; right:1.25rem; top:1rem; opacity:0.3;">💳</div>
                    <div style="font-size:0.9rem; font-weight:600; text-transform:uppercase; letter-spacing:0.5px; opacity:0.9;">FoodHub Wallet Balance</div>
                    <div style="font-size:2.5rem; font-weight:800; margin:0.5rem 0; font-family:'Outfit', sans-serif;">₹<fmt:formatNumber value="${user.walletBalance}" type="number" minFractionDigits="2" maxFractionDigits="2"/></div>
                    <div style="font-size:0.85rem; opacity:0.95;">Use wallet credit for instant checkout payment</div>
                </div>
            </div>

            <!-- Profile Info & Redeem Points Section -->
            <div class="profile-grid" style="display:grid; grid-template-columns:1.3fr 1fr; gap:2rem; margin-bottom:2rem;">
                <!-- Profile Form -->
                <form action="${pageContext.request.contextPath}/customer/profile" method="post" class="profile-card" style="background:white; padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <h3 class="profile-card-title" style="font-size:1.2rem; color:var(--secondary); margin-bottom:1.25rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Personal Details</h3>
                    
                    <div style="margin-bottom:1.25rem;">
                        <label class="profile-label" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Full Name</label>
                        <input type="text" name="name" value="<c:out value='${user.name}'/>" required class="profile-input" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; outline:none; box-sizing:border-box;">
                    </div>
                    <div style="margin-bottom:1.25rem;">
                        <label class="profile-label" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Phone Number</label>
                        <input type="text" name="phone" value="<c:out value='${user.phone}'/>" required class="profile-input" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; outline:none; box-sizing:border-box;">
                    </div>
                    <div style="margin-bottom:1.5rem;">
                        <label class="profile-label" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Default Delivery Address</label>
                        <textarea name="address" rows="3" class="profile-input" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-size:1rem; outline:none; box-sizing:border-box;"><c:out value="${user.address}"/></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary" style="padding:0.8rem 1.75rem;">Update Profile &rarr;</button>
                </form>

                <!-- Redeem Points Form Widget -->
                <div class="profile-card" style="background:white; padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light); height:fit-content;">
                    <h3 class="profile-card-title" style="font-size:1.2rem; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Convert Points to Wallet</h3>
                    <p style="color:var(--text-secondary); font-size:0.9rem; margin-bottom:1.25rem;">Rate: <strong style="color:var(--primary);">10 Points = ₹5.00 Credit</strong></p>
                    
                    <form action="${pageContext.request.contextPath}/customer/redeem-points" method="post">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        
                        <div style="margin-bottom:1.25rem;">
                            <label for="points" class="profile-label" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem; font-size:0.9rem;">Points to Redeem</label>
                            <input type="number" id="points" name="points" min="10" step="10" max="${user.rewardPoints}" placeholder="e.g. 10, 20, 50" required class="profile-input" style="width:100%; padding:0.75rem; border:1px solid var(--border); border-radius:8px; font-weight:700; outline:none; box-sizing:border-box;">
                        </div>

                        <button type="submit" class="btn btn-primary" style="width:100%; padding:0.8rem;" ${user.rewardPoints < 10 ? 'disabled' : ''}>
                            Redeem Points &rarr;
                        </button>
                    </form>
                </div>
            </div>

            <!-- Wallet & Point Transaction History Table -->
            <div class="profile-card" style="background:white; padding:1.75rem; border-radius:var(--radius-lg); box-shadow:var(--shadow); border:1px solid var(--border-light);">
                <h3 class="profile-card-title" style="font-size:1.2rem; color:var(--secondary); margin-bottom:1rem; border-bottom:2px solid var(--border-light); padding-bottom:0.5rem; font-family:'Outfit', sans-serif;">Recent Wallet & Points Activity</h3>
                
                <table class="profile-table" style="width:100%; border-collapse:collapse; text-align:left;">
                    <thead>
                        <tr style="border-bottom:2px solid var(--border-light); color:var(--text-secondary); font-size:0.85rem; text-transform:uppercase;">
                            <th style="padding:0.75rem 0;">Type</th>
                            <th style="padding:0.75rem 0;">Description</th>
                            <th style="padding:0.75rem 0;">Amount</th>
                            <th style="padding:0.75rem 0; text-align:right;">Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="tx" items="${walletTransactions}">
                            <tr class="profile-table-row" style="border-bottom:1px solid var(--border-light); font-size:0.95rem;">
                                <td style="padding:0.85rem 0;">
                                    <c:choose>
                                        <c:when test="${tx.type == 'EARNED_POINTS'}">
                                            <span class="badge-points" style="padding:0.25rem 0.6rem; border-radius:50px; font-weight:700; font-size:0.85rem;">+ Points</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-converted" style="padding:0.25rem 0.6rem; border-radius:50px; font-weight:700; font-size:0.85rem;">Converted</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding:0.85rem 0; font-weight:600;" class="tx-desc"><c:out value="${tx.description}"/></td>
                                <td style="padding:0.85rem 0; font-weight:700; color:var(--primary);">
                                    <c:choose>
                                        <c:when test="${tx.type == 'EARNED_POINTS'}">+${tx.amount} Pts</c:when>
                                        <c:otherwise>+₹<fmt:formatNumber value="${tx.amount}" type="number" minFractionDigits="2" maxFractionDigits="2"/></c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding:0.85rem 0; text-align:right; font-size:0.85rem;" class="tx-date">
                                    <fmt:formatDate value="${tx.createdAt}" pattern="dd MMM yyyy, HH:mm"/>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty walletTransactions}">
                            <tr>
                                <td colspan="4" style="text-align:center; padding:2rem 0; color:var(--text-secondary); font-style:italic;">No wallet or rewards transactions yet. Place an order to earn points!</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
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
