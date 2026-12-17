<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <title>Profile</title>
</head>
<body>
<div class="page">
    <p><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a> |
       <a href="${pageContext.request.contextPath}/profile">Profile</a> |
       <a href="${pageContext.request.contextPath}/logout">Logout</a></p>
    <h1>My Profile</h1>
    <div class="box">
        <table>
            <tr><th>Username</th><td><c:out value="${sessionScope.username}"/></td></tr>
            <tr><th>Full Name</th><td><c:out value="${sessionScope.fullName}"/></td></tr>
            <tr><th>Email</th><td><c:out value="${sessionScope.email}"/></td></tr>
        </table>
    </div>
</div>
</body>
</html>
