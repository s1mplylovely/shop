<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Вход" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-title">Вход</h1>

            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth/login" method="post" class="auth-form" novalidate>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" class="form-control"
                        value="${not empty email ? email : ''}" required autocomplete="email" placeholder="example@mail.com">
                </div>
                <div class="form-group">
                    <label for="password">Пароль</label>
                    <input type="password" id="password" name="password" class="form-control"
                        required autocomplete="current-password" placeholder="Ваш пароль">
                </div>
                <button type="submit" class="btn btn-primary btn-full">Войти</button>
            </form>

            <p class="auth-switch">Нет аккаунта?
                <a href="${pageContext.request.contextPath}/auth/register">Зарегистрируйтесь</a>
            </p>
        </div>
    </div>
<jsp:include page="/WEB-INF/views/footer.jsp"/>
