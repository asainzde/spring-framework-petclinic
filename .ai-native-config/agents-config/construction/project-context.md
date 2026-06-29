# Construction Context — spring-framework-petclinic

## Build Commands

```bash
# Full build + tests (preferred)
./mvnw verify

# Compile only
./mvnw compile -q

# Tests only
./mvnw test

# Run single test class
./mvnw test -Dtest=OwnerControllerTests

# Regenerate CSS after editing SCSS
./mvnw generate-resources -P css
```

## Architecture Overview

Plain **Spring Framework 7.0.x** — NOT Spring Boot. Key differences:
- No `@SpringBootApplication`, no embedded-server starters, no `application.properties`
- App bootstrap: `PetclinicInitializer.java` (extends `AbstractDispatcherServletInitializer`) — no `web.xml`
- All Spring XML config in `src/main/resources/spring/` (not in `WEB-INF/`)
- Views: JSP only (`src/main/webapp/WEB-INF/jsp/`) — not Thymeleaf
- WAR packaging deployed to Jetty via `./mvnw jetty:run-war`

## Package Structure

```
src/main/java/org/springframework/samples/petclinic/
├── PetclinicInitializer.java      # App bootstrap (no web.xml)
├── model/                          # Domain entities (@Entity, @MappedSuperclass)
│   ├── BaseEntity.java            # id field
│   ├── NamedEntity.java           # + name field
│   ├── Person.java                # + firstName, lastName
│   ├── Owner.java, Pet.java, PetType.java
│   ├── Vet.java, Vets.java        # Vets wraps list for JAXB/JSON marshalling
│   └── Visit.java, Specialty.java
├── repository/                     # Interfaces + 3 implementations
│   ├── jdbc/                      # JdbcClient (profile: "jdbc")
│   ├── jpa/                       # Plain JPA/Hibernate (profile: "jpa", default)
│   └── springdatajpa/             # Spring Data JPA (profile: "spring-data-jpa")
├── service/                        # ClinicService interface + ClinicServiceImpl
├── util/                           # CallMonitoringAspect (AOP/JMX), EntityUtils
└── web/                            # Spring MVC @Controller classes
    ├── OwnerController.java
    ├── PetController.java
    ├── VetController.java          # Serves HTML, JSON (/vets.json), XML (/vets.xml)
    ├── VisitController.java
    ├── CrashController.java        # Demo error page
    ├── PetTypeFormatter.java       # Spring Formatter
    └── PetValidator.java
```

Spring XML config files:
- `business-config.xml` — service + repository layer, profile-gated beans, TX config
- `datasource-config.xml` — DataSource, DB initialization (plain SQL, no Flyway/Liquibase)
- `tools-config.xml` — AOP, JMX, CacheManager (Caffeine)
- `mvc-core-config.xml` — DispatcherServlet context, ConversionService
- `mvc-view-config.xml` — View resolvers (InternalResource JSP, BeanName, JAXB XML)

## Coding Conventions

- Do NOT add `@SpringBootApplication` or any Spring Boot annotations
- Do NOT create `application.properties` or `application.yml` files
- New repository beans must be gated by the correct Spring profile in `business-config.xml`
- New controllers go in `web/` package with `@Controller` (Spring MVC, not REST by default)
- New JSP views go in `src/main/webapp/WEB-INF/jsp/`
- New service methods go through `ClinicService` interface + `ClinicServiceImpl`
- `@Transactional` is managed declaratively in `business-config.xml`, not per-class
- Caching: `@Cacheable("vets")` via Caffeine (configured in `tools-config.xml`)

## Dependencies — Critical Quirks

- **Jackson 3.x**: groupId is `tools.jackson` (NOT `com.fasterxml.jackson`) — using old 2.x coords fails to resolve
- **JUnit Jupiter 6.0.2** (JUnit 6, not JUnit 5)
- **`<parameters>true</parameters>`** in `pom.xml` is required — do NOT remove (Spring Framework 6.1+ needs it for method-parameter name resolution)
- No Lombok, MapStruct, or annotation processors

## Test Naming — Silent Trap

Surefire only matches `**/*Tests.java` (plural). A class named `FooTest.java` compiles but **never runs**.
Always name test classes `*Tests.java`.

## Test Structure

| Layer | Annotation | Notes |
|---|---|---|
| Model | Plain JUnit | No Spring context |
| Service | `@SpringJUnitConfig` + `@ActiveProfiles` | Loads `classpath:spring/business-config.xml`; uses H2 |
| Web | `@SpringJUnitWebConfig` | Mockito mock of `ClinicService` via `mvc-test-config.xml` |

- Spring XML config files for tests may live in `src/test/java/` alongside the test class (pom declares it as a test resource source)
- All `@Transactional` service test methods auto-rollback — no teardown needed

## Persistence Profiles

| Profile | Default? |
|---|---|
| `jpa` (plain JPA/Hibernate) | Yes — hardcoded in `PetclinicInitializer.java` |
| `spring-data-jpa` | No |
| `jdbc` (JdbcClient) | No |

Override at runtime: `-Dspring.profiles.active=jdbc`

## Database

H2 in-memory, auto-initialized at startup via `<jdbc:initialize-database>` (plain SQL). No Flyway or Liquibase.
Schema scripts: `src/main/resources/db/{h2,mysql,postgresql}/schema.sql` + `data.sql`.

## CSS Generation

Source: `src/main/webapp/resources/scss/petclinic.scss`
Output: `src/main/webapp/resources/css/petclinic.css` (generated — do NOT edit directly)
After editing SCSS: `./mvnw generate-resources -P css`
