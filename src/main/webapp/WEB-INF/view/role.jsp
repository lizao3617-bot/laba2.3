<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="domain.Role"%>

<%
    // Тестовые данные
    Role r1 = new Role(1, "Мастер-универсал");
    Role r2 = new Role(2, "Специалист по ремонту");
    Role r3 = new Role(3, "Старший мастер");
    Role r4 = new Role(4, "Мастер-консультант");
    Role[] roles = new Role[]{r1, r2, r3, r4};
    pageContext.setAttribute("roles", roles);
%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Должности</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <section>
            <aside class="leftAside">
                <h3>Список должностей</h3>
                <table>
                    <thead>
                        <tr>
                            <th scope="col">Код</th>
                            <th scope="col">Должность</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="role" items="${roles}">
                            <tr>
                                <td>${role.id}</td>
                                <td>${role.namerole}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </aside>
        </section>
        <section>
            <article>
                <h3>Новая должность</h3>
                <div class="text-article">
                    <form method="POST" action="${pageContext.request.contextPath}/roles">
                        <p>
                            <label for="namerole">Наименование должности:</label>
                            <input type="text" id="namerole" name="namerole" required />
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