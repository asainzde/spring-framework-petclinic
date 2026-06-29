<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Backup Status</h2>
    <div class="row">
        <div class="col-md-12">
            <p>Photo data backup verification in progress.</p>
            <p>Total bytes processed: <c:out value="${backupSize}"/>.</p>
            <div class="progress mb-3">
                <div class="progress-bar progress-bar-striped active" role="progressbar" style="width: 45%;" aria-valuenow="45" aria-valuemin="0" aria-valuemax="100">45%</div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-2">
            <a href="<spring:url value="/stats" htmlEscape="true" />">Back to Stats</a>
        </div>
    </div>
</petclinic:layout>
