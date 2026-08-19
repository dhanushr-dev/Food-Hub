<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=9.0">
    <style>
        body {
            background: linear-gradient(135deg, #fff5f0 0%, #ffe0cc 50%, #ffd4b8 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        body.dark-mode {
            background: #0F172A !important;
        }
        body.dark-mode .auth-card {
            background: #1E293B !important;
            border-color: #334155 !important;
            color: #F8FAFC !important;
        }
        body.dark-mode .auth-card input {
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
            max-width: 420px;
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
        <p style="text-align:center; color:var(--text-secondary); margin-bottom:1.5rem; font-weight:500;">Welcome back! Login to your account</p>
        
        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success" style="padding:0.75rem 1rem; background:#d4edda; color:#155724; border-radius:var(--radius-sm); margin-bottom:1.25rem; font-size:0.9rem;">
                <c:out value="${sessionScope.success}"/>
            </div>
            <c:remove var="success" scope="session"/>
        </c:if>
        
        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-error" style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:var(--radius-sm); margin-bottom:1.25rem; font-size:0.9rem;">
                <c:out value="${requestScope.error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="POST">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
            <div style="margin-bottom:1.25rem;">
                <label for="email" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.4rem;">Email Address</label>
                <input type="email" id="email" name="email" value="<c:out value='${email}'/>" placeholder="you@example.com" required style="width:100%; padding:0.8rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none; box-sizing:border-box;">
            </div>
            <div style="margin-bottom:1.5rem;">
                <label for="password" style="display:block; font-weight:600; color:var(--secondary); margin-bottom:0.4rem;">Password</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required style="width:100%; padding:0.8rem 1rem; border:1px solid var(--border); border-radius:var(--radius-sm); font-size:1rem; outline:none; box-sizing:border-box;">
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%; padding:0.9rem; font-size:1.05rem;">Login to FoodHub</button>
        </form>
        
        <div style="margin-top:1.5rem; text-align:center; font-size:0.95rem; color:var(--text-secondary);">
            <p>New to FoodHub? <a href="${pageContext.request.contextPath}/register" style="color:var(--primary); font-weight:600; text-decoration:none;">Create an account</a></p>
            <p style="margin-top:0.75rem;"><a href="${pageContext.request.contextPath}/admin-login" style="color:var(--text-light); font-size:0.85rem; text-decoration:none;">Admin Portal &rarr;</a></p>
        </div>
    </div>
</body>
</html>
