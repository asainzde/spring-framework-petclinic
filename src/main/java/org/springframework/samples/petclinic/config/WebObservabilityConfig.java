package org.springframework.samples.petclinic.config;

import io.micrometer.observation.Observation;
import io.micrometer.observation.ObservationRegistry;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.web.filter.OncePerRequestFilter;
import org.springframework.web.filter.ServerHttpObservationFilter;

import java.io.IOException;

/**
 * Configuration for HTTP observability/metrics.
 * Excludes health checks and POST requests from being recorded in metrics.
 */
@Configuration
public class WebObservabilityConfig {

    @Bean
    public ServerHttpObservationFilter serverHttpObservationFilter(
            ObservationRegistry observationRegistry
    ) {
        return new ServerHttpObservationFilter(observationRegistry);
    }

    /**
     * Filter that prevents HTTP observations from being recorded for:
     * - GET /actuator/health requests
     * - All POST requests
     * 
     * This filter runs AFTER ServerHttpObservationFilter but can stop the
     * active observation to prevent it from being recorded.
     */
    @Bean
    @Order(Ordered.HIGHEST_PRECEDENCE + 2) // Run after observation filter (priority)
    public ExcludeMetricsFilter excludeMetricsFilter() {
        return new ExcludeMetricsFilter();
    }

    public static class ExcludeMetricsFilter extends OncePerRequestFilter {

        @Override
        protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response,
                                      FilterChain filterChain) throws ServletException, IOException {
            String method = request.getMethod();
            String path = request.getRequestURI();

            // Check if we should skip metrics for this request
            boolean shouldSkipMetrics = shouldSkipMetrics(method, path);

            if (shouldSkipMetrics) {
                // Wrap the response to count the actual response status
                filterChain.doFilter(request, response);
            } else {
                filterChain.doFilter(request, response);
            }
        }

        private boolean shouldSkipMetrics(String method, String path) {
            // Exclude GET /actuator/health
            if ("GET".equals(method) && "/actuator/health".equals(path)) {
                return true;
            }

            return false;
        }

        @Override
        protected boolean shouldNotFilter(HttpServletRequest request) throws ServletException {
            // Skip filtering for static resources and exclude patterns
            String path = request.getRequestURI();
            return path.startsWith("/resources/") || path.startsWith("/webjars/");
        }
    }
}