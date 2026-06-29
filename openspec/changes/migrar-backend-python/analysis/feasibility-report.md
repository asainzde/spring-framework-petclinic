# Feasibility Report

## Document control

| Field | Value |
|---|---|
| Artifact ID | `feasibility-report` |
| Artifact path | `./analysis/feasibility-report.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `modernization-setup`, `target-context`, `tech-inventory`, `assumptions-log`, `open-issues-log`, `code-analysis`, `pom.xml`, `src/` |
| Confidence | `High` |

## Purpose

Assess modernization feasibility of migrating the Spring Framework Petclinic (Java) backend to Python/FastAPI without creating an implementation plan.

## Scope

### In scope

- Technical feasibility: architecture, build, runtime, data, security, testing, operations
- Target-state fit assessment
- Blocker identification
- Validation recommendations for Phase 3

### Out of scope

- Implementation plan or tasks
- Code-level migration details
- Timeline or resource estimates

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-FR-001` | `./mvnw verify` | execution | 84 tests pass, 0 failures across all 3 persistence profiles | High |
| `EV-FR-002` | JaCoCo coverage report | tool | Line coverage: 82.2%, Branch: 71.6%, Method: 86.6%, Class: 94.4% | High |
| `EV-FR-003` | `src/main/java/` | code | Well-layered monolithic application: Controllers → Service → Repository (3 implementations) | High |
| `EV-FR-004` | `src/main/resources/spring/*.xml` | code | 5 XML Spring configuration files | High |
| `EV-FR-005` | `pom.xml` | code | Maven WAR with Spring Framework 7.0.6, Hibernate 7.3, Caffeine 3.2.3 | High |
| `EV-FR-006` | `pyproject.toml` | code | Python/FastAPI scaffold with httpx, pytest, pydantic-settings | High |
| `EV-FR-007` | AGENTS.md | doc | Architecture description, build/test commands, test quirks | High |
| `EV-FR-008` | DEC-001 through DEC-017 | user | User decisions: FastAPI, SQLAlchemy, Docker, hybrid architecture, full parity | High |
| `EV-FR-009` | `target/site/jacoco/jacoco.xml` | tool | JaCoCo XML report confirming coverage metrics | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-FR-001` | SQLAlchemy ORM can model all current JPA entity relationships (Owner→Pet, Pet→Visit, Vet→Specialty) | Architecturally significant | Model verification in Phase 3 | OPEN |
| `ASM-FR-002` | In-memory Python caching (e.g., cachetools) can achieve equivalent behavior to Caffeine @Cacheable | Medium | Cache behavior comparison in Phase 3 | OPEN |
| `ASM-FR-003` | Test suite (84 tests) provides sufficient functional coverage to validate parity | High | Compare against functional flows | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-FR-001` | Hybrid architecture integration (JSP→API) undecided | Medium | User | Evaluate architectural options | OPEN |
| `ISS-FR-002` | Rollback strategy undecided | Medium | User | Determine approach | OPEN |
| `ISS-FR-003` | Python source directory structure not yet defined | Low | Agent | Define during implementation | OPEN |
| `ISS-FR-004` | Python caching library selection pending | Low | Agent | Evaluate options (cachetools, aiocache, Redis) | OPEN |

## Executive feasibility summary

| Dimension | Rating | Evidence | Notes |
|---|---|---|---|
| Technical feasibility | `High` | EV-FR-001, EV-FR-003, EV-FR-005 | Well-structured monolith with clear separation of concerns; straightforward domain model (6 entities, 9 service methods, 4 repository interfaces) |
| Functional feasibility | `High` | EV-FR-008, EV-FR-001 | Full parity scope (owners, pets, vets, visits, specialties); all 84 existing tests pass; 12 service tests x 3 profiles validate all CRUD operations |
| Operational feasibility | `Medium` | EV-FR-006 | Docker containerization chosen; hybrid phase requires both backends to coexist; port management and JSP→API routing undecided |
| Testing feasibility | `High` | EV-FR-001, EV-FR-002, EV-FR-008 | Strong existing test baseline (82.2% line coverage); dual-run parity testing framework feasible with shared test scenarios |
| Rollback feasibility | `Low` | ISS-FR-002 | Rollback strategy not yet decided; no mechanism defined for switching between backends |

