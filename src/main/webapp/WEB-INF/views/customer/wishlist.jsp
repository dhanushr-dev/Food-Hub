<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Wishlist - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .wishlist-heart-btn {
            background: none;
            border: none;
            color: #ef4444;
            font-size: 1.5rem;
            cursor: pointer;
            padding: 0.25rem;
            line-height: 1;
            transition: transform 0.2s;
        }
        .wishlist-heart-btn:hover {
            transform: scale(1.2);
        }
    </style>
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
            <li><a href="${pageContext.request.contextPath}/customer/wishlist" class="nav-link active">Wishlist</a></li>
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

    <main class="container py-4">
        <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:1.5rem; font-family:'Outfit', sans-serif;">My Favorite Dishes</h1>

        <c:choose>
            <c:when test="${empty wishlistItems}">
                <div class="empty-state">
                    <span style="font-size:4rem; display:block; margin-bottom:1rem;">❤️</span>
                    <h3>Your Wishlist is Empty</h3>
                    <p>Start hearting your favorite dishes from the menu to save them here!</p>
                    <a href="${pageContext.request.contextPath}/menu" class="btn btn-primary btn-sm mt-3">Browse Menu</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="food-grid">
                    <c:forEach var="food" items="${wishlistItems}">
                        <div class="food-card" id="food-card-${food.id}">
                            <a href="${pageContext.request.contextPath}/food-details?id=${food.id}">
                                <img src="<c:out value='${food.image}'/>" alt="<c:out value='${food.name}'/>" onerror="this.onerror=null; this.parentElement.classList.add('image-error'); this.style.display='none'; var el=document.createElement('div'); el.className='image-unavailable'; el.innerHTML='<span>🍱</span><span>${food.name}</span>'; this.parentElement.appendChild(el);">
                            </a>
                            <div class="food-card-body">
                                <div class="food-card-header">
                                    <span class="badge ${food.veg ? 'badge-veg' : 'badge-nonveg'}">${food.veg ? 'Veg' : 'Non-Veg'}</span>
                                    <div style="display:flex; align-items:center; gap:0.5rem;">
                                        <span class="rating">★ ${food.rating}</span>
                                        <!-- Wishlist Heart Icon (triggers AJAX to remove) -->
                                        <button type="button" class="wishlist-heart-btn" onclick="toggleWishlist(${food.id})" title="Remove from Wishlist">❤️</button>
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
        function toggleWishlist(foodId) {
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
                if (data.status === 'success' && data.action === 'removed') {
                    // Instantly remove card from UI list
                    const card = document.getElementById('food-card-' + foodId);
                    if (card) {
                        card.style.opacity = '0';
                        card.style.transform = 'scale(0.8)';
                        setTimeout(() => {
                            card.remove();
                            // Check if empty
                            const grid = document.querySelector('.food-grid');
                            if (grid && grid.children.length === 0) {
                                location.reload(); // Refresh to show empty state
                            }
                        }, 300);
                    }
                }
            })
            .catch(error => {
                console.error(error);
                alert('Failed to modify wishlist. Please login.');
            });
        }
    </script>
</body>
</html>
