<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Traffic Analytics</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Hourly traffic distribution.</p>
            <table id="trafficTable" class="table table-striped" aria-describedby="hourly traffic">
                <thead>
                <tr>
                    <th scope="col">Hour</th>
                    <th scope="col">Visitors</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${hourlyTraffic}" var="traffic" varStatus="loop">
                    <tr>
                        <td><c:out value="${loop.index}"/>:00 - <c:out value="${loop.index + 1}"/>:00</td>
                        <td><c:out value="${traffic}"/></td>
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
