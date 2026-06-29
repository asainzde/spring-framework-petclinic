<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>System Status</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Overall system health metrics.</p>
            <table id="statusTable" class="table table-striped" aria-describedby="system status">
                <thead>
                <tr>
                    <th scope="col">Metric</th>
                    <th scope="col">Value</th>
                </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Total Owners</td>
                        <td><c:out value="${totalOwners}"/></td>
                    </tr>
                    <tr>
                        <td>Total Pets</td>
                        <td><c:out value="${totalPets}"/></td>
                    </tr>
                    <tr>
                        <td>Total Visits</td>
                        <td><c:out value="${totalVisits}"/></td>
                    </tr>
                    <tr>
                        <td>Average Pets per Owner</td>
                        <td><c:out value="${averagePets}"/></td>
                    </tr>
                    <tr>
                        <td>Visit Ratio</td>
                        <td><c:out value="${visitRatio}"/></td>
                    </tr>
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
