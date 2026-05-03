<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="История заказов" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>
    <div class="page-header">
        <h1>История заказов</h1>
    </div>
    <c:choose>
        <c:when test="${empty orders}">
            <div class="empty-state">
                <h2>Заказов пока нет</h2>
                <p>Оформите свой первый заказ в каталоге!</p>
                <a href="${pageContext.request.contextPath}/catalog" class="btn btn-primary">В каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="orders-list">
                <c:forEach var="order" items="${orders}">
                    <div class="order-card">
                        <div class="order-header">
                            <div class="order-meta">
                                <span class="order-id">Заказ #${order.id}</span>
                                <span class="order-date">
                                    <fmt:formatDate value="${order.createdAt}" pattern="dd.MM.yyyy HH:mm"/>
                                </span>
                            </div>
                            <div class="order-status status-${order.status}">
                                <c:choose>
                                    <c:when test="${order.status == 'в ожидании'}">В ожидании</c:when>
                                    <c:when test="${order.status == 'отправлен'}">Отправлен</c:when>
                                    <c:when test="${order.status == 'получен'}">Получен</c:when>
                                    <c:when test="${order.status == 'отменен'}">Отменён</c:when>
                                    <c:otherwise>${order.status}</c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="order-items-list">
                            <c:forEach var="item" items="${order.items}">
                                <div class="order-item-row">
                                    <div class="order-item-img">
                                        <c:choose>
                                            <c:when test="${not empty item.productImageUrl}">
                                                <img src="${item.productImageUrl}" alt="${item.productName}" loading="lazy">
                                            </c:when>
                                            <c:otherwise><span>Фото</span></c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="order-item-name">
                                        <a href="${pageContext.request.contextPath}/catalog/product?id=${item.productId}">${item.productName}</a>
                                    </div>
                                    <div class="order-item-qty">× ${item.quantity}</div>
                                    <div class="order-item-price">
                                        <fmt:formatNumber value="${item.priceSnapshot}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽/шт.
                                    </div>
                                    <div class="order-item-subtotal">
                                        = <strong><fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽</strong>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="order-footer">
                            <span class="order-total-label">Итого:</span>
                            <span class="order-total">
                                <fmt:formatNumber value="${order.total}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽
                            </span>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <div style="text-align:center; margin-top:2rem;">
                <a href="${pageContext.request.contextPath}/catalog" class="btn btn-outline">← В каталог</a>
            </div>
        </c:otherwise>
    </c:choose>
<jsp:include page="/WEB-INF/views/footer.jsp"/>
