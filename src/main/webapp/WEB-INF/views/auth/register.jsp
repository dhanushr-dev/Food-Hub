<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=9.0">
    <style>
        body {
            background: linear-gradient(135deg, #fff5f0 0%, #ffe0cc 50%, #ffd4b8 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        body.dark-mode {
            background: #0F172A !important;
        }
        body.dark-mode .auth-card {
            background: #1E293B !important;
            border-color: #334155 !important;
            color: #F8FAFC !important;
        }
        body.dark-mode .auth-card input,
        body.dark-mode .auth-card textarea {
            background: #0F172A !important;
            color: #F8FAFC !important;
            border-color: #334155 !important;
        }
        body.dark-mode .auth-card label,
        body.dark-mode .auth-card p {
            color: #E2E8F0 !important;
        }
        .auth-card {
            background: #ffffff;
            border-radius: var(--radius-xl);
            box-shadow: var(--shadow-xl);
            padding: 40px;
            width: 100%;
            max-width: 480px;
            border: 1px solid var(--border-light);
        }
        .auth-brand {
            font-family: 'Outfit', sans-serif;
            font-weight: 800;
            font-size: 2rem;
            color: var(--primary);
            text-align: center;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="auth-card">
        <a href="${pageContext.request.contextPath}/home" class="auth-brand">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:44px; width:44px; border-radius:10px; object-fit:cover;"> FoodHub
        </a>
        <p style="text-align:center; color:var(--text-secondary); margin-bottom:1.5rem; font-weight:500;">Create your free customer account</p>
        
        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-error" style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:var(--radius-sm); margin-bottom:1.25rem; font-size:0.9rem;">
                <c:out value="${requestScope.error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="POST" id="registerForm">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
            <div style="margin-bottom:1rem;">
                <label for="name" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Full Name</label>
                <input type="text" id="name" name="name" value="<c:out value='${requestScope.name}'/>" placeholder="John Doe" required style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;">
            </div>
            
            <div style="margin-bottom:1rem;">
                <label for="email" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Email Address</label>
                <input type="email" id="email" name="email" value="<c:out value='${requestScope.email}'/>" placeholder="name@example.com" required style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;">
            </div>
            
            <div style="margin-bottom:1rem;">
                <label for="phone" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Phone Number (10 digits)</label>
                <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" title="10-digit phone number" value="<c:out value='${requestScope.phone}'/>" placeholder="9876543210" required style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;">
            </div>
            
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1rem;">
                <div>
                    <label for="password" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Password</label>
                    <input type="password" id="password" name="password" minlength="8" required placeholder="Min 8 chars" style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;">
                </div>
                <div>
                    <label for="confirmPassword" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Confirm</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="Re-enter" style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;">
                </div>
            </div>
            <div id="passwordError" style="color:var(--danger); font-size:0.85rem; margin-top:-0.5rem; margin-bottom:1rem; display:none;">Passwords do not match</div>
            
            <div style="margin-bottom:1.5rem;">
                <label for="address" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.35rem;">Default Delivery Address</label>
                <textarea id="address" name="address" rows="2" placeholder="House/Flat No, Street, City, Pincode" required style="width:100%; padding:0.75rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none;"><c:out value="${requestScope.address}"/></textarea>
            </div>
            
            <button type="submit" class="btn btn-primary" style="width:100%; padding:0.9rem; font-size:1.05rem;">Create Account &rarr;</button>
        </form>
        
        <div style="margin-top:1.5rem; text-align:center; font-size:0.95rem; color:var(--text-secondary);">
            <p>Already have an account? <a href="${pageContext.request.contextPath}/login" style="color:var(--primary); font-weight:600; text-decoration:none;">Login here</a></p>
        </div>
    </div>

    <script>
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const errorMsg = document.getElementById('passwordError');
            
            if (password !== confirmPassword) {
                e.preventDefault();
                errorMsg.style.display = 'block';
            } else {
                errorMsg.style.display = 'none';
            }
        });
    </script>
</body>
</html>
