<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Visit Statistics</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Monthly visit distribution per owner.</p>
            <table id="visitStatsTable" class="table table-striped" aria-describedby="visit statistics">
                <thead>
                <tr>
                    <th scope="col">Owner</th>
                    <th scope="col">Total Visits</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${visitCounts}" var="entry">
                    <tr>
                        <td><c:out value="${entry.key}"/></td>
                        <td><c:out value="${entry.value}"/></td>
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
