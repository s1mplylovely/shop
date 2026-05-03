<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Регистрация" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-title">Регистрация</h1>

            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth/register" method="post" class="auth-form" novalidate>
                <div class="form-group">
                    <label for="name">Имя</label>
                    <input type="text" id="name" name="name" class="form-control"
                        value="${not empty name ? name : ''}" required minlength="2" maxlength="100"
                        autocomplete="name" placeholder="Ваше имя">
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" class="form-control"
                        value="${not empty email ? email : ''}" required autocomplete="email"
                        placeholder="example@mail.com">
                </div>
                <div class="form-group">
                    <label for="password">Пароль</label>
                    <input type="password" id="password" name="password" class="form-control"
                        required minlength="6" autocomplete="new-password" placeholder="Минимум 6 символов">
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Подтвердите пароль</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control"
                        required minlength="6" autocomplete="new-password" placeholder="Повторите пароль">
                </div>
                <button type="submit" class="btn btn-primary btn-full">Зарегистрироваться</button>
            </form>

            <p class="auth-switch">Уже есть аккаунт?
                <a href="${pageContext.request.contextPath}/auth/login">Войдите</a>
            </p>
        </div>
    </div>
<jsp:include page="/WEB-INF/views/footer.jsp"/>
