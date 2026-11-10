<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="statusCode" value="${requestScope['jakarta.servlet.error.status_code']}"/>
<!DOCTYPE html>
<html lang="ru">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Купи-мне!</title>
        <link rel="stylesheet" href="<c:url value='/styles.css?v=ambient-2'/>">
<%@ include file="/WEB-INF/fragments/app-icons.jspf" %>

    <script src="<c:url value='/scripts/theme.js'/>"></script></head>
    <body>
        <%@ include file="/WEB-INF/fragments/header.jspf" %>
        <main class="margin main-container">
            <h1>Ошибка <c:out value="${statusCode}"/></h1>
            <p>
                <c:choose>
                    <c:when test="${statusCode eq 400}">Не удалось обработать запрос. Проверьте введённые данные и попробуйте ещё раз.</c:when>
                    <c:when test="${statusCode eq 401}">Чтобы открыть эту страницу, нужно войти в аккаунт.</c:when>
                    <c:when test="${statusCode eq 403}">Доступ к странице или действию ограничен. Если ошибка возникла при отправке формы, обновите страницу и попробуйте снова.</c:when>
                    <c:when test="${statusCode eq 404}">Страница не найдена. Проверьте адрес или откройте нужный раздел с главной.</c:when>
                    <c:when test="${statusCode eq 405}">Это действие недоступно по этому адресу. Откройте нужную страницу с главной.</c:when>
                    <c:when test="${statusCode eq 413}">Запрос слишком большой. Если вы прикрепили файл, уменьшите его размер и попробуйте снова.</c:when>
                    <c:when test="${statusCode eq 429}">Слишком много запросов за короткое время. Подождите немного и попробуйте снова.</c:when>
                    <c:when test="${statusCode eq 503}">Сервис временно недоступен. Попробуйте зайти чуть позже.</c:when>
                    <c:when test="${statusCode ge 500}">На сервере произошла ошибка. Попробуйте повторить действие чуть позже.</c:when>
                    <c:otherwise>Не удалось выполнить действие. Вернитесь на главную и попробуйте снова.</c:otherwise>
                </c:choose>
            </p>
            <a class="button-link" href="<c:url value='/'/>">На главную</a>
        </main>
    </body>
</html>
