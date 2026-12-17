<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<div class="page">
    <h1>Dashboard</h1>
    <p class="success">Welcome, <c:out value="${sessionScope.username}"/>. The filter let you in.</p>
    <a class="button" href="${pageContext.request.contextPath}/logout">Logout</a>
</div>
</body>
</html>
