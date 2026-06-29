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
package org.springframework.samples.petclinic.config;

import io.micrometer.core.instrument.MeterRegistry;
import io.micrometer.core.instrument.Tag;
import io.micrometer.core.instrument.binder.jvm.ClassLoaderMetrics;
import io.micrometer.core.instrument.binder.jvm.JvmGcMetrics;
import io.micrometer.core.instrument.binder.jvm.JvmMemoryMetrics;
import io.micrometer.core.instrument.binder.jvm.JvmThreadMetrics;
import io.micrometer.core.instrument.binder.logging.LogbackMetrics;
import io.micrometer.core.instrument.binder.system.FileDescriptorMetrics;
import io.micrometer.core.instrument.binder.system.ProcessorMetrics;
import io.micrometer.core.instrument.binder.system.UptimeMetrics;
import io.micrometer.core.instrument.config.MeterFilter;
import io.micrometer.registry.otlp.OtlpConfig;
import io.micrometer.registry.otlp.OtlpMeterRegistry;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

import java.time.Duration;
import java.util.Arrays;
import java.util.Map;

/**
 * Micrometer and Prometheus metrics configuration for Grafana APM integration.
 * This configuration provides:
 * - Prometheus metrics registry for scraping by Grafana
 * - OTLP metrics registry for pushing metrics to Grafana Agent/Collector
 * - JVM metrics (memory, GC, threads, class loader)
 * - System metrics (CPU, file descriptors, uptime)
 * - Logback metrics (log counts by level)
 *
 * @author Petclinic Team
 */
@Configuration
public class MetricsConfiguration {

    private String otlpMetricsEndpoint;

    @Value("${otel.metrics.export.interval:60}")
    private int metricsExportInterval;

    @Value("${otel.exporter.otlp.metrics.endpoint:}")
    public void setOtlpMetricsEndpoint(String propertyEndpoint) {
        String envEndpoint = System.getenv("OTEL_EXPORTER_OTLP_METRICS_ENDPOINT");
        this.otlpMetricsEndpoint = (envEndpoint != null && !envEndpoint.isBlank()) ? envEndpoint
            : (!propertyEndpoint.isBlank()) ? propertyEndpoint
            : "http://localhost:4318/v1/metrics";
    }

    @Bean
    @Profile("never") // Disabled: OTel SDK (OpenTelemetryConfiguration) already exports metrics via gRPC; enabling this caused double-transmission and FRAME_SIZE_ERROR on the HTTP/4318 path
    public OtlpMeterRegistry otlpMeterRegistry() {
        OtlpConfig otlpConfig = new OtlpConfig() {
            @Override
            public String url() {
                return otlpMetricsEndpoint;
            }

            @Override
            public Duration step() {
                return Duration.ofSeconds(metricsExportInterval);
            }

            @Override
            public Map<String, String> resourceAttributes() {
                return Map.of(
                    "service.name", "petclinic",
                    "service.version", "7.0.3"
                );
            }

            @Override
            public String get(String key) {
                return null;
            }
        };

        return new OtlpMeterRegistry(otlpConfig, io.micrometer.core.instrument.Clock.SYSTEM);
    }

    @Bean
    public JvmMemoryMetrics jvmMemoryMetrics(MeterRegistry meterRegistry) {
        JvmMemoryMetrics metrics = new JvmMemoryMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public JvmGcMetrics jvmGcMetrics(MeterRegistry meterRegistry) {
        JvmGcMetrics metrics = new JvmGcMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public JvmThreadMetrics jvmThreadMetrics(MeterRegistry meterRegistry) {
        JvmThreadMetrics metrics = new JvmThreadMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public ClassLoaderMetrics classLoaderMetrics(MeterRegistry meterRegistry) {
        ClassLoaderMetrics metrics = new ClassLoaderMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public ProcessorMetrics processorMetrics(MeterRegistry meterRegistry) {
        ProcessorMetrics metrics = new ProcessorMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public FileDescriptorMetrics fileDescriptorMetrics(MeterRegistry meterRegistry) {
        FileDescriptorMetrics metrics = new FileDescriptorMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public UptimeMetrics uptimeMetrics(MeterRegistry meterRegistry) {
        UptimeMetrics metrics = new UptimeMetrics();
        metrics.bindTo(meterRegistry);
        return metrics;
    }

    @Bean
    public LogbackMetrics logbackMetrics(MeterRegistry meterRegistry) {
        try {
            // Check if Logback is actually being used (not Maven's SLF4J simple logger)
            String factoryClass = LoggerFactory.getILoggerFactory().getClass().getName();
            if ("ch.qos.logback.classic.LoggerContext".equals(factoryClass)) {
                LogbackMetrics metrics = new LogbackMetrics();
                metrics.bindTo(meterRegistry);
                return metrics;
            } else {
                // SLF4J is using a different implementation (e.g., Maven's simple logger)
                return null;
            }
        } catch (Exception e) {
            // Logback is not available or initialization failed
            return null;
        }
    }

    /**
     * Add common tags to all metrics for better filtering
     */
    @Bean
    public MeterFilter commonTags() {
        return MeterFilter.commonTags(
            Arrays.asList(
                Tag.of("application", "petclinic")
            )
        );
    }
}
