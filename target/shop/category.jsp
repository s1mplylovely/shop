<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Категория: ${selectedCategory.name}" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>
    <div class="page-header">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/catalog">Каталог</a> /
            <span>${selectedCategory.name}</span>
        </div>
        <h1>${selectedCategory.name}</h1>
        <div class="category-pills">
            <a href="${pageContext.request.contextPath}/catalog" class="pill">Все товары</a>
            <c:forEach var="cat" items="${categories}">
                <a href="${pageContext.request.contextPath}/catalog?categoryId=${cat.id}"
                class="pill ${cat.id == selectedCategory.id ? 'pill-active' : ''}">${cat.name}</a>
            </c:forEach>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty products}">
            <div class="empty-state">
                <p>В этой категории пока нет товаров.</p>
                <a href="${pageContext.request.contextPath}/catalog" class="btn btn-primary">Весь каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="products-grid">
                <c:forEach var="product" items="${products}">
                    <div class="product-card">
                        <a href="${pageContext.request.contextPath}/catalog/product?id=${product.id}" class="product-img-link">
                            <c:choose>
                                <c:when test="${not empty product.imageUrl}">
                                    <img src="${product.imageUrl}" alt="${product.name}" class="product-img" loading="lazy">
                                </c:when>
                                <c:otherwise>
                                    <div class="product-img-placeholder">Фото</div>
                                </c:otherwise>
                            </c:choose>
                        </a>
                        <div class="product-info">
                            <a href="${pageContext.request.contextPath}/catalog/product?id=${product.id}" class="product-name">${product.name}</a>
                            <div class="product-price">
                                <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₽
                            </div>
                            <div class="product-stock ${product.stockQuantity > 0 ? 'in-stock' : 'out-stock'}">
                                ${product.stockQuantity > 0 ? 'В наличии: '.concat(product.stockQuantity.toString()) : 'Нет в наличии'}
                            </div>
                            <c:if test="${product.stockQuantity > 0}">
                                <form action="${pageContext.request.contextPath}/cart/add" method="post" class="add-to-cart-form">
                                    
                                    <input type="hidden" name="productId" value="${product.id}">
                                    <input type="hidden" name="quantity" value="1">
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user}">
                                            <button type="submit" class="btn btn-primary btn-full">В корзину</button>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary btn-full">В корзину</a>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <c:if test="${totalPages > 1}">
                <div class="pagination">
                    <c:if test="${currentPage > 1}">
                        <a href="?id=${selectedCategory.id}&page=${currentPage - 1}" class="page-btn">‹</a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="p">
                        <a href="?id=${selectedCategory.id}&page=${p}" class="page-btn ${p == currentPage ? 'page-btn-active' : ''}">${p}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?id=${selectedCategory.id}&page=${currentPage + 1}" class="page-btn">›</a>
                    </c:if>
                </div>
            </c:if>
        </c:otherwise>
    </c:choose>
<jsp:include page="/WEB-INF/views/footer.jsp"/>
