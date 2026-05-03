<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Корзина" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>
    <div class="page-header">
        <h1>Корзина</h1>
    </div>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>
    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="empty-state">
                <h2>Корзина пуста</h2>
                <p>Добавьте товары из каталога, чтобы сделать заказ</p>
                <a href="${pageContext.request.contextPath}/catalog" class="btn btn-primary">Перейти в каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-layout">
                <div class="cart-items">
                    <c:forEach var="item" items="${cartItems}">
                        <div class="cart-item">
                            <div class="cart-item-img">
                                <c:choose>
                                    <c:when test="${not empty item.productImageUrl}">
                                        <img src="${item.productImageUrl}" alt="${item.productName}" loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="cart-img-placeholder">Фото</div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="cart-item-details">
                                <a href="${pageContext.request.contextPath}/catalog/product?id=${item.productId}" class="cart-item-name">
                                    ${item.productName}
                                </a>
                                <div class="cart-item-price">
                                    <fmt:formatNumber value="${item.productPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽
                                    × ${item.quantity} =
                                    <strong><fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽</strong>
                                </div>
                            </div>
                            <form action="${pageContext.request.contextPath}/cart/remove" method="post" class="cart-remove-form">
                                
                                <input type="hidden" name="productId" value="${item.productId}">
                                <button type="submit" class="btn btn-danger btn-sm" title="Удалить из корзины">✕</button>
                            </form>
                        </div>
                    </c:forEach>
                </div>

                <div class="cart-summary">
                    <h3>Итого</h3>
                    <div class="cart-total">
                        <fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽
                    </div>

                    <form action="${pageContext.request.contextPath}/orders/create" method="post">
                        
                        <button type="submit" class="btn btn-success btn-full btn-lg">
                            Оформить заказ
                        </button>
                    </form>
                    <a href="${pageContext.request.contextPath}/catalog" class="btn btn-outline btn-full" style="margin-top:0.75rem;">
                        ← Продолжить покупки
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
<jsp:include page="/WEB-INF/views/footer.jsp"/>
