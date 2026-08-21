<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 Server Error - FoodHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; margin: 0; padding: 0; display: flex; align-items: center; justify-content: center; min-height: 100vh; flex-direction: column; }
        .error-container { text-align: center; padding: 2rem; }
        .error-code { font-size: 8rem; font-weight: 700; color: #ff4757; margin: 0; line-height: 1; animation: fadeInDown 0.8s ease-out; }
        .error-title { font-size: 2rem; font-weight: 600; color: #2f3542; margin-top: 1rem; animation: fadeIn 1s ease-out 0.3s both; }
        .error-message { font-size: 1.1rem; color: #747d8c; margin: 1rem 0 2rem; animation: fadeIn 1s ease-out 0.6s both; }
        .error-actions { animation: fadeInUp 0.8s ease-out 0.9s both; margin-bottom: 2rem; }
        .btn { display: inline-block; padding: 0.8rem 1.5rem; text-decoration: none; border-radius: 5px; font-weight: 500; transition: all 0.3s ease; margin: 0 0.5rem; cursor: pointer; border: none; font-family: inherit; font-size: 1rem; }
        .btn-primary { background-color: #ff4757; color: white; }
        .btn-primary:hover { background-color: #ff6b81; transform: translateY(-2px); }
        .btn-outline { border: 2px solid #ff4757; color: #ff4757; background: transparent; }
        .btn-outline:hover { background-color: #ff4757; color: white; transform: translateY(-2px); }
        @keyframes fadeInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>
    <div class="error-container">
        <h1 class="error-code">500</h1>
        <h2 class="error-title">Something Went Wrong</h2>
        <p class="error-message">We're having some technical difficulties. Please try again later.</p>
        <div class="error-actions">
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">Go Home</a>
            <button onclick="history.back()" class="btn btn-outline">Try Again</button>
        </div>
    </div>
    
    <div style="width: 90%; max-width: 800px; margin: 2rem auto; text-align: left; padding: 1.5rem; background: #fee2e2; border: 1px solid #fca5a5; border-radius: 8px; color: #991b1b; overflow-x: auto;">
        <h3>Error Debug Details:</h3>
        <pre><%
            if (exception != null) {
                exception.printStackTrace(new java.io.PrintWriter(out));
            } else {
                Object exceptionAttr = request.getAttribute("jakarta.servlet.error.exception");
                if (exceptionAttr instanceof Throwable) {
                    ((Throwable) exceptionAttr).printStackTrace(new java.io.PrintWriter(out));
                } else {
                    out.println("No exception stack trace available.");
                }
            }
        %></pre>
    </div>
</body>
</html>
