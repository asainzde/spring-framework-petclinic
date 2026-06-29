<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Historical Records</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Registration trends over time.</p>
            <table id="historyTable" class="table table-striped" aria-describedby="registration history">
                <thead>
                <tr>
                    <th scope="col">Period</th>
                    <th scope="col">Registrations</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${registrationTrend}" var="entry">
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
