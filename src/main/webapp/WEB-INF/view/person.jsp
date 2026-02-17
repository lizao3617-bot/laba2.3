<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="domain.Person"%>
<%@ page import="domain.Role"%>

<%
    // Тестовые данные для должностей
    Role r1 = new Role(1, "Мастер-универсал");
    Role r2 = new Role(2, "Специалист по ремонту");
    Role r3 = new Role(3, "Старший мастер");
    Role r4 = new Role(4, "Мастер-консультант");
    Role[] roles = new Role[]{r1, r2, r3, r4};
    pageContext.setAttribute("roles", roles);

    // Тестовые данные для мастеров
    Person p1 = new Person(1, "Иван", "Петров", "+7 (961) 289-55-24", 1, r1);
    Person p2 = new Person(2, "Петр", "Иванов", "+7 (961) 289-44-39", 2, r2);
    Person p3 = new Person(3, "Сергей", "Сидоров", "+7 (961) 289-33-57", 3, r3);
    Person p4 = new Person(4, "Андрей", "Козлов", "+7 (961) 289-44-39", 4, r4);
    Person[] persons = new Person[]{p1, p2, p3, p4};
    pageContext.setAttribute("persons", persons);
%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
    <title>Мастера</title>
</head>
<body>
    <jsp:include page="/WEB-INF/jspf/header.jsp" />
    <div id="main">
        <aside class="leftAside">
            <h3>Список мастеров</h3>
            <table>
                <thead>
                    <tr>
                        <th>Код</th>
                        <th>ФИО</th>
                        <th>Должность</th>
                        <th>Телефон</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="person" items="${persons}">
                        <tr>
                            <td>${person.id}</td>
                            <td>${person.lastName} ${person.firstName}</td>
                            <td>${person.role.namerole}</td>
                            <td>${person.phone}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </aside>
        <section>
            <article>
                <h3>Новый мастер</h3>
                <div class="text-article">
                    <form method="POST" action="${pageContext.request.contextPath}/masters">
                        <p>
                            <label for="lastname">Фамилия:</label>
                            <input type="text" id="lastname" name="lastname" required />
                        </p>
                        <p>
                            <label for="firstname">Имя:</label>
                            <input type="text" id="firstname" name="firstname" required />
                        </p>
                        <p>
                            <label for="phone">Телефон:</label>
                            <input type="text" id="phone" name="phone" placeholder="+7 (999) 999-99-99" required />
                        </p>
                        <p>
                            <label for="role">Должность:</label>
                            <select id="role" name="role" required>
                                <option value="" disabled selected>Выберите должность</option>
                                <c:forEach var="role" items="${roles}">
                                    <option value="${role.id}">${role.namerole}</option>
                                </c:forEach>
                            </select>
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