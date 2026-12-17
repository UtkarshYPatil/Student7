<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="page">
    <h1>Login</h1>
    <c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>
    <c:if test="${param.expired == 'true'}"><p class="error">Your session expired or is invalid. Please log in again.</p></c:if>
    <c:if test="${param.expired == 'false'}"><p class="error">Please log in to open that page.</p></c:if>
    <c:if test="${param.logout == 'true'}"><p class="success">You have been logged out.</p></c:if>
    <form class="box" action="login" method="post">
        <label>Username <input type="text" name="username" required></label>
        <label>Password <input type="password" name="password" required></label>
        <button type="submit">Login</button>
    </form>
    <p>Demo user: student / student123</p>
</div>
</body>
</html>
