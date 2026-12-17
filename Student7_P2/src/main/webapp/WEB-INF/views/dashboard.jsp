<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <title>Dashboard</title>
</head>
<body>
<div class="page">
    <p><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a> |
       <a href="${pageContext.request.contextPath}/profile">Profile</a> |
       <a href="${pageContext.request.contextPath}/logout">Logout</a></p>
    <h1>Dashboard</h1>
    <p class="success">Welcome back, <c:out value="${sessionScope.fullName}"/>!</p>
    <div class="box">
        <p>This page is protected by AuthFilter. Open it in a private window without logging in to see the redirect.</p>
    </div>
</div>
</body>
</html>
