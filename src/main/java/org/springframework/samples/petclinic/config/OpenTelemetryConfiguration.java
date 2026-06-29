/*
 * Copyright 2002-2024 the original author or authors.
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

import io.opentelemetry.api.OpenTelemetry;
import io.opentelemetry.api.common.Attributes;
import io.opentelemetry.api.trace.Tracer;
import io.opentelemetry.api.trace.propagation.W3CTraceContextPropagator;
import io.opentelemetry.context.propagation.ContextPropagators;
import io.opentelemetry.exporter.otlp.http.metrics.OtlpHttpMetricExporter;
import io.opentelemetry.exporter.otlp.http.trace.OtlpHttpSpanExporter;
import io.opentelemetry.instrumentation.runtimemetrics.java17.*;
import io.opentelemetry.sdk.OpenTelemetrySdk;
import io.opentelemetry.sdk.metrics.SdkMeterProvider;
import io.opentelemetry.sdk.metrics.export.PeriodicMetricReader;
import io.opentelemetry.sdk.resources.Resource;
import io.opentelemetry.sdk.trace.SdkTracerProvider;
import io.opentelemetry.sdk.trace.export.BatchSpanProcessor;
import io.opentelemetry.semconv.ResourceAttributes;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

import java.time.Duration;
import java.util.concurrent.TimeUnit;

/**
 * OpenTelemetry configuration for Grafana observability integration.
 * This configuration provides:
 * - OTLP exporter for metrics and traces to Grafana Agent/Collector
 * - Automatic JVM runtime metrics (Java 17+)
 * - Distributed tracing with W3C Trace Context propagation
 * - Resource attributes for service identification
 *
 * Environment variables:
 * - OTEL_EXPORTER_OTLP_ENDPOINT: OTLP endpoint (default: http://localhost:4317)
 * - OTEL_SERVICE_NAME: Service name (default: petclinic)
 * - OTEL_SERVICE_VERSION: Service version (default: 7.0.3)
 * - OTEL_METRICS_EXPORT_INTERVAL: Metrics export interval in seconds (default: 60)
 *
 * @author Petclinic Team
 */
@Configuration
public class OpenTelemetryConfiguration {

    private static final Logger logger = LoggerFactory.getLogger(OpenTelemetryConfiguration.class);

    private String otlpEndpoint;

    @Value("${otel.service.name:petclinic}")
    private String serviceName;

    @Value("${otel.service.version:7.0.3}")
    private String serviceVersion;

    @Value("${otel.metrics.export.interval:10}")
    private int metricsExportInterval;

    @Value("${otel.exporter.otlp.endpoint:}")
    public void setOtlpEndpoint(String propertyEndpoint) {
        String envEndpoint = System.getenv("OTEL_EXPORTER_OTLP_ENDPOINT");
        this.otlpEndpoint = (envEndpoint != null && !envEndpoint.isBlank()) ? envEndpoint
            : (!propertyEndpoint.isBlank()) ? propertyEndpoint
            : "http://localhost:4317";
    }

    @Bean
    public Resource otelResource() {
        return Resource.getDefault()
            .merge(Resource.create(Attributes.builder()
                .put(ResourceAttributes.SERVICE_NAME, serviceName)
                .put(ResourceAttributes.SERVICE_VERSION, serviceVersion)
                .put("deployment.environment", 
                     System.getenv().getOrDefault("DEPLOYMENT_ENV", "development"))
                .build()));
    }

    @Bean
    @Profile("development")
    public OtlpHttpSpanExporter otlpHttpSpanExporter() {
        logger.info("Configuring OTLP HTTP Span Exporter with endpoint: {}", otlpEndpoint);
        return OtlpHttpSpanExporter.builder()
            .setEndpoint(otlpEndpoint + "/v1/traces")
            .setTimeout(Duration.ofSeconds(10))
            .build();
    }

    @Bean
    @Profile("development")
    public OtlpHttpMetricExporter otlpHttpMetricExporter() {
        logger.info("Configuring OTLP HTTP Metric Exporter with endpoint: {}", otlpEndpoint);
        return OtlpHttpMetricExporter.builder()
            .setEndpoint(otlpEndpoint + "/v1/metrics")
            .setTimeout(Duration.ofSeconds(10))
            .build();
    }


    
    @Bean
    @Profile("development")
    public SdkTracerProvider sdkTracerProvider(Resource resource, OtlpHttpSpanExporter spanExporter) {
        return SdkTracerProvider.builder()
            .addSpanProcessor(BatchSpanProcessor.builder(spanExporter)
                .setScheduleDelay(1, TimeUnit.SECONDS)
                .build())
            .setResource(resource)
            .build();
    }

    @Bean
    @Profile("development")
    public SdkMeterProvider sdkMeterProvider(Resource resource, OtlpHttpMetricExporter metricExporter) {
        SdkMeterProvider meterProvider = SdkMeterProvider.builder()
            .registerMetricReader(
                PeriodicMetricReader.builder(metricExporter)
                    .setInterval(Duration.ofSeconds(metricsExportInterval))
                    .build())
            .setResource(resource)
            .build();

        return meterProvider;
    }

    @Bean
    public RuntimeMetrics runtimeMetrics(OpenTelemetry openTelemetry) {
        // Register Java 17+ runtime metrics after OpenTelemetry is initialized
        try {
            logger.info("Registering OpenTelemetry Java 17+ runtime metrics");
            return RuntimeMetrics.builder(openTelemetry)
                .enableAllFeatures()
                .build();
        } catch (Exception e) {
            logger.warn("Failed to register runtime metrics: {}", e.getMessage());
            return null;
        }
    }

    @Bean
    @Profile("development")
    public OpenTelemetry openTelemetry(SdkTracerProvider tracerProvider, SdkMeterProvider meterProvider) {
        OpenTelemetrySdk openTelemetry = OpenTelemetrySdk.builder()
            .setTracerProvider(tracerProvider)
            .setMeterProvider(meterProvider)
            .setPropagators(ContextPropagators.create(W3CTraceContextPropagator.getInstance()))
            .build();

        logger.info("OpenTelemetry initialized successfully for service: {}", serviceName);
        logger.info("OTLP endpoint: {}", otlpEndpoint);
        logger.info("Metrics export interval: {} seconds", metricsExportInterval);

        // Register shutdown hook
        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            logger.info("Shutting down OpenTelemetry SDK");
            try {
                tracerProvider.close();
                meterProvider.close();
            } catch (Exception e) {
                logger.error("Error during OpenTelemetry shutdown", e);
            }
        }));

        return openTelemetry;
    }

    @Bean
    @Profile("!development")
    public OpenTelemetry openTelemetryNoop() {
        logger.info("OpenTelemetry disabled");
        return OpenTelemetry.noop();
    }

    @Bean
    public Tracer tracer(OpenTelemetry openTelemetry) {
        return openTelemetry.getTracer(serviceName, serviceVersion);
    }
}
