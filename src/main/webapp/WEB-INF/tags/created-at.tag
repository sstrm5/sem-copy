<%@ tag pageEncoding="UTF-8" %>
<%@ attribute name="value" required="true" type="java.util.Date" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="ru_RU" />
<fmt:formatDate value="${value}" pattern="yyyy-MM-dd'T'HH:mm:ssXXX" timeZone="Europe/Moscow" var="iso" />
<time class="creation-stamp" datetime="${iso}">
    <span class="creation-date"><fmt:formatDate value="${value}" pattern="d MMMM yyyy" timeZone="Europe/Moscow" /></span>
    <span class="creation-time"><fmt:formatDate value="${value}" pattern="HH:mm" timeZone="Europe/Moscow" /> МСК</span>
</time>
