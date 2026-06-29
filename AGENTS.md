# AGENTS.md

Agent guidance for the `spring-framework-petclinic` repository.

## Critical: This is NOT Spring Boot

Plain **Spring Framework 7.0.x** with XML configuration. No `@SpringBootApplication`, no embedded-server starter, no `application.properties`/`application.yml`. Do not add Spring Boot starters or annotations.

- App bootstrap: `PetclinicInitializer.java` (extends `AbstractDispatcherServletInitializer`) — **no `web.xml`**
- All Spring XML config lives in `src/main/resources/spring/` (intentional; documented in `WEB-INF/no-spring-config-files-there.txt`)
- Views are **JSP**, not Thymeleaf (`src/main/webapp/WEB-INF/jsp/`)

## Build & Run

```bash
# Run app (default: H2 in-memory, jpa profile)
./mvnw jetty:run-war

# MySQL or PostgreSQL
./mvnw jetty:run-war -P MySQL
./mvnw jetty:run-war -P PostgreSQL

# Full verification (preferred — includes JaCoCo)
./mvnw verify

# Tests only
./mvnw test

# Single test class
./mvnw test -Dtest=OwnerControllerTests

# Regenerate CSS from SCSS (required after .scss edits)
./mvnw generate-resources -P css

# Build Docker image (Jib)
mvn jib:build
```

Requirements: Java 17+, Maven 3.8.4+ (wrapper pins 3.8.4).

## Test Naming — Silent Trap

Surefire is configured to match only `**/*Tests.java` (plural). A file named `FooTest.java` (no trailing `s`) **compiles but never runs**. Always name test classes `*Tests.java`.

## Test Structure

| Layer | Annotation | Notes |
|---|---|---|
| Model | Plain JUnit | No Spring context |
| Service | `@SpringJUnitConfig` + `@ActiveProfiles` | Loads `classpath:spring/business-config.xml` |
| Web | `@SpringJUnitWebConfig` | Uses Mockito mock of `ClinicService` via `mvc-test-config.xml` |

- Service tests extend `AbstractClinicServiceTests`; three concrete subclasses activate `jpa`, `jdbc`, or `spring-data-jpa` profiles.
- All `@Transactional` test methods auto-rollback — no teardown scripts needed.
- Spring XML config files for tests may live in `src/test/java/` alongside the test class (the pom explicitly declares that directory as a test resource source).

## Persistence Profiles

| Profile | Implementation | Activated by default? |
|---|---|---|
| `jpa` | Plain JPA/Hibernate (`repository/jpa/`) | **Yes** (hardcoded in `PetclinicInitializer`) |
| `spring-data-jpa` | Spring Data JPA (`repository/springdatajpa/`) | No |
| `jdbc` | `JdbcClient` (`repository/jdbc/`) | No |

Override: `-Dspring.profiles.active=jdbc` (runtime) or `@ActiveProfiles` (tests).

Database is initialized via `<jdbc:initialize-database>` (plain SQL) on every startup — no Flyway or Liquibase.

## Jackson 3.x — Changed groupId

Jackson 3.x (used here) moved to groupId **`tools.jackson`**. Do not use the old `com.fasterxml.jackson` coordinates — they will fail to resolve.

```xml
<!-- Correct -->
<groupId>tools.jackson.core</groupId>
<artifactId>jackson-databind</artifactId>

<!-- Wrong (Jackson 2.x) -->
<groupId>com.fasterxml.jackson.core</groupId>
```

## Compiler `<parameters>true</parameters>` Is Load-Bearing

Required since Spring Framework 6.1 for runtime method-parameter name resolution. Without it, Spring cannot map controller method parameters without explicit `@RequestParam(name=...)`. Do not remove this from `pom.xml`.

## Generated CSS

`src/main/webapp/resources/css/petclinic.css` is generated from `src/main/webapp/resources/scss/petclinic.scss`. After editing SCSS, run:

```bash
./mvnw generate-resources -P css
```

The CSS file is marked `linguist-generated=true` in `.gitattributes`.

## CI

- **PRs:** `./mvnw -B verify` on Java 17 and 21.
- **`main` branch:** Same + SonarCloud scan (`SONAR_TOKEN` secret required).
- **OpenCode agent:** Triggered by `/oc` or `/opencode` comments in issues/PRs via `opencode.yml`.

## JUnit Version

The project uses **JUnit Jupiter 6.0.2** (`junit-jupiter.version` property) — JUnit 6, a distinct major version from the more common JUnit 5.
