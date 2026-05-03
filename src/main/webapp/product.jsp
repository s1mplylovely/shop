<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="${product.name}" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/catalog">Каталог</a>
        <c:if test="${not empty product.categories}">
            / <a href="${pageContext.request.contextPath}/catalog?categoryId=${product.categories[0].id}">${product.categories[0].name}</a>
        </c:if>
        / <span>${product.name}</span>
    </div>

    <div class="product-detail">
        <div class="product-detail-img-wrap">
            <c:choose>
                <c:when test="${not empty product.imageUrl}">
                    <img src="${product.imageUrl}" alt="${product.name}" class="product-detail-img">
                </c:when>
                <c:otherwise>
                    <div class="product-detail-img-placeholder">Фото</div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="product-detail-info">
            <h1 class="product-detail-name">${product.name}</h1>

            <c:if test="${not empty product.categories}">
                <div class="product-detail-categories">
                    <c:forEach var="cat" items="${product.categories}">
                        <a href="${pageContext.request.contextPath}/catalog?categoryId=${cat.id}" class="pill">${cat.name}</a>
                    </c:forEach>
                </div>
            </c:if>

            <div class="product-detail-price">
                <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽
            </div>

            <div class="product-stock ${product.stockQuantity > 0 ? 'in-stock' : 'out-stock'}" style="margin-bottom:1rem;">
                <c:choose>
                    <c:when test="${product.stockQuantity > 0}">В наличии: ${product.stockQuantity} шт.</c:when>
                    <c:otherwise>Нет в наличии</c:otherwise>
                </c:choose>
            </div>

            <c:if test="${not empty product.description}">
                <div class="product-detail-desc">
                    <h3>Описание</h3>
                    <p>${product.description}</p>
                </div>
            </c:if>

            <c:if test="${product.stockQuantity > 0}">
                <form action="${pageContext.request.contextPath}/cart/add" method="post" class="add-to-cart-form detail-cart-form">
                    <input type="hidden" name="productId" value="${product.id}">
                    <div class="qty-row">
                        <label for="quantity">Количество:</label>
                        <input type="number" id="quantity" name="quantity" value="1"
                            min="1" max="${product.stockQuantity}" class="qty-input">
                    </div>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <button type="submit" class="btn btn-primary btn-lg">В корзину</button>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary btn-lg">Войдите, чтобы купить</a>
                        </c:otherwise>
                    </c:choose>
                </form>
            </c:if>

            <a href="${pageContext.request.contextPath}/catalog" class="btn btn-outline" style="margin-top:1rem;">← Назад в каталог</a>
        </div>
    </div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
