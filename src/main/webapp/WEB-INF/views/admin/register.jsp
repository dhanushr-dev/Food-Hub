<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Registration - FoodHub Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css?v=3.0">
</head>
<body class="admin-login-body" style="background: #0F172A; display: flex; align-items: center; justify-content: center; min-height: 100vh; margin: 0; padding: 2rem 1rem;">

    <div class="admin-login-card" style="background: #FFFFFF; width: 100%; max-width: 440px; padding: 2.5rem; border-radius: 20px; box-shadow: 0 20px 40px -10px rgba(0,0,0,0.3); border: 1px solid #1E293B;">
        
        <div style="text-align: center; margin-bottom: 2rem;">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:54px; width:54px; border-radius:12px; object-fit:cover; margin-bottom:0.75rem;">
            <h1 style="font-family: 'Outfit', sans-serif; font-size: 1.85rem; color: #0F172A; margin: 0;">Register Admin Account</h1>
            <p style="color: #64748B; font-size: 0.95rem; margin-top: 0.35rem;">Create a new administrator account for FoodHub.</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger" style="padding: 0.85rem 1.1rem; background: #FEE2E2; color: #991B1B; border: 1px solid #FCA5A5; border-radius: 10px; margin-bottom: 1.5rem; font-size: 0.9rem; font-weight: 500;">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin-register" method="post">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

            <div class="form-group" style="margin-bottom: 1.25rem;">
                <label for="name" style="display: block; font-weight: 600; font-size: 0.9rem; color: #1E293B; margin-bottom: 0.4rem;">Full Name *</label>
                <input type="text" id="name" name="name" value="<c:out value='${name}'/>" required placeholder="Administrator Name" class="form-control" style="width: 100%; padding: 0.8rem 1rem; border: 1px solid #CBD5E1; border-radius: 10px; font-size: 0.95rem; box-sizing: border-box; outline: none;">
            </div>

            <div class="form-group" style="margin-bottom: 1.25rem;">
                <label for="email" style="display: block; font-weight: 600; font-size: 0.9rem; color: #1E293B; margin-bottom: 0.4rem;">Admin Email Address *</label>
                <input type="email" id="email" name="email" value="<c:out value='${email}'/>" required placeholder="admin@foodhub.com" class="form-control" style="width: 100%; padding: 0.8rem 1rem; border: 1px solid #CBD5E1; border-radius: 10px; font-size: 0.95rem; box-sizing: border-box; outline: none;">
            </div>

            <div class="form-group" style="margin-bottom: 1.25rem;">
                <label for="password" style="display: block; font-weight: 600; font-size: 0.9rem; color: #1E293B; margin-bottom: 0.4rem;">Password *</label>
                <input type="password" id="password" name="password" required placeholder="At least 6 characters" class="form-control" style="width: 100%; padding: 0.8rem 1rem; border: 1px solid #CBD5E1; border-radius: 10px; font-size: 0.95rem; box-sizing: border-box; outline: none;">
            </div>

            <div class="form-group" style="margin-bottom: 1.75rem;">
                <label for="confirmPassword" style="display: block; font-weight: 600; font-size: 0.9rem; color: #1E293B; margin-bottom: 0.4rem;">Confirm Password *</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="Re-enter password" class="form-control" style="width: 100%; padding: 0.8rem 1rem; border: 1px solid #CBD5E1; border-radius: 10px; font-size: 0.95rem; box-sizing: border-box; outline: none;">
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%; padding: 0.9rem; font-size: 1.05rem; font-weight: 700; border-radius: 10px; background: #FF6B35; border: none; color: white; cursor: pointer; transition: background 0.2s;">
                Register Admin Account &rarr;
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.75rem; border-top: 1px solid #F1F5F9; padding-top: 1.25rem;">
            <a href="${pageContext.request.contextPath}/admin-login" style="color: #2563EB; font-weight: 600; font-size: 0.9rem; text-decoration: none;">&larr; Already have an Admin account? Sign In</a>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js?v=3.0"></script>
</body>
</html>
