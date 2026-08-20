<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${food.name}"/> - FoodHub</title>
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



    <main class="container py-4">
        <div class="breadcrumb mb-3" style="color:var(--text-secondary); font-size:0.9rem;">
            <a href="${pageContext.request.contextPath}/home" style="color:var(--text-secondary); text-decoration:none;">Home</a> &nbsp;/&nbsp; 
            <a href="${pageContext.request.contextPath}/menu" style="color:var(--text-secondary); text-decoration:none;">Menu</a> &nbsp;/&nbsp; 
            <strong style="color:var(--secondary);"><c:out value="${food.name}"/></strong>
        </div>

        <div class="food-details mb-5">
            <div style="position:relative; aspect-ratio:4/3; border-radius:var(--radius-lg); overflow:hidden;">
                <img src="<c:out value='${food.image}'/>" alt="<c:out value='${food.name}'/>" class="fd-image" onerror="this.onerror=null; this.parentElement.classList.add('image-error'); this.style.display='none'; var el=document.createElement('div'); el.className='image-unavailable'; el.innerHTML='<span>🍱</span><span>${food.name}</span>'; this.parentElement.appendChild(el);">
            </div>
            <div class="fd-info">
                <h1 style="font-size:2.25rem; color:var(--secondary); margin-bottom:0.25rem; font-family:'Outfit', sans-serif;"><c:out value="${food.name}"/></h1>
                
                <div style="display:flex; align-items:center; gap:0.75rem; margin-bottom:1rem;">
                    <span class="badge ${food.veg ? 'badge-veg' : 'badge-nonveg'}">${food.veg ? 'Veg' : 'Non-Veg'}</span>
                    <span class="rating">★ ${food.rating}/5.0</span>
                    <c:if test="${food.available}">
                        <span class="badge" style="background:#e8f5e9; color:#2e7d32; border:1px solid #a5d6a7;">In Stock</span>
                    </c:if>
                    <c:if test="${!food.available}">
                        <span class="badge" style="background:#ffebee; color:#c62828; border:1px solid #ef9a9a;">Sold Out</span>
                    </c:if>
                </div>

                <div class="fd-price">₹<fmt:formatNumber value="${food.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/></div>
                
                <div style="margin-bottom:1.5rem;">
                    <h3 style="font-size:1.1rem; font-weight:700; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Description</h3>
                    <p style="color:var(--text-secondary); font-size:1rem; line-height:1.6;"><c:out value="${food.description}"/></p>
                </div>

                <c:if test="${not empty food.ingredients}">
                    <div style="margin-bottom:1.5rem;">
                        <h3 style="font-size:1.1rem; font-weight:700; color:var(--secondary); margin-bottom:0.5rem; font-family:'Outfit', sans-serif;">Key Ingredients</h3>
                        <p style="color:var(--text-secondary); font-size:0.95rem; line-height:1.5;"><c:out value="${food.ingredients}"/></p>
                    </div>
                </c:if>

                <c:if test="${food.available}">
                    <form action="${pageContext.request.contextPath}/customer/add-to-cart" method="post" style="display:flex; align-items:center; gap:1.5rem; margin-top:1rem; flex-wrap:wrap;">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="foodId" value="${food.id}">
                        <div style="display:inline-flex; align-items:center; border:1px solid var(--border); border-radius:var(--radius-full); background:white; padding:0.25rem;">
                            <button type="button" class="qty-btn-minus" style="width:36px; height:36px; border-radius:50%; border:none; background:var(--bg); color:var(--secondary); font-weight:700; cursor:pointer;">-</button>
                            <input type="number" class="qty-input" name="quantity" value="1" min="1" max="10" readonly style="width:40px; text-align:center; border:none; outline:none; font-weight:700; font-size:1rem; background:transparent;">
                            <button type="button" class="qty-btn-plus" style="width:36px; height:36px; border-radius:50%; border:none; background:var(--primary-bg); color:var(--primary); font-weight:700; cursor:pointer;">+</button>
                        </div>
                        <button type="submit" class="btn btn-primary btn-lg">Add to Cart</button>
                        <c:if test="${not empty sessionScope.user}">
                            <button type="button" id="detailsWishlistBtn" class="btn" style="background:#f1f5f9; border:1px solid #cbd5e1; border-radius:12px; padding:0.75rem 1rem; font-size:1.5rem; line-height:1; cursor:pointer;" onclick="toggleDetailsWishlist(${food.id})" title="${isWishlisted ? 'Remove from Wishlist' : 'Add to Wishlist'}">
                                ${isWishlisted ? '❤️' : '🤍'}
                            </button>
                        </c:if>
                    </form>
                </c:if>
                <div style="margin-top:2rem;">
                    <a href="${pageContext.request.contextPath}/menu" style="color:var(--primary); font-weight:600; text-decoration:none;">&larr; Back to Full Menu</a>
                </div>
            </div>
        </div>

        <!-- Customer Reviews & Ratings Section -->
        <div style="background:white; border-radius:var(--radius-lg); padding:2rem; box-shadow:var(--shadow); border:1px solid var(--border-light); margin-top:2rem;">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem; flex-wrap:wrap; gap:1rem;">
                <div>
                    <h2 style="font-size:1.6rem; color:var(--secondary); margin:0; font-family:'Outfit', sans-serif;">Customer Reviews & Ratings</h2>
                    <p style="color:var(--text-secondary); margin:0.25rem 0 0 0; font-size:0.95rem;">Average Rating: <strong style="color:#D97706;">★ ${food.rating} / 5.0</strong> (${reviews.size()} customer reviews)</p>
                </div>
            </div>

            <c:if test="${not empty sessionScope.reviewSuccess}">
                <div class="alert alert-success" style="padding:0.75rem 1rem; background:#d4edda; color:#155724; border-radius:8px; margin-bottom:1.5rem;">
                    <c:out value="${sessionScope.reviewSuccess}"/>
                    <c:remove var="reviewSuccess" scope="session"/>
                </div>
            </c:if>
            <c:if test="${not empty sessionScope.reviewError}">
                <div class="alert alert-danger" style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:8px; margin-bottom:1.5rem;">
                    <c:out value="${sessionScope.reviewError}"/>
                    <c:remove var="reviewError" scope="session"/>
                </div>
            </c:if>

            <div style="display:grid; grid-template-columns:${not empty sessionScope.user ? '2fr 1fr' : '1fr'}; gap:2.5rem;">
                <!-- Left: Reviews List -->
                <div>
                    <c:forEach var="rev" items="${reviews}">
                        <div style="padding:1.25rem 0; border-bottom:1px solid var(--border-light);">
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.4rem;">
                                <div style="display:flex; align-items:center; gap:0.6rem;">
                                    <div style="width:36px; height:36px; border-radius:50%; background:var(--primary-bg); color:var(--primary); font-weight:800; display:flex; align-items:center; justify-content:center;">
                                        <c:out value="${rev.userName.substring(0,1)}"/>
                                    </div>
                                    <span style="font-weight:700; color:var(--secondary);"><c:out value="${rev.userName}"/></span>
                                </div>
                                <span style="font-weight:700; color:#D97706; background:#FFFBEB; padding:0.25rem 0.6rem; border-radius:50px; font-size:0.85rem; border:1px solid #FCD34D;">
                                    ★ ${rev.rating}.0 / 5
                                </span>
                            </div>
                            <p style="color:var(--text-secondary); margin:0.5rem 0 0.25rem 0; font-size:0.95rem; line-height:1.5;"><c:out value="${rev.comment}"/></p>
                            <span style="font-size:0.775rem; color:#94A3B8;"><fmt:formatDate value="${rev.createdAt}" pattern="dd MMM yyyy, HH:mm"/></span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty reviews}">
                        <p style="color:var(--text-secondary); text-align:center; padding:2rem 0; font-style:italic;">No customer reviews yet. Be the first to leave a review!</p>
                    </c:if>
                </div>

                <!-- Right: Submit Review Form (Logged in users only) -->
                <c:if test="${not empty sessionScope.user}">
                    <div style="background:#F8FAFC; padding:1.5rem; border-radius:12px; border:1px solid #E2E8F0; height:fit-content;">
                        <h3 style="margin-top:0; color:var(--secondary); font-family:'Outfit', sans-serif; font-size:1.15rem; margin-bottom:1rem;">Write a Review</h3>
                        <form action="${pageContext.request.contextPath}/customer/add-review" method="post">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="foodId" value="${food.id}">
                            
                            <div style="margin-bottom:1rem;">
                                <label for="rating" style="display:block; font-weight:600; font-size:0.875rem; color:var(--secondary); margin-bottom:0.35rem;">Rating *</label>
                                <select id="rating" name="rating" required style="width:100%; padding:0.6rem 0.85rem; border:1px solid var(--border); border-radius:8px; font-weight:600;">
                                    <option value="5">★★★★★ 5 - Excellent</option>
                                    <option value="4">★★★★☆ 4 - Very Good</option>
                                    <option value="3">★★★☆☆ 3 - Good</option>
                                    <option value="2">★★☆☆☆ 2 - Fair</option>
                                    <option value="1">★☆☆☆☆ 1 - Poor</option>
                                </select>
                            </div>
                            
                            <div style="margin-bottom:1.25rem;">
                                <label for="comment" style="display:block; font-weight:600; font-size:0.875rem; color:var(--secondary); margin-bottom:0.35rem;">Your Feedback *</label>
                                <textarea id="comment" name="comment" rows="4" required placeholder="What did you like about this dish?" style="width:100%; padding:0.6rem 0.85rem; border:1px solid var(--border); border-radius:8px; font-size:0.9rem; outline:none; resize:vertical; box-sizing:border-box;"></textarea>
                            </div>
                            
                            <button type="submit" class="btn btn-primary" style="width:100%; padding:0.75rem;">Submit Review</button>
                        </form>
                    </div>
                </c:if>
            </div>
        </div>
    </main>

    <footer class="footer">
        <div class="container" style="text-align:center;">
            <p>&copy; 2026 FoodHub. Fresh & Delicious Food Delivery.</p>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js?v=2.0"></script>
    <script>
        function toggleDetailsWishlist(foodId) {
            const btn = document.getElementById('detailsWishlistBtn');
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