## Current-state analysis

### Architecture

The application is a well-structured Spring Framework monolith with clear 3-layer separation (Controller → Service → Repository). Key architectural characteristics:

- **Entry point**: `PetclinicInitializer` (extends `AbstractDispatcherServletInitializer`, no `web.xml`)
- **Root application context**: `business-config.xml` + `tools-config.xml` (service, repositories, data source, transactions, AOP, caching)
- **Servlet context**: `mvc-core-config.xml` (controllers, view resolvers, static resources, multipart handling, exception handling)
- **Three persistence profiles**: `jpa` (default), `jdbc`, `spring-data-jpa` — all operating on the same entity model
- **Service facade**: `ClinicServiceImpl` with `@Transactional`, `@Cacheable("vets")` on `findVets()`
- **Caching**: Caffeine cache manager with `"vets"` cache
- **AOP**: `CallMonitoringAspect` for `@Repository` method monitoring (call count + timing, exposed via JMX)
- **JSP views**: 9 JSP files in `/WEB-INF/jsp/` for rendering
- **Static resources**: Bootstrap 5.3.8 via WebJars
- **Photo upload**: Multipart with 1 MB max, JPEG/PNG only

### Build and dependency model

- **Build system**: Maven 3.8.4+ with Maven Wrapper (`./mvnw`)
- **Java version**: 17+ (enforced by `maven-enforcer-plugin`)
- **WAR packaging**: Requires servlet container (Jetty 11 for dev via `jetty-maven-plugin`)
- **Dependencies**: Spring Framework 7.0.6, Hibernate 7.3.0.Final, Spring Data JPA 2025.1.2, Caffeine 3.2.3, Jackson 3.1.1 (tools.jackson), Hibernate Validator 9.1.0.Final, AspectJ 1.9.25.1
- **Database drivers**: H2, HSQLDB, MySQL, PostgreSQL (profile-selected)
- **SCSS compilation**: Via `libsass-maven-plugin` (`./mvnw generate-resources -P css`)

### Runtime and deployment model

- **Local development**: `./mvnw jetty:run-war` (Jetty 11.0.26)
- **Docker**: Jib Maven Plugin (`jib:dockerBuild`) builds container with `jetty:11.0-jdk17` base image
- **Target deployment**: Docker container with Uvicorn serving FastAPI; Java backend continues during hybrid phase

### Data and persistence

- **Database**: H2 in-memory (default, `jdbc:h2:mem:petclinic`); also supports HSQLDB, MySQL, PostgreSQL
- **Schema**: 7 tables (vets, specialties, vet_specialties, types, owners, pets, visits) with foreign key relationships
- **Init scripts**: Schema + data scripts per database variant in `src/main/resources/db/{h2,hsqldb,mysql,postgresql}/`
- **Seed data**: 6 vets, 3 specialties, 5 vet-specialty associations, 6 pet types, 10 owners, 13 pets, 4 visits
- **Photo storage**: BLOB/LONGBLOB/BYTEA column in pets table (1 MB limit)
- **ID generation**: `IDENTITY` (H2/HSQLDB), `AUTO_INCREMENT` (MySQL), `SERIAL` (PostgreSQL)

### Security and access control

The application has **no authentication or authorization**. It is a demo application with no security constraints. Controllers are publicly accessible.

### Testing

- **Test framework**: JUnit Jupiter 6.0.2 + Mockito 5.23.0 + AssertJ 3.27.7 + Hamcrest 3.0
- **Test count**: 84 tests, 0 failures across all profiles
- **Coverage**: Lines: 82.2%, Branches: 71.6%, Methods: 86.6%, Classes: 94.4%
- **Test types**: 
  - **Service integration tests** (36): 12 tests x 3 persistence profiles, test all CRUD operations against real databases
  - **Web controller tests** (29): Standalone MockMvc with mocked ClinicService
  - **Model tests** (14): Entity behavior (sorted lists, bidirectional relationships, validation)
  - **Formatter tests** (3): PetTypeFormatter
- **JaCoCo**: Coverage XML report generated during `prepare-package` phase

