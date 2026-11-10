<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:choose>
    <c:when test="${empty chatMessages}">
        <p class="request-hint">Сообщений пока нет.</p>
    </c:when>
    <c:otherwise>
        <ol class="purchase-chat-messages">
            <c:forEach items="${chatMessages}" var="message">
                <li class="${message.author_id eq sessionScope.userId ? 'purchase-chat-own' : ''}">
                    <div class="purchase-chat-meta">
                        <strong><c:out value="${message.login}"/></strong>
                        <span><c:out value="${message.sent_at_label}"/> МСК</span>
                    </div>
                    <p><c:out value="${message.body}"/></p>
                </li>
            </c:forEach>
        </ol>
    </c:otherwise>
</c:choose>
