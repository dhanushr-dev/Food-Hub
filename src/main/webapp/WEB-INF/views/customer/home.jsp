<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodHub — Delicious Food Delivered Fast</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=9.0">
</head>
<body>
    <nav class="navbar">
      <div class="container nav-container">
        <a href="${pageContext.request.contextPath}/home" class="nav-brand">
          <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:36px; width:36px; border-radius:8px; object-fit:cover; vertical-align:middle; margin-right:0.4rem;"> FoodHub
        </a>
        <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">☰</button>
        <ul class="nav-links" id="navLinks">
          <li><a href="${pageContext.request.contextPath}/home" class="nav-link active">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/menu" class="nav-link">Menu</a></li>
          <c:if test="${not empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/customer/orders" class="nav-link">My Orders</a></li>
            <li>
              <a href="${pageContext.request.contextPath}/customer/cart" class="nav-link cart-icon-wrapper">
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
          <c:if test="${empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/login" class="nav-link">Login</a></li>
            <li><a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Sign Up</a></li>
          </c:if>
          <li><button type="button" class="theme-toggle-btn btn btn-outline btn-sm" style="padding:0.3rem 0.75rem; border-radius:50px;">🌙 Dark</button></li>
        </ul>
      </div>
    </nav>



    <main>
        <!-- Hero Section -->
        <section class="hero-section">
            <div class="container hero-grid-container">
                <!-- Left Column: Search & Text Content -->
                <div class="hero-content">
                    <h1>Delicious Food,<br><span>Delivered To Your Door</span></h1>
                    <p>Explore thousands of fresh dishes from top chefs and local favorites!</p>
                    
                    <form action="${pageContext.request.contextPath}/menu" method="get" class="search-form">
                        <input type="text" name="keyword" placeholder="Search for biryani, pizza, burgers...">
                        <button type="submit">Search</button>
                    </form>

                    <div class="hero-badges">
                        <span class="hero-badge">⚡ 30-Min Fast Delivery</span>
                        <span class="hero-badge">⭐ 4.8+ Top Rated Dishes</span>
                        <span class="hero-badge">🛡️ Fresh & Hygienic</span>
                    </div>
                </div>

                <!-- Right Column: Food Delivery Animation Card -->
                <div class="hero-media-wrapper">
                    <div class="hero-video-card">
                        <div class="food-animation-container">
                            <div class="floating-dish dish-1">🍕</div>
                            <div class="floating-dish dish-2">🍔</div>
                            <div class="floating-dish dish-3">🍜</div>
                            <div class="floating-dish dish-4">🍰</div>
                            
                            <div class="central-hero-badge">
                                <span class="badge-icon">🛵</span>
                                <div class="badge-text-group">
                                    <span class="badge-main-title">Fast Delivery</span>
                                    <span class="badge-sub-title">Live Tracking Active</span>
                                </div>
                            </div>
                        </div>

                        <!-- Floating Stat Badges -->
                        <div class="floating-card floating-card-1">
                            <span class="fc-icon">⚡</span>
                            <div>
                                <div class="fc-title">Super Fast</div>
                                <div class="fc-sub">Under 30 Mins</div>
                            </div>
                        </div>

                        <div class="floating-card floating-card-2">
                            <span class="fc-icon">⭐</span>
                            <div>
                                <div class="fc-title">4.9/5 Rating</div>
                                <div class="fc-sub">10k+ Happy Customers</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Categories Section -->
        <section class="categories-section container py-5">
            <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:1.5rem;">
                <h2>Explore Categories</h2>
                <a href="${pageContext.request.contextPath}/menu" style="color:var(--primary); font-weight:600; text-decoration:none;">View All Categories &rarr;</a>
            </div>
            <div class="category-grid">
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/menu?categoryId=${cat.id}" class="category-card">
                        <img src="<c:out value='${cat.image}'/>" alt="<c:out value='${cat.name}'/>" onerror="this.onerror=null; this.parentElement.classList.add('image-error'); this.style.display='none'; var el=document.createElement('div'); el.className='image-unavailable'; el.innerHTML='<span>🍲</span><span>${cat.name}</span>'; this.parentElement.appendChild(el);">
                        <div class="category-overlay">
                            <h3><c:out value="${cat.name}"/></h3>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </section>

        <!-- Popular Foods Section -->
        <section class="popular-foods-section container py-4" style="margin-bottom:4rem;">
            <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:1.5rem;">
                <h2>Popular Dishes</h2>
                <a href="${pageContext.request.contextPath}/menu" style="color:var(--primary); font-weight:600; text-decoration:none;">Browse Full Menu &rarr;</a>
            </div>
            <div class="food-grid">
                <c:forEach var="food" items="${popularFoods}">
                    <div class="food-card">
                        <a href="${pageContext.request.contextPath}/food-details?id=${food.id}">
                            <img src="<c:out value='${food.image}'/>" alt="<c:out value='${food.name}'/>" onerror="this.onerror=null; this.parentElement.classList.add('image-error'); this.style.display='none'; var el=document.createElement('div'); el.className='image-unavailable'; el.innerHTML='<span>🍱</span><span>${food.name}</span>'; this.parentElement.appendChild(el);">
                        </a>
                        <div class="food-card-body">
                            <div class="food-card-header">
                                <span class="badge ${food.veg ? 'badge-veg' : 'badge-nonveg'}">${food.veg ? 'Veg' : 'Non-Veg'}</span>
                                <span class="rating">★ ${food.rating}</span>
                            </div>
                            <h3><a href="${pageContext.request.contextPath}/food-details?id=${food.id}"><c:out value="${food.name}"/></a></h3>
                            <p class="description"><c:out value="${food.description}"/></p>
                            <div class="food-card-footer">
                                <span class="price">₹<fmt:formatNumber value="${food.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/></span>
                                <form action="${pageContext.request.contextPath}/customer/add-to-cart" method="post">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <input type="hidden" name="foodId" value="${food.id}">
                                    <input type="hidden" name="quantity" value="1">
                                    <button type="submit" class="btn-add-cart"><span>+</span> Add to Cart</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
