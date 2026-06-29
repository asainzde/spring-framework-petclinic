<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Cache Performance</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Current cache entries: <c:out value="${cacheSize}"/>.</p>
            <table id="cacheTable" class="table table-striped" aria-describedby="cache data">
                <thead>
                <tr>
                    <th scope="col">Owner</th>
                    <th scope="col">City</th>
                    <th scope="col">Pets</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${pageData}" var="entry">
                    <tr>
                        <td><c:out value="${entry.key}"/></td>
                        <td><c:out value="${entry.value.city}"/></td>
                        <td><c:out value="${entry.value.pets}"/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="row">
        <div class="col-md-2">
            <a href="<spring:url value="/stats" htmlEscape="true" />">Back to Stats</a>
        </div>
    </div>
</petclinic:layout>
