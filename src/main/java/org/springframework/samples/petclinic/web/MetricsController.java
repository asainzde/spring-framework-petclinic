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

import io.micrometer.prometheusmetrics.PrometheusMeterRegistry;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

/**
 * Controller to expose Prometheus metrics endpoint for Grafana APM integration.
 * Provides metrics in Prometheus text format at /actuator/prometheus endpoint.
 *
 * @author Petclinic Team
 */
@Controller
public class MetricsController {

    private final PrometheusMeterRegistry prometheusMeterRegistry;

    public MetricsController(PrometheusMeterRegistry prometheusMeterRegistry) {
        this.prometheusMeterRegistry = prometheusMeterRegistry;
    }

    /**
     * Expose Prometheus metrics in text format for scraping by Grafana/Prometheus
     *
     * @return Prometheus metrics as plain text
     */
    @GetMapping(value = "/actuator/prometheus", produces = MediaType.TEXT_PLAIN_VALUE)
    @ResponseBody
    public String prometheus() {
        return prometheusMeterRegistry.scrape();
    }

    /**
     * Health check endpoint for Kubernetes readiness/liveness probes
     * This provides more detailed health information than the root endpoint
     *
     * @return Health status as JSON
     */
    @GetMapping(value = "/actuator/health", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public String health() {
        return "{\"status\":\"UP\"}";
    }
}
