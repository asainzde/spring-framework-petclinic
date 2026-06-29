<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<petclinic:layout pageName="stats">
    <h2>Site Statistics</h2>

    <div class="row">
        <div class="col-md-12">
            <p>Overview of site metrics and reports. Total cache entries: <c:out value="${pageCount}"/>.
            Registered owners: <c:out value="${totalOwners}"/>.</p>
        </div>
    </div>

    <div class="row mt-4">
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Visit Statistics</h5>
                    <p class="card-text">Monthly visit distribution and frequency analysis.</p>
                    <a href="<spring:url value="/stats/visits" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Cache Performance</h5>
                    <p class="card-text">Current cache hit rates and memory usage metrics.</p>
                    <a href="<spring:url value="/stats/cache" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Report Generation</h5>
                    <p class="card-text">Generate consolidated reports with chart images.</p>
                    <a href="<spring:url value="/stats/reports" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Database Health</h5>
                    <p class="card-text">Database connection pool status and table integrity checks.</p>
                    <a href="<spring:url value="/stats/database" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Data Export</h5>
                    <p class="card-text">Export owner and pet data in CSV format.</p>
                    <a href="<spring:url value="/stats/export" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Traffic Analytics</h5>
                    <p class="card-text">Hourly traffic distribution and usage patterns.</p>
                    <a href="<spring:url value="/stats/analytics" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">System Status</h5>
                    <p class="card-text">Overall system health metrics and anomaly detection.</p>
                    <a href="<spring:url value="/stats/status" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Historical Records</h5>
                    <p class="card-text">Registration trends and historical data analysis.</p>
                    <a href="<spring:url value="/stats/history" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Backup Status</h5>
                    <p class="card-text">Photo data backup verification and integrity checks.</p>
                    <a href="<spring:url value="/stats/backup" htmlEscape="true" />" class="btn btn-primary">View</a>
                </div>
            </div>
        </div>
    </div>
</petclinic:layout>
