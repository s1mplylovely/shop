<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="error-page">
    <div class="error-code">404</div>
    <h1>Страница не найдена</h1>
    <a href="${pageContext.request.contextPath}/catalog" class="btn btn-primary">На главную</a>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>