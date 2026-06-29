<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Database Health</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Database table integrity check results.</p>
            <table id="dbTable" class="table table-striped" aria-describedby="database results">
                <thead>
                <tr>
                    <th scope="col">Specialty</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${results}" var="row">
                    <tr>
                        <td><c:out value="${row}"/></td>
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
