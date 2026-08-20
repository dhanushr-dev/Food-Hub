<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - FoodHub</title>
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
          <li><a href="${pageContext.request.contextPath}/menu" class="nav-link active">Menu</a></li>
          <c:if test="${not empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/customer/wishlist" class="nav-link">Wishlist</a></li>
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

        </ul>
      </div>
    </nav>



    <main class="container page-menu">
        <div class="menu-header">
            <h1>Explore Our Menu</h1>
            <form action="${pageContext.request.contextPath}/menu" method="get" class="search-form">
                <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="Search delicious dishes...">
                <button type="submit">Search</button>
            </form>
        </div>

        <div class="filter-bar">
            <div class="category-pills">
                <a href="${pageContext.request.contextPath}/menu" class="pill ${empty categoryId ? 'active' : ''}">🍽️ All Dishes</a>
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/menu?categoryId=${cat.id}" class="pill ${categoryId == cat.id ? 'active' : ''}">
                        <c:out value="${cat.name}"/>
                    </a>
                </c:forEach>
            </div>
            
            <form action="${pageContext.request.contextPath}/menu" method="get" class="sort-filter-form">
                <c:if test="${not empty keyword}"><input type="hidden" name="keyword" value="${keyword}"></c:if>
                <c:if test="${not empty categoryId}"><input type="hidden" name="categoryId" value="${categoryId}"></c:if>
                
                <label class="veg-pill-badge">
                    <input type="checkbox" id="vegOnly" name="vegOnly" value="true" ${vegOnly ? 'checked' : ''}>
                    <span class="veg-dot"></span>
                    <span>🌱 Veg Only</span>
                </label>
                
                <select name="sortBy" id="sortBy" class="styled-sort-select">
                    <option value="">Sort By: Default</option>
                    <option value="price_low" ${sortBy == 'price_low' ? 'selected' : ''}>Price: Low to High</option>
                    <option value="price_high" ${sortBy == 'price_high' ? 'selected' : ''}>Price: High to Low</option>
                    <option value="rating" ${sortBy == 'rating' ? 'selected' : ''}>Rating: High to Low</option>
                </select>
            </form>
        </div>

        <c:if test="${not empty keyword}">
            <p class="search-result-info">Showing results for: <strong>"<c:out value="${keyword}"/>"</strong></p>
        </c:if>

        <c:choose>
            <c:when test="${empty foods}">
                <div class="empty-state">
                    <h3>No items found</h3>
                    <p>Try adjusting your search keyword or clearing filters.</p>
                    <a href="${pageContext.request.contextPath}/menu" class="btn btn-primary btn-sm mt-3">Reset Filters</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="food-grid">
                    <c:forEach var="food" items="${foods}">
                        <div class="food-card">
                            <a href="${pageContext.request.contextPath}/food-details?id=${food.id}">
                                <img src="<c:out value='${food.image}'/>" alt="<c:out value='${food.name}'/>" onerror="this.onerror=null; this.parentElement.classList.add('image-error'); this.style.display='none'; var el=document.createElement('div'); el.className='image-unavailable'; el.innerHTML='<span>🍱</span><span>${food.name}</span>'; this.parentElement.appendChild(el);">
                            </a>
                            <div class="food-card-body">
                                <div class="food-card-header">
                                    <span class="badge ${food.veg ? 'badge-veg' : 'badge-nonveg'}">${food.veg ? 'Veg' : 'Non-Veg'}</span>
                                    <div style="display:flex; align-items:center; gap:0.5rem;">
                                        <span class="rating">★ ${food.rating}</span>
                                        <c:set var="isFav" value="false"/>
                                        <c:if test="${not empty sessionScope.user && wishlistFoodIds.contains(food.id)}">
                                            <c:set var="isFav" value="true"/>
                                        </c:if>
                                        <button type="button" class="wishlist-heart-btn" onclick="toggleWishlist(this, ${food.id})" style="background:none; border:none; color:#ef4444; font-size:1.25rem; cursor:pointer; padding:0; transition: transform 0.2s;" title="${isFav ? 'Remove from Wishlist' : 'Add to Wishlist'}">${isFav ? '❤️' : '🤍'}</button>
                                    </div>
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
            </c:otherwise>
        </c:choose>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function toggleWishlist(btn, foodId) {
            const formData = new URLSearchParams();
            formData.append('foodId', foodId);
            formData.append('csrfToken', '${sessionScope.csrfToken}');

            fetch('${pageContext.request.contextPath}/customer/wishlist/toggle', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: formData.toString()
            })
            .then(response => {
                if (response.ok) {
                    return response.json();
                }
                throw new Error('Unauthorized or network error');
            })
            .then(data => {
                if (data.status === 'success') {
                    if (data.action === 'added') {
                        btn.textContent = '❤️';
                        btn.title = 'Remove from Wishlist';
                    } else {
                        btn.textContent = '🤍';
                        btn.title = 'Add to Wishlist';
                    }
                }
            })
            .catch(error => {
                console.error(error);
                alert('Please log in to add items to your wishlist.');
            });
        }
    </script>
</body>
</html>
