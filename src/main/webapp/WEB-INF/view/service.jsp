<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="domain.Service"%>

<%
    // Тестовые данные для услуг
    Service s1 = new Service(1, "Замена экрана", 3000.00, 60);
    Service s2 = new Service(2, "Замена аккумулятора", 1500.00, 45);
    Service s3 = new Service(3, "Диагностика", 500.00, 30);
    Service s4 = new Service(4, "Чистка от пыли", 2000.00, 90);
    Service[] services = new Service[]{s1, s2, s3, s4};
    pageContext.setAttribute("services", services);
%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Услуги</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <aside class="leftAside">
            <h3>Список услуг</h3>
            <table>
                <thead>
                    <tr>
                        <th>Код</th>
                        <th>Название услуги</th>
                        <th>Стоимость (руб.)</th>
                        <th>Продолжительность</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="service" items="${services}">
                        <tr>
                            <td>${service.id}</td>
                            <td>${service.name}</td>
                            <td>${service.cost}</td>
                            <td>${service.formattedDuration}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </aside>
        <section>
            <article>
                <h3>Новая услуга</h3>
                <div class="text-article">
                    <form method="POST" action="${pageContext.request.contextPath}/services">
                        <p>
                            <label for="name">Название услуги:</label>
                            <input type="text" id="name" name="name" required />
                        </p>
                        <p>
                            <label for="cost">Стоимость (руб.):</label>
                            <input type="number" id="cost" name="cost" step="0.01" min="0" required />
                        </p>
                        <p>
                            <label for="duration">Продолжительность (мин):</label>
                            <input type="number" id="duration" name="duration" min="5" step="5" required />
                        </p>
                        <p>
                            <button type="submit">Добавить</button>
                        </p>
                    </form>
                </div>
            </article>
        </section>
    </div>
    <jsp:include page="/WEB-INF/jspf/footer.jsp" />
</body>
</html>