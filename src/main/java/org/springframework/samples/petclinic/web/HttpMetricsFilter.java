/*
 * Copyright 2002-2022 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package org.springframework.samples.petclinic.web;

import io.micrometer.core.instrument.MeterRegistry;
import io.micrometer.core.instrument.Timer;
import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.concurrent.TimeUnit;

/**
 * Servlet filter that records HTTP request metrics using Micrometer.
 * Tracks request duration, status codes, and HTTP methods.
 *
 * @author Petclinic Team
 */
@Component
public class HttpMetricsFilter implements Filter {

    private final MeterRegistry meterRegistry;

    public HttpMetricsFilter(MeterRegistry meterRegistry) {
        this.meterRegistry = meterRegistry;
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        if (!(request instanceof HttpServletRequest) || !(response instanceof HttpServletResponse)) {
            chain.doFilter(request, response);
            return;
        }

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        long startTime = System.nanoTime();
        Throwable thrown = null;

        try {
            chain.doFilter(request, response);
        } catch (Throwable t) {
            thrown = t;
            throw t;
        } finally {
            long duration = System.nanoTime() - startTime;
            recordMetrics(httpRequest, httpResponse, duration, thrown);
        }
    }

    private void recordMetrics(HttpServletRequest request, HttpServletResponse response,
                               long durationNanos, Throwable thrown) {
        try {
            String uri = getUri(request);
            String method = request.getMethod();
            String status = String.valueOf(response.getStatus());
            String outcome = getOutcome(response.getStatus(), thrown);

            // Record http.server.requests timer
            Timer.builder("http.server.requests")
                .description("HTTP server request duration")
                .tag("method", method)
                .tag("uri", uri)
                .tag("status", status)
                .tag("outcome", outcome)
                .register(meterRegistry)
                .record(durationNanos, TimeUnit.NANOSECONDS);

        } catch (Exception e) {
            // Ignore metric recording failures to not affect application
        }
    }

    private String getUri(HttpServletRequest request) {
        String uri = request.getRequestURI();
        
        // Normalize URIs to avoid high cardinality
        // Replace numeric IDs with {id}
        uri = uri.replaceAll("/\\d+", "/{id}");
        
        // Limit URI length
        if (uri.length() > 100) {
            uri = uri.substring(0, 100);
        }
        
        return uri;
    }

    private String getOutcome(int status, Throwable thrown) {
        if (thrown != null) {
            return "SERVER_ERROR";
        }
        if (status >= 200 && status < 300) {
            return "SUCCESS";
        }
        if (status >= 300 && status < 400) {
            return "REDIRECTION";
        }
        if (status >= 400 && status < 500) {
            return "CLIENT_ERROR";
        }
        if (status >= 500) {
            return "SERVER_ERROR";
        }
        return "UNKNOWN";
    }
}
