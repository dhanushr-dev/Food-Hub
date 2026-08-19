<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - FoodHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css?v=3.0">
    <style>
        body {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            font-family: 'Inter', sans-serif;
            margin: 0;
        }
        .admin-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            padding: 40px;
            width: 100%;
            max-width: 400px;
        }
        .admin-title {
            font-family: 'Outfit', sans-serif;
            font-size: 1.75rem;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 0.25rem;
            text-align: center;
        }
        .badge-admin {
            display: inline-block;
            background: #f1f5f9;
            color: #475569;
            font-size: 0.75rem;
            font-weight: 700;
            padding: 0.2rem 0.6rem;
            border-radius: 99px;
            letter-spacing: 0.05em;
            text-transform: uppercase;
        }
    </style>
</head>
<body>
    <div class="admin-card">
        <div style="text-align:center; margin-bottom:1.5rem;">
            <h1 class="admin-title" style="display:flex; align-items:center; justify-content:center; gap:0.5rem;"><img src="${pageContext.request.contextPath}/images/logo.png" alt="FoodHub Logo" style="height:38px; width:38px; border-radius:8px; object-fit:cover;"> FoodHub</h1>
            <span class="badge-admin">Admin Dashboard Portal</span>
        </div>
        
        <c:if test="${not empty sessionScope.loginSuccess}">
            <div style="padding:0.75rem 1rem; background:#d4edda; color:#155724; border-radius:8px; margin-bottom:1.25rem; font-size:0.9rem;">
                <c:out value="${sessionScope.loginSuccess}"/>
                <c:remove var="loginSuccess" scope="session"/>
            </div>
        </c:if>

        <c:if test="${not empty requestScope.error}">
            <div style="padding:0.75rem 1rem; background:#f8d7da; color:#721c24; border-radius:8px; margin-bottom:1.25rem; font-size:0.9rem;">
                <c:out value="${requestScope.error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin-login" method="POST">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
            <div style="margin-bottom:1.25rem;">
                <label for="email" style="display:block; font-weight:600; color:#334155; margin-bottom:0.4rem; font-size:0.9rem;">Admin Email Address</label>
                <input type="email" id="email" name="email" value="<c:out value='${email}'/>" placeholder="admin@example.com" required style="width:100%; padding:0.75rem 1rem; border:1px solid #cbd5e1; border-radius:8px; font-size:1rem; outline:none; box-sizing:border-box;">
            </div>
            <div style="margin-bottom:1.5rem;">
                <label for="password" style="display:block; font-weight:600; color:#334155; margin-bottom:0.4rem; font-size:0.9rem;">Password</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required style="width:100%; padding:0.75rem 1rem; border:1px solid #cbd5e1; border-radius:8px; font-size:1rem; outline:none; box-sizing:border-box;">
            </div>
            <button type="submit" style="width:100%; padding:0.85rem; background:#FF6B35; color:white; border:none; border-radius:8px; font-weight:700; font-size:1rem; cursor:pointer;">Login to Admin Panel</button>
        </form>

        <div style="margin-top:1.25rem; text-align:center;">
            <a href="${pageContext.request.contextPath}/admin-register" style="color:#2563EB; font-size:0.9rem; text-decoration:none; font-weight:600;">+ Register New Admin Account</a>
        </div>
        
        <div style="margin-top:1.25rem; text-align:center; border-top:1px solid #f1f5f9; padding-top:1rem;">
            <a href="${pageContext.request.contextPath}/home" style="color:#64748b; font-size:0.85rem; text-decoration:none; font-weight:500;">&larr; Return to Customer Site</a>
        </div>
    </div>
</body>
</html>
