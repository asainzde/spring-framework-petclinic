# syntax=docker/dockerfile:1.6

# ---- Build stage ---------------------------------------------------------
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

# Cache dependencies first
COPY pom.xml ./
COPY .mvn .mvn
RUN mvn -B -q dependency:go-offline || true

# Build the WAR
COPY src ./src
RUN mvn -B -DskipTests package

# ---- Runtime stage -------------------------------------------------------
FROM tomcat:11.0-jdk17-temurin

# Remove default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy OpenTelemetry Java Agent for auto-instrumentation
COPY opentelemetry-javaagent.jar /opt/opentelemetry-javaagent.jar

# Deploy the petclinic WAR as ROOT so it is served at /
COPY --from=build /workspace/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Configure CATALINA_OPTS with Java agent
ENV CATALINA_OPTS="-Xms256m -Xmx512m -javaagent:/opt/opentelemetry-javaagent.jar"

EXPOSE 8080
CMD ["catalina.sh", "run"]