## Target-state fit

| Target need | Current support | Gap | Risk | Decision needed |
|---|---|---|---|---|
| RESTful JSON API | Only `/vets.json` and `/vets.xml` exist as raw data endpoints | Service layer methods must be exposed as REST endpoints for all 5 domain entities | Low — well-defined service interface | None |
| SQLAlchemy ORM with SQLite | JPA/Hibernate entity model with H2 | JPA annotations → SQLAlchemy declarative models; H2 dialect differences vs SQLite | Medium — cascade, ID generation, date/time handling | Verify SQLite compatibility |
| In-memory caching | Caffeine with `@Cacheable("vets")` | Python caching library not selected | Low — multiple proven options exist | Choose Python caching lib |
| Docker containerization | Jib plugin builds Jetty container | New Dockerfile for Uvicorn/FastAPI needed | Low — standard practice | None |
| Hybrid architecture (JSP + Python API) | JSP served by Java backend | Integration mechanism between JSP and Python API undecided | Medium — deployment complexity | User decision (Q-005) |
| All 3 persistence backends consolidated | 3 separate repository implementations | Must create single SQLAlchemy ORM that covers all 3 | Medium — behavior must match all 3 | None |
| Dual-run parity testing | 84 existing tests as baseline | Need shared test harness for Java + Python | Low — pattern well-established | None |

## Feasibility blockers

| Blocker ID | Description | Severity | Evidence | Possible resolution | Owner |
|---|---|---|---|---|---|
| `BLK-001` | Hybrid architecture integration approach undecided — how JSP communicates with Python API not defined | Medium | Q-005, ISS-FR-001 | Evaluate 3 options: (1) Side-by-side: JSP unchanged, Python handles new pages; (2) API Gateway: route requests; (3) JSP-API: JSP calls Python API via AJAX | User |
| `BLK-002` | Rollback strategy not defined — no mechanism for reverting to Java backend if Python fails | Medium | Q-018, ISS-FR-002 | Options: (1) Dual-run until Python is proven; (2) Feature flags; (3) Fix-forward only | User |

No critical (high-severity) blockers exist. The migration is technically feasible.

## Recommendations for Phase 3 validation

| Recommendation ID | Recommendation | Why validation is needed | Related artifact |
|---|---|---|---|
| `REC-FR-001` | Validate SQLAlchemy ORM model against all 3 existing repository implementations | Each JDBC/JPA/Spring Data JPA implementation has subtle query differences that must be reconciled | findings, business-rules |
| `REC-FR-002` | Verify SQLite compatibility with petclinic data model (especially ID generation, date handling, BLOB storage) | H2-specific features (IDENTITY, date functions) may not translate directly to SQLite | open-issues-log |
| `REC-FR-003` | Validate that Python caching library provides equivalent behavior to Caffeine (TTL, thread safety, eviction) | Cache behavior must match original for parity tests to pass | modernization-setup |
| `REC-FR-004` | Map all 84 existing tests to parity test scenarios for dual-run validation | Ensures complete functional coverage in Python backend | functional-test-baseline |
| `REC-FR-005` | Decide hybrid integration approach (side-by-side, gateway, JSP-API) | Required before deployment architecture can be finalized | impacted-components |
| `REC-FR-006` | Decide rollback strategy | Required for production readiness and risk management | risk-register |
| `REC-FR-007` | Confirm that photo upload feature (multipart, 1 MB JPEG/PNG) is within scope | Photo handling adds significant complexity; may impact parity effort | modernization-setup |
| `REC-FR-008` | Evaluate whether JMX CallMonitoringAspect equivalent is needed in Python | Operational monitoring requirement not yet specified | modernization-setup |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| modernization-setup | feasibility-report | input | Objectives, scope, constraints from Phase 1 |
| tech-inventory | feasibility-report | input | Technology stack details |
| `./mvnw verify` | feasibility-report | evidence | Test results confirm functional baseline |
| JaCoCo report | feasibility-report | evidence | Coverage metrics confirm thoroughness |
| DEC-001 to DEC-017 | feasibility-report | input | User decisions drive feasibility context |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — comprehensive feasibility assessment |
