<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty pageTitle ? pageTitle.concat(' — Shop') : 'Shop'}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header class="site-header">
    <div class="container header-inner">
        <a href="${pageContext.request.contextPath}/catalog" class="logo">Магазин</a>
        <nav class="main-nav">
            <a href="${pageContext.request.contextPath}/catalog" class="nav-link">Каталог</a>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/cart" class="nav-link cart-link">
                        Корзина<c:if test="${not empty sessionScope.cartCount and sessionScope.cartCount > 0}">
                            <span class="cart-badge">${sessionScope.cartCount}</span>
                        </c:if>
                    </a>
                    <a href="${pageContext.request.contextPath}/orders" class="nav-link">История заказов</a>
                    <span class="nav-user">${sessionScope.user.name}</span>
                    <form action="${pageContext.request.contextPath}/auth/logout" method="get" style="display:inline;">
                        <button type="submit" class="btn-logout">Выйти</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/auth/login" class="nav-link">Войти</a>
                    <a href="${pageContext.request.contextPath}/auth/register" class="nav-link btn-register">Зарегистрироваться</a>
                </c:otherwise>
            </c:choose>
        </nav>
        <button class="burger" aria-label="Меню" onclick="document.querySelector('.main-nav').classList.toggle('open')">☰</button>
    </div>
</header>
<main class="container main-content">
<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert alert-success">${sessionScope.successMessage}</div>
    <c:remove var="successMessage" scope="session"/>
</c:if>
<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert alert-error">${sessionScope.errorMessage}</div>
    <c:remove var="errorMessage" scope="session"/>
</c:if>
