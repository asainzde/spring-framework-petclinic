# Technical Requirements Gatherer Context — spring-framework-petclinic

## Technology Stack

| Layer | Technology | Notes |
|---|---|---|
| Language | Java 17+ | CI also tests Java 21 |
| Framework | Spring Framework 7.0.x | NOT Spring Boot |
| Build | Maven 3.8.4+ (`./mvnw` wrapper) | `./mvnw verify` runs full suite |
| Packaging | WAR | Deployed to Jetty via Maven plugin |
| View layer | JSP + JSTL | No Thymeleaf, no frontend framework |
| Persistence (default) | JPA/Hibernate 7.x | Profile: `jpa` |
| Persistence (alt) | Spring JdbcClient | Profile: `jdbc` |
| Persistence (alt) | Spring Data JPA | Profile: `spring-data-jpa` |
| Database (dev/test) | H2 in-memory | Auto-initialized at startup |
| Database (prod) | MySQL or PostgreSQL | Maven profiles: `-P MySQL`, `-P PostgreSQL` |
| Cache | Caffeine 3.x | Configured in `tools-config.xml` |
| Serialization | Jackson 3.x | groupId: `tools.jackson` (NOT `com.fasterxml.jackson`) |
| Testing | JUnit Jupiter 6.0.2 | JUnit 6 (distinct from JUnit 5) |
| Testing (web) | Spring Test + Mockito + MockMvc | |
| Testing (e2e) | Playwright | |
| CI | GitHub Actions | Java 17 + 21 matrix |
| Code quality | SonarCloud | Main branch only; project key `spring-petclinic_spring-framework-petclinic` |

## Existing NFR Baselines

- Minimum Java version: 17 (enforced by `maven-enforcer-plugin`)
- No formal response time SLAs defined
- Test coverage reported via JaCoCo to SonarCloud
- No formal accessibility requirements documented
- No authentication/authorization — open access to all endpoints (demo application)

## Infrastructure Constraints

- App runs as a WAR on embedded Jetty (dev) or external Tomcat 11+ (production)
- No Docker required for development — Jib available for image builds (`mvn jib:build`)
- Database: H2 in-memory by default; MySQL/PostgreSQL via Maven profiles
- No external message brokers, caches, or microservices
- SonarCloud requires `SONAR_TOKEN` secret (CI only)

## Known Technical Constraints

- `<parameters>true</parameters>` in compiler config is load-bearing for Spring Framework 6.1+ — cannot remove
- Surefire pattern: only `**/*Tests.java` is picked up — test classes must use plural suffix
- CSS is generated from SCSS — edit `.scss`, regenerate with `./mvnw generate-resources -P css`
- Jackson 3.x coordinates: `tools.jackson.core:jackson-databind` (old 2.x coords fail to resolve)
- Spring XML config lives in `src/main/resources/spring/` — not in `WEB-INF/` (intentional by design)
